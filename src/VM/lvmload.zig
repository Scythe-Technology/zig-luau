const c = @import("api.zig").c_api;
const std = @import("std");

const lua = @import("lua.zig");
const lmem = @import("lmem.zig");
const lobject = @import("lobject.zig");

pub inline fn load(L: *lua.State, chunkname: [:0]const u8, bytecode: []const u8, env: i32) !void {
    if (c.luau_load(@ptrCast(L), chunkname.ptr, bytecode.ptr, bytecode.len, env) != 0)
        return error.Fail;
}

pub const LazyRelease = *const fn (owner: ?*anyopaque) callconv(.c) void;

/// Same result as luau_load, but every function other than the main one is built on its first access, so functions that never run save
/// memory. Takes ownership of owner: data must stay valid and unchanged until release(owner) is called, when no unbuilt function of the
/// chunk is left (possibly before luau_loadlazy returns). release may be NULL.
pub inline fn loadlazy(L: *lua.State, chunkname: [:0]const u8, bytecode: []const u8, env: i32, owner: ?*anyopaque, release: ?LazyRelease) !void {
    if (c.luau_loadlazy(@ptrCast(L), chunkname.ptr, bytecode.ptr, bytecode.len, env, owner, release) != 0)
        return error.Fail;
}

pub fn Vreleaselazychunk(L: *lua.State, chunk: *lobject.LuauLazyChunk) void {
    std.debug.assert(chunk.refs > 0);

    chunk.refs -= 1;
    if (chunk.refs != 0)
        return;

    if (chunk.release) |release|
        release(chunk.owner);

    lmem.Mfreearray(L, u32, chunk.stringOffsets, @intCast(chunk.stringCount), chunk.memcat);
    lmem.Mfreearray(L, u32, chunk.protoOffsets, @intCast(chunk.protoCount), chunk.memcat);
    lmem.Mfreearray(L, lobject.LuauLazyChunk, @ptrCast(chunk), 1, chunk.memcat);
}
