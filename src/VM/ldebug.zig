const c = @import("api.zig").c_api;
const std = @import("std");

const build_config = @import("config");

const lua = @import("lua.zig");
const ltm = @import("ltm.zig");
const lstate = @import("lstate.zig");
const lobject = @import("lobject.zig");
const Errorset = @import("errorset.zig");

pub const MEMERRMSG = "not enough memory";
pub const ERRERRMSG = "error in error handling";

pub fn currentpc(ci: *lstate.CallInfo) usize {
    if (ci.savedpc.inst) |pc| {
        return (@divExact(@intFromPtr(pc) - @intFromPtr(ci.ci_func().d.l.p.code), @sizeOf(u32))) - 1;
    } else return 0;
}

pub fn currentline(ci: *lstate.CallInfo) i32 {
    std.debug.assert(ci.isLua());
    return Ggetline(ci.ci_func().d.l.p, currentpc(ci));
}

pub fn getluaproto(ci: *lstate.CallInfo) ?*lobject.Proto {
    return if (ci.isLua())
        ci.ci_func().d.l.p
    else
        null;
}

pub inline fn getargument(L: *lua.State, level: i32, n: i32) bool {
    return c.lua_getargument(@ptrCast(L), level, n) != 0;
}

pub inline fn getlocal(L: *lua.State, level: i32, n: i32) ?[:0]const u8 {
    const name = c.lua_getlocal(@ptrCast(L), level, n);
    if (name != null)
        return std.mem.span(name);
    return null;
}

pub inline fn setlocal(L: *lua.State, level: i32, n: i32) ?[:0]const u8 {
    const name = c.lua_setlocal(@ptrCast(L), level, n);
    if (name != null)
        return std.mem.span(name);
    return null;
}

pub inline fn stackdepth(L: *lua.State) usize {
    if (comptime !build_config.use_zig_backend) {
        return @intCast(c.lua_stackdepth(@ptrCast(L)));
    }
    return L.ci.? - L.base_ci.?;
}

pub fn getinfo(L: *lua.State, level: i32, what: [:0]const u8, ar: *lua.Debug) bool {
    var info: c.lua_Debug = undefined;
    if (c.lua_getinfo(@ptrCast(L), level, what.ptr, &info) == 0)
        return false;
    ar.fromLua(info, what);
    return true;
}

fn pusherror(L: *lua.State, msg: [:0]const u8) Errorset.Memory!void {
    const ci = L.ci.?;
    if (ci.isLua()) {
        const source = getluaproto(ci).?.source;
        // var chunkbuf: [lua.config.IDSIZE]u8 = undefined;
        const line = currentline(ci);
        if (source) |src| {
            try L.pushfstring("{s}:{d}: {s}", .{ std.mem.span(src.getstr()), line, msg });
        } else {
            try L.pushfstring(":{d}: {s}", .{ line, msg });
        }
    } else {
        try L.pushstring(msg);
    }
}

pub fn GrunerrorL(L: *lua.State, comptime fmt: []const u8, args: anytype) Errorset.Table!noreturn {
    try L.pushvfstring(fmt, args);
    try L.rawcheckstack(1);
    L.raiseerror();
}

pub fn Ggetline(p: *lobject.Proto, pc: usize) i32 {
    std.debug.assert(pc >= 0 and pc < p.sizecode);

    if (p.lineinfo) |lineinfo| {
        return p.abslineinfo.?[pc >> @intCast(p.linegaplog2)] + lineinfo[pc];
    } else return 0;
}

pub fn Gisnative(L: *lua.State, level: usize) bool {
    if (comptime build_config.external_api)
        @compileError("ldebug.Gisnative is not available in external_api mode");
    if (level >= L.ci.?[0].sub(@ptrCast(L.base_ci.?)))
        return false;
    const ci = L.ci.? - level;
    return (ci[0].flags & lstate.CALLINFO_NATIVE) != 0;
}

pub fn singlestep(L: *lua.State, enabled: bool) void {
    if (comptime !build_config.use_zig_backend) {
        return c.lua_singlestep(@ptrCast(L), if (enabled) 1 else 0);
    }
    L.singlestep_on = enabled;
}

pub inline fn breakpoint(L: *lua.State, funcindex: i32, line: i32, enabled: bool) i32 {
    return c.lua_breakpoint(@ptrCast(L), funcindex, line, if (enabled) 1 else 0);
}

pub fn getcoverage(
    L: *lua.State,
    comptime T: type,
    context: *T,
    funcindex: i32,
    callback: fn (
        ctx: *T,
        func: ?[:0]const u8,
        line: i32,
        depth: i32,
        hits: []const i32,
    ) void,
) void {
    c.lua_getcoverage(@ptrCast(L), funcindex, context, struct {
        fn inner(
            ctx: ?*anyopaque,
            func: [*c]const u8,
            line: c_int,
            depth: c_int,
            hits: [*c]const c_int,
            size: usize,
        ) callconv(.c) void {
            @call(.always_inline, callback, .{
                @as(*T, @ptrCast(@alignCast(ctx.?))),
                if (func != null) std.mem.span(func) else null,
                line,
                depth,
                hits[0..size],
            });
        }
    }.inner);
}

pub fn getcounters(
    L: *lua.State,
    comptime T: type,
    context: *T,
    funcindex: i32,
    functionvisit: fn (
        ctx: *T,
        func: ?[:0]const u8,
        linedefined: i32,
    ) void,
    countervisit: fn (
        ctx: *T,
        kind: i32,
        line: i32,
        hits: u64,
    ) void,
) void {
    c.lua_getcounters(@ptrCast(L), funcindex, context, struct {
        fn inner(
            ctx: ?*anyopaque,
            func: [*c]const u8,
            linedefined: c_int,
        ) callconv(.c) void {
            @call(.always_inline, functionvisit, .{
                @as(*T, @ptrCast(@alignCast(ctx.?))),
                if (func != null) std.mem.span(func) else null,
                linedefined,
            });
        }
    }.inner, struct {
        fn inner(
            ctx: ?*anyopaque,
            kind: c_int,
            line: c_int,
            hits: u64,
        ) callconv(.c) void {
            @call(.always_inline, countervisit, .{
                @as(*T, @ptrCast(@alignCast(ctx.?))),
                kind,
                line,
                hits,
            });
        }
    }.inner);
}

pub inline fn debugtrace(L: *lua.State) [:0]const u8 {
    return std.mem.span(c.lua_debugtrace(@ptrCast(L)));
}
