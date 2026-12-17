const std = @import("std");
const c_raw = @import("c");
const build_config = @import("config");

const luau_config = @import("luaconf.zig");

pub const ABI_VERSION: u32 = 1;

pub const LuauApi = extern struct {
    abi_version: u32,
    struct_size: u32,
    luau_version_major: u16,
    luau_version_minor: u16,
    vector_size: u8,
    vector_double: u8,
    reserved: [2]u8 = .{ 0, 0 },

    // State
    lua_newstate: @TypeOf(&c_raw.lua_newstate),
    lua_close: @TypeOf(&c_raw.lua_close),
    lua_newthread: @TypeOf(&c_raw.lua_newthread),
    lua_mainthread: @TypeOf(&c_raw.lua_mainthread),
    lua_resetthread: @TypeOf(&c_raw.lua_resetthread),
    lua_isthreadreset: @TypeOf(&c_raw.lua_isthreadreset),

    // Stack
    lua_absindex: @TypeOf(&c_raw.lua_absindex),
    lua_gettop: @TypeOf(&c_raw.lua_gettop),
    lua_settop: @TypeOf(&c_raw.lua_settop),
    lua_pushvalue: @TypeOf(&c_raw.lua_pushvalue),
    lua_remove: @TypeOf(&c_raw.lua_remove),
    lua_insert: @TypeOf(&c_raw.lua_insert),
    lua_replace: @TypeOf(&c_raw.lua_replace),
    lua_checkstack: @TypeOf(&c_raw.lua_checkstack),
    lua_rawcheckstack: @TypeOf(&c_raw.lua_rawcheckstack),
    lua_xmove: @TypeOf(&c_raw.lua_xmove),
    lua_xpush: @TypeOf(&c_raw.lua_xpush),

    // Access
    lua_isnumber: @TypeOf(&c_raw.lua_isnumber),
    lua_isstring: @TypeOf(&c_raw.lua_isstring),
    lua_iscfunction: @TypeOf(&c_raw.lua_iscfunction),
    lua_isLfunction: @TypeOf(&c_raw.lua_isLfunction),
    lua_isuserdata: @TypeOf(&c_raw.lua_isuserdata),
    lua_type: @TypeOf(&c_raw.lua_type),
    lua_typename: @TypeOf(&c_raw.lua_typename),
    lua_equal: @TypeOf(&c_raw.lua_equal),
    lua_rawequal: @TypeOf(&c_raw.lua_rawequal),
    lua_lessthan: @TypeOf(&c_raw.lua_lessthan),
    lua_tonumberx: @TypeOf(&c_raw.lua_tonumberx),
    lua_tointegerx: @TypeOf(&c_raw.lua_tointegerx),
    lua_tounsignedx: @TypeOf(&c_raw.lua_tounsignedx),
    lua_tovector: @TypeOf(&c_raw.lua_tovector),
    lua_toboolean: @TypeOf(&c_raw.lua_toboolean),
    lua_tolstring: @TypeOf(&c_raw.lua_tolstring),
    lua_tostringatom: @TypeOf(&c_raw.lua_tostringatom),
    lua_tolstringatom: @TypeOf(&c_raw.lua_tolstringatom),
    lua_namecallatom: @TypeOf(&c_raw.lua_namecallatom),
    lua_objlen: @TypeOf(&c_raw.lua_objlen),
    lua_tocfunction: @TypeOf(&c_raw.lua_tocfunction),
    lua_tolightuserdata: @TypeOf(&c_raw.lua_tolightuserdata),
    lua_tolightuserdatatagged: @TypeOf(&c_raw.lua_tolightuserdatatagged),
    lua_touserdata: @TypeOf(&c_raw.lua_touserdata),
    lua_touserdatatagged: @TypeOf(&c_raw.lua_touserdatatagged),
    lua_userdatatag: @TypeOf(&c_raw.lua_userdatatag),
    lua_lightuserdatatag: @TypeOf(&c_raw.lua_lightuserdatatag),
    lua_tothread: @TypeOf(&c_raw.lua_tothread),
    lua_tobuffer: @TypeOf(&c_raw.lua_tobuffer),
    lua_topointer: @TypeOf(&c_raw.lua_topointer),

    // Push
    lua_pushnil: @TypeOf(&c_raw.lua_pushnil),
    lua_pushnumber: @TypeOf(&c_raw.lua_pushnumber),
    lua_pushinteger: @TypeOf(&c_raw.lua_pushinteger),
    lua_pushunsigned: @TypeOf(&c_raw.lua_pushunsigned),
    lua_pushvector: @TypeOf(&c_raw.lua_pushvector),
    lua_pushlstring: @TypeOf(&c_raw.lua_pushlstring),
    lua_pushstring: @TypeOf(&c_raw.lua_pushstring),
    lua_pushcclosurek: @TypeOf(&c_raw.lua_pushcclosurek),
    lua_pushboolean: @TypeOf(&c_raw.lua_pushboolean),
    lua_pushthread: @TypeOf(&c_raw.lua_pushthread),
    lua_pushlightuserdatatagged: @TypeOf(&c_raw.lua_pushlightuserdatatagged),
    lua_newuserdatatagged: @TypeOf(&c_raw.lua_newuserdatatagged),
    lua_newuserdatataggedwithmetatable: @TypeOf(&c_raw.lua_newuserdatataggedwithmetatable),
    lua_newuserdatadtor: @TypeOf(&c_raw.lua_newuserdatadtor),
    lua_newbuffer: @TypeOf(&c_raw.lua_newbuffer),

    // Get
    lua_gettable: @TypeOf(&c_raw.lua_gettable),
    lua_getfield: @TypeOf(&c_raw.lua_getfield),
    lua_rawgetfield: @TypeOf(&c_raw.lua_rawgetfield),
    lua_rawget: @TypeOf(&c_raw.lua_rawget),
    lua_rawgeti: @TypeOf(&c_raw.lua_rawgeti),
    lua_rawgetptagged: @TypeOf(&c_raw.lua_rawgetptagged),
    lua_createtable: @TypeOf(&c_raw.lua_createtable),
    lua_setreadonly: @TypeOf(&c_raw.lua_setreadonly),
    lua_getreadonly: @TypeOf(&c_raw.lua_getreadonly),
    lua_setsafeenv: @TypeOf(&c_raw.lua_setsafeenv),
    lua_getmetatable: @TypeOf(&c_raw.lua_getmetatable),
    lua_getfenv: @TypeOf(&c_raw.lua_getfenv),

    // Set
    lua_settable: @TypeOf(&c_raw.lua_settable),
    lua_setfield: @TypeOf(&c_raw.lua_setfield),
    lua_rawsetfield: @TypeOf(&c_raw.lua_rawsetfield),
    lua_rawset: @TypeOf(&c_raw.lua_rawset),
    lua_rawseti: @TypeOf(&c_raw.lua_rawseti),
    lua_rawsetptagged: @TypeOf(&c_raw.lua_rawsetptagged),
    lua_setmetatable: @TypeOf(&c_raw.lua_setmetatable),
    lua_setfenv: @TypeOf(&c_raw.lua_setfenv),

    // Load & Call
    luau_load: @TypeOf(&c_raw.luau_load),
    luau_loadlazy: @TypeOf(&c_raw.luau_loadlazy),
    lua_call: @TypeOf(&c_raw.lua_call),
    lua_pcall: @TypeOf(&c_raw.lua_pcall),
    lua_cpcall: @TypeOf(&c_raw.lua_cpcall),
    lua_callyieldable: @TypeOf(&c_raw.lua_callyieldable),
    lua_pcallyieldable: @TypeOf(&c_raw.lua_pcallyieldable),

    // Coroutine
    lua_yield: @TypeOf(&c_raw.lua_yield),
    lua_break: @TypeOf(&c_raw.lua_break),
    lua_resume: @TypeOf(&c_raw.lua_resume),
    lua_resumeerror: @TypeOf(&c_raw.lua_resumeerror),
    lua_status: @TypeOf(&c_raw.lua_status),
    lua_isyieldable: @TypeOf(&c_raw.lua_isyieldable),
    lua_getthreaddata: @TypeOf(&c_raw.lua_getthreaddata),
    lua_setthreaddata: @TypeOf(&c_raw.lua_setthreaddata),
    lua_costatus: @TypeOf(&c_raw.lua_costatus),
    lua_hasfinalizers: @TypeOf(&c_raw.lua_hasfinalizers),
    lua_pushfinalizerfunction: @TypeOf(&c_raw.lua_pushfinalizerfunction),
    lua_addfinalizer: @TypeOf(&c_raw.lua_addfinalizer),

    // GC & Memory
    lua_gc: @TypeOf(&c_raw.lua_gc),
    lua_setmemcat: @TypeOf(&c_raw.lua_setmemcat),
    lua_totalbytes: @TypeOf(&c_raw.lua_totalbytes),
    lua_allocationrate: @TypeOf(&c_raw.lua_allocationrate),

    // Misc
    lua_error: @TypeOf(&c_raw.lua_error),
    lua_next: @TypeOf(&c_raw.lua_next),
    lua_rawiter: @TypeOf(&c_raw.lua_rawiter),
    lua_concat: @TypeOf(&c_raw.lua_concat),
    lua_encodepointer: @TypeOf(&c_raw.lua_encodepointer),
    lua_clock: *const fn () callconv(.c) f64,
    lua_getupvalue: @TypeOf(&c_raw.lua_getupvalue),
    lua_setupvalue: @TypeOf(&c_raw.lua_setupvalue),
    lua_ref: @TypeOf(&c_raw.lua_ref),
    lua_unref: @TypeOf(&c_raw.lua_unref),
    lua_weakref: @TypeOf(&c_raw.lua_weakref),
    lua_weakunref: @TypeOf(&c_raw.lua_weakunref),
    lua_getweakref: @TypeOf(&c_raw.lua_getweakref),
    lua_setuserdatatag: @TypeOf(&c_raw.lua_setuserdatatag),
    lua_setuserdatadtor: @TypeOf(&c_raw.lua_setuserdatadtor),
    lua_getuserdatadtor: @TypeOf(&c_raw.lua_getuserdatadtor),
    lua_setuserdatamark: @TypeOf(&c_raw.lua_setuserdatamark),
    lua_setembeddergc: @TypeOf(&c_raw.lua_setembeddergc),
    lua_setuserdatametatable: @TypeOf(&c_raw.lua_setuserdatametatable),
    lua_getuserdatametatable: @TypeOf(&c_raw.lua_getuserdatametatable),
    lua_getuserdataname: @TypeOf(&c_raw.lua_getuserdataname),
    lua_setlightuserdataname: @TypeOf(&c_raw.lua_setlightuserdataname),
    lua_getlightuserdataname: @TypeOf(&c_raw.lua_getlightuserdataname),
    lua_clonefunction: @TypeOf(&c_raw.lua_clonefunction),
    lua_usesexport: @TypeOf(&c_raw.lua_usesexport),
    lua_cleartable: @TypeOf(&c_raw.lua_cleartable),
    lua_clonetable: @TypeOf(&c_raw.lua_clonetable),
    lua_callbacks: @TypeOf(&c_raw.lua_callbacks),
    lua_getallocf: @TypeOf(&c_raw.lua_getallocf),
    lua_registeruserdatadirectfieldget: @TypeOf(&c_raw.lua_registeruserdatadirectfieldget),

    // Debug
    lua_stackdepth: @TypeOf(&c_raw.lua_stackdepth),
    lua_getinfo: @TypeOf(&c_raw.lua_getinfo),
    lua_getargument: @TypeOf(&c_raw.lua_getargument),
    lua_getlocal: @TypeOf(&c_raw.lua_getlocal),
    lua_setlocal: @TypeOf(&c_raw.lua_setlocal),
    lua_singlestep: @TypeOf(&c_raw.lua_singlestep),
    lua_breakpoint: @TypeOf(&c_raw.lua_breakpoint),
    lua_atbreakpoint: @TypeOf(&c_raw.lua_atbreakpoint),
    lua_getcoverage: @TypeOf(&c_raw.lua_getcoverage),
    lua_getcounters: @TypeOf(&c_raw.lua_getcounters),
    lua_debugtrace: @TypeOf(&c_raw.lua_debugtrace),

    // Auxlib
    luaL_register: @TypeOf(&c_raw.luaL_register),
    luaL_getmetafield: @TypeOf(&c_raw.luaL_getmetafield),
    luaL_callmeta: @TypeOf(&c_raw.luaL_callmeta),
    luaL_typeerrorL: @TypeOf(&c_raw.luaL_typeerrorL),
    luaL_argerrorL: @TypeOf(&c_raw.luaL_argerrorL),
    luaL_checklstring: @TypeOf(&c_raw.luaL_checklstring),
    luaL_optlstring: @TypeOf(&c_raw.luaL_optlstring),
    luaL_checknumber: @TypeOf(&c_raw.luaL_checknumber),
    luaL_optnumber: @TypeOf(&c_raw.luaL_optnumber),
    luaL_checkboolean: @TypeOf(&c_raw.luaL_checkboolean),
    luaL_optboolean: @TypeOf(&c_raw.luaL_optboolean),
    luaL_checkinteger: @TypeOf(&c_raw.luaL_checkinteger),
    luaL_optinteger: @TypeOf(&c_raw.luaL_optinteger),
    luaL_checkunsigned: @TypeOf(&c_raw.luaL_checkunsigned),
    luaL_optunsigned: @TypeOf(&c_raw.luaL_optunsigned),
    luaL_checkvector: @TypeOf(&c_raw.luaL_checkvector),
    luaL_optvector: @TypeOf(&c_raw.luaL_optvector),
    luaL_checkstack: @TypeOf(&c_raw.luaL_checkstack),
    luaL_checktype: @TypeOf(&c_raw.luaL_checktype),
    luaL_checkany: @TypeOf(&c_raw.luaL_checkany),
    luaL_newmetatable: @TypeOf(&c_raw.luaL_newmetatable),
    luaL_checkudata: @TypeOf(&c_raw.luaL_checkudata),
    luaL_checkudatatagged: @TypeOf(&c_raw.luaL_checkudatatagged),
    luaL_checkbuffer: @TypeOf(&c_raw.luaL_checkbuffer),
    luaL_where: @TypeOf(&c_raw.luaL_where),
    luaL_checkoption: @TypeOf(&c_raw.luaL_checkoption),
    luaL_tolstring: @TypeOf(&c_raw.luaL_tolstring),
    luaL_newstate: @TypeOf(&c_raw.luaL_newstate),
    luaL_findtable: @TypeOf(&c_raw.luaL_findtable),
    luaL_typename: @TypeOf(&c_raw.luaL_typename),
    luaL_traceback: @TypeOf(&c_raw.luaL_traceback),
    luaL_openlibs: @TypeOf(&c_raw.luaL_openlibs),
    luaL_sandbox: @TypeOf(&c_raw.luaL_sandbox),
    luaL_sandboxthread: @TypeOf(&c_raw.luaL_sandboxthread),

    // Builtin libs
    luaopen_base: @TypeOf(&c_raw.luaopen_base),
    luaopen_coroutine: @TypeOf(&c_raw.luaopen_coroutine),
    luaopen_table: @TypeOf(&c_raw.luaopen_table),
    luaopen_os: @TypeOf(&c_raw.luaopen_os),
    luaopen_string: @TypeOf(&c_raw.luaopen_string),
    luaopen_bit32: @TypeOf(&c_raw.luaopen_bit32),
    luaopen_buffer: @TypeOf(&c_raw.luaopen_buffer),
    luaopen_utf8: @TypeOf(&c_raw.luaopen_utf8),
    luaopen_math: @TypeOf(&c_raw.luaopen_math),
    luaopen_debug: @TypeOf(&c_raw.luaopen_debug),
    luaopen_vector: @TypeOf(&c_raw.luaopen_vector),
};

pub const BindError = error{
    AbiVersionMismatch,
    StructSizeTooSmall,
    VectorConfigMismatch,
};

pub var current: ?*const LuauApi = null;

pub fn bind(api: *const LuauApi) BindError!void {
    if (api.abi_version != ABI_VERSION)
        return error.AbiVersionMismatch;
    if (api.struct_size < @sizeOf(LuauApi))
        return error.StructSizeTooSmall;
    const expected_vec_size: u8 = if (build_config.use_4_vector) 4 else 3;
    const expected_vec_double: u8 = if (build_config.use_double_vector) 1 else 0;
    if (api.vector_size != expected_vec_size or api.vector_double != expected_vec_double)
        return error.VectorConfigMismatch;
    current = api;
}

pub const hostTable = if (!build_config.external_api) hostTableImpl else void;

const LuauClock = struct {
    extern "c" fn lua_clock() f64;
};

fn hostTableImpl() LuauApi {
    var table: LuauApi = undefined;
    table.abi_version = ABI_VERSION;
    table.struct_size = @sizeOf(LuauApi);
    table.luau_version_major = @intCast(build_config.luau_version.major);
    table.luau_version_minor = @intCast(build_config.luau_version.minor);
    table.vector_size = if (build_config.use_4_vector) 4 else 3;
    table.vector_double = if (build_config.use_double_vector) 1 else 0;
    table.reserved = .{ 0, 0 };

    const info = @typeInfo(LuauApi).@"struct";
    inline for (info.field_names, info.field_types) |name, T| {
        if (comptime @typeInfo(T) == .pointer) {
            if (comptime std.mem.eql(u8, name, "lua_clock")) {
                @field(table, name) = &LuauClock.lua_clock;
            } else {
                @field(table, name) = &@field(c_raw, name);
            }
        }
    }
    return table;
}

inline fn get() *const LuauApi {
    return current orelse @panic("zig-luau external_api not bound");
}

pub const dispatch = struct {
    pub const lua_State = c_raw.lua_State;
    pub const lua_Debug = c_raw.lua_Debug;
    pub const lua_Alloc = c_raw.lua_Alloc;
    pub const lua_CFunction = c_raw.lua_CFunction;
    pub const lua_Continuation = c_raw.lua_Continuation;
    pub const lua_Destructor = c_raw.lua_Destructor;
    pub const lua_Callbacks = c_raw.lua_Callbacks;
    pub const lua_Coverage = c_raw.lua_Coverage;
    pub const lua_CounterFunction = c_raw.lua_CounterFunction;
    pub const lua_CounterValue = c_raw.lua_CounterValue;
    pub const lua_UserdataDirectFieldGet = c_raw.lua_UserdataDirectFieldGet;

    // State
    pub inline fn lua_newstate(f: lua_Alloc, ud: ?*anyopaque) ?*lua_State {
        return get().lua_newstate(f, ud);
    }
    pub inline fn lua_close(L: ?*lua_State) void {
        get().lua_close(L);
    }
    pub inline fn lua_newthread(L: ?*lua_State) ?*lua_State {
        return get().lua_newthread(L);
    }
    pub inline fn lua_mainthread(L: ?*lua_State) ?*lua_State {
        return get().lua_mainthread(L);
    }
    pub inline fn lua_resetthread(L: ?*lua_State) void {
        get().lua_resetthread(L);
    }
    pub inline fn lua_isthreadreset(L: ?*lua_State) c_int {
        return get().lua_isthreadreset(L);
    }

    // Stack
    pub inline fn lua_absindex(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_absindex(L, idx);
    }
    pub inline fn lua_gettop(L: ?*lua_State) c_int {
        return get().lua_gettop(L);
    }
    pub inline fn lua_settop(L: ?*lua_State, idx: c_int) void {
        get().lua_settop(L, idx);
    }
    pub inline fn lua_pushvalue(L: ?*lua_State, idx: c_int) void {
        get().lua_pushvalue(L, idx);
    }
    pub inline fn lua_remove(L: ?*lua_State, idx: c_int) void {
        get().lua_remove(L, idx);
    }
    pub inline fn lua_insert(L: ?*lua_State, idx: c_int) void {
        get().lua_insert(L, idx);
    }
    pub inline fn lua_replace(L: ?*lua_State, idx: c_int) void {
        get().lua_replace(L, idx);
    }
    pub inline fn lua_checkstack(L: ?*lua_State, sz: c_int) c_int {
        return get().lua_checkstack(L, sz);
    }
    pub inline fn lua_rawcheckstack(L: ?*lua_State, sz: c_int) void {
        get().lua_rawcheckstack(L, sz);
    }
    pub inline fn lua_xmove(from: ?*lua_State, to: ?*lua_State, n: c_int) void {
        get().lua_xmove(from, to, n);
    }
    pub inline fn lua_xpush(from: ?*lua_State, to: ?*lua_State, idx: c_int) void {
        get().lua_xpush(from, to, idx);
    }

    // Access
    pub inline fn lua_isnumber(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_isnumber(L, idx);
    }
    pub inline fn lua_isstring(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_isstring(L, idx);
    }
    pub inline fn lua_iscfunction(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_iscfunction(L, idx);
    }
    pub inline fn lua_isLfunction(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_isLfunction(L, idx);
    }
    pub inline fn lua_isuserdata(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_isuserdata(L, idx);
    }
    pub inline fn lua_type(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_type(L, idx);
    }
    pub inline fn lua_typename(L: ?*lua_State, tp: c_int) [*c]const u8 {
        return get().lua_typename(L, tp);
    }
    pub inline fn lua_equal(L: ?*lua_State, idx1: c_int, idx2: c_int) c_int {
        return get().lua_equal(L, idx1, idx2);
    }
    pub inline fn lua_rawequal(L: ?*lua_State, idx1: c_int, idx2: c_int) c_int {
        return get().lua_rawequal(L, idx1, idx2);
    }
    pub inline fn lua_lessthan(L: ?*lua_State, idx1: c_int, idx2: c_int) c_int {
        return get().lua_lessthan(L, idx1, idx2);
    }
    pub inline fn lua_tonumberx(L: ?*lua_State, idx: c_int, isnum: [*c]c_int) f64 {
        return get().lua_tonumberx(L, idx, isnum);
    }
    pub inline fn lua_tointegerx(L: ?*lua_State, idx: c_int, isnum: [*c]c_int) c_int {
        return get().lua_tointegerx(L, idx, isnum);
    }
    pub inline fn lua_tounsignedx(L: ?*lua_State, idx: c_int, isnum: [*c]c_int) c_uint {
        return get().lua_tounsignedx(L, idx, isnum);
    }
    pub inline fn lua_tovector(L: ?*lua_State, idx: c_int) [*c]const luau_config.VECTOR_TYPE {
        return get().lua_tovector(L, idx);
    }
    pub inline fn lua_toboolean(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_toboolean(L, idx);
    }
    pub inline fn lua_tolstring(L: ?*lua_State, idx: c_int, len: [*c]usize) [*c]const u8 {
        return get().lua_tolstring(L, idx, len);
    }
    pub inline fn lua_tostringatom(L: ?*lua_State, idx: c_int, atom: [*c]c_int) [*c]const u8 {
        return get().lua_tostringatom(L, idx, atom);
    }
    pub inline fn lua_tolstringatom(L: ?*lua_State, idx: c_int, len: [*c]usize, atom: [*c]c_int) [*c]const u8 {
        return get().lua_tolstringatom(L, idx, len, atom);
    }
    pub inline fn lua_namecallatom(L: ?*lua_State, atom: [*c]c_int) [*c]const u8 {
        return get().lua_namecallatom(L, atom);
    }
    pub inline fn lua_objlen(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_objlen(L, idx);
    }
    pub inline fn lua_tocfunction(L: ?*lua_State, idx: c_int) lua_CFunction {
        return get().lua_tocfunction(L, idx);
    }
    pub inline fn lua_tolightuserdata(L: ?*lua_State, idx: c_int) ?*anyopaque {
        return get().lua_tolightuserdata(L, idx);
    }
    pub inline fn lua_tolightuserdatatagged(L: ?*lua_State, idx: c_int, tag: c_int) ?*anyopaque {
        return get().lua_tolightuserdatatagged(L, idx, tag);
    }
    pub inline fn lua_touserdata(L: ?*lua_State, idx: c_int) ?*anyopaque {
        return get().lua_touserdata(L, idx);
    }
    pub inline fn lua_touserdatatagged(L: ?*lua_State, idx: c_int, tag: c_int) ?*anyopaque {
        return get().lua_touserdatatagged(L, idx, tag);
    }
    pub inline fn lua_userdatatag(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_userdatatag(L, idx);
    }
    pub inline fn lua_lightuserdatatag(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_lightuserdatatag(L, idx);
    }
    pub inline fn lua_tothread(L: ?*lua_State, idx: c_int) ?*lua_State {
        return get().lua_tothread(L, idx);
    }
    pub inline fn lua_tobuffer(L: ?*lua_State, idx: c_int, len: [*c]usize) ?*anyopaque {
        return get().lua_tobuffer(L, idx, len);
    }
    pub inline fn lua_topointer(L: ?*lua_State, idx: c_int) ?*const anyopaque {
        return get().lua_topointer(L, idx);
    }

    // Push
    pub inline fn lua_pushnil(L: ?*lua_State) void {
        get().lua_pushnil(L);
    }
    pub inline fn lua_pushnumber(L: ?*lua_State, n: f64) void {
        get().lua_pushnumber(L, n);
    }
    pub inline fn lua_pushinteger(L: ?*lua_State, n: c_int) void {
        get().lua_pushinteger(L, n);
    }
    pub inline fn lua_pushunsigned(L: ?*lua_State, n: c_uint) void {
        get().lua_pushunsigned(L, n);
    }
    pub const lua_pushvector = if (build_config.use_4_vector)
        struct {
            pub inline fn call(L: ?*lua_State, x: luau_config.VECTOR_TYPE, y: luau_config.VECTOR_TYPE, z: luau_config.VECTOR_TYPE, w: luau_config.VECTOR_TYPE) void {
                get().lua_pushvector(L, x, y, z, w);
            }
        }.call
    else
        struct {
            pub inline fn call(L: ?*lua_State, x: luau_config.VECTOR_TYPE, y: luau_config.VECTOR_TYPE, z: luau_config.VECTOR_TYPE) void {
                get().lua_pushvector(L, x, y, z);
            }
        }.call;
    pub inline fn lua_pushlstring(L: ?*lua_State, s: [*c]const u8, l: usize) void {
        get().lua_pushlstring(L, s, l);
    }
    pub inline fn lua_pushstring(L: ?*lua_State, s: [*c]const u8) void {
        get().lua_pushstring(L, s);
    }
    pub inline fn lua_pushcclosurek(L: ?*lua_State, f: lua_CFunction, debugname: [*c]const u8, nup: c_int, cont: lua_Continuation) void {
        get().lua_pushcclosurek(L, f, debugname, nup, cont);
    }
    pub inline fn lua_pushboolean(L: ?*lua_State, b: c_int) void {
        get().lua_pushboolean(L, b);
    }
    pub inline fn lua_pushthread(L: ?*lua_State) c_int {
        return get().lua_pushthread(L);
    }
    pub inline fn lua_pushlightuserdatatagged(L: ?*lua_State, p: ?*anyopaque, tag: c_int) void {
        get().lua_pushlightuserdatatagged(L, p, tag);
    }
    pub inline fn lua_newuserdatatagged(L: ?*lua_State, sz: usize, tag: c_int) ?*anyopaque {
        return get().lua_newuserdatatagged(L, sz, tag);
    }
    pub inline fn lua_newuserdatataggedwithmetatable(L: ?*lua_State, sz: usize, tag: c_int) ?*anyopaque {
        return get().lua_newuserdatataggedwithmetatable(L, sz, tag);
    }
    pub inline fn lua_newuserdatadtor(L: ?*lua_State, sz: usize, dtor: lua_Destructor) ?*anyopaque {
        return get().lua_newuserdatadtor(L, sz, dtor);
    }
    pub inline fn lua_newbuffer(L: ?*lua_State, sz: usize) ?*anyopaque {
        return get().lua_newbuffer(L, sz);
    }

    // Get
    pub inline fn lua_gettable(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_gettable(L, idx);
    }
    pub inline fn lua_getfield(L: ?*lua_State, idx: c_int, k: [*c]const u8) c_int {
        return get().lua_getfield(L, idx, k);
    }
    pub inline fn lua_rawgetfield(L: ?*lua_State, idx: c_int, k: [*c]const u8) c_int {
        return get().lua_rawgetfield(L, idx, k);
    }
    pub inline fn lua_rawget(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_rawget(L, idx);
    }
    pub inline fn lua_rawgeti(L: ?*lua_State, idx: c_int, n: c_int) c_int {
        return get().lua_rawgeti(L, idx, n);
    }
    pub inline fn lua_createtable(L: ?*lua_State, narr: c_int, nrec: c_int) void {
        get().lua_createtable(L, narr, nrec);
    }
    pub inline fn lua_setreadonly(L: ?*lua_State, idx: c_int, enabled: c_int) void {
        get().lua_setreadonly(L, idx, enabled);
    }
    pub inline fn lua_getreadonly(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_getreadonly(L, idx);
    }
    pub inline fn lua_setsafeenv(L: ?*lua_State, idx: c_int, enabled: c_int) void {
        get().lua_setsafeenv(L, idx, enabled);
    }
    pub inline fn lua_getmetatable(L: ?*lua_State, objindex: c_int) c_int {
        return get().lua_getmetatable(L, objindex);
    }
    pub inline fn lua_getfenv(L: ?*lua_State, idx: c_int) void {
        get().lua_getfenv(L, idx);
    }

    // Set
    pub inline fn lua_settable(L: ?*lua_State, idx: c_int) void {
        get().lua_settable(L, idx);
    }
    pub inline fn lua_setfield(L: ?*lua_State, idx: c_int, k: [*c]const u8) void {
        get().lua_setfield(L, idx, k);
    }
    pub inline fn lua_rawsetfield(L: ?*lua_State, idx: c_int, k: [*c]const u8) void {
        get().lua_rawsetfield(L, idx, k);
    }
    pub inline fn lua_rawset(L: ?*lua_State, idx: c_int) void {
        get().lua_rawset(L, idx);
    }
    pub inline fn lua_rawseti(L: ?*lua_State, idx: c_int, n: c_int) void {
        get().lua_rawseti(L, idx, n);
    }
    pub inline fn lua_setmetatable(L: ?*lua_State, objindex: c_int) c_int {
        return get().lua_setmetatable(L, objindex);
    }
    pub inline fn lua_setfenv(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_setfenv(L, idx);
    }

    // Load & Call
    pub inline fn luau_load(L: ?*lua_State, chunkname: [*c]const u8, data: [*c]const u8, size: usize, env: c_int) c_int {
        return get().luau_load(L, chunkname, data, size, env);
    }
    pub inline fn luau_loadlazy(
        L: ?*lua_State,
        chunkname: [*c]const u8,
        data: [*c]const u8,
        size: usize,
        env: c_int,
        owner: ?*anyopaque,
        release: ?*const fn (?*anyopaque) callconv(.c) void,
    ) c_int {
        return get().luau_loadlazy(L, chunkname, data, size, env, owner, release);
    }
    pub inline fn lua_call(L: ?*lua_State, nargs: c_int, nresults: c_int) void {
        get().lua_call(L, nargs, nresults);
    }
    pub inline fn lua_pcall(L: ?*lua_State, nargs: c_int, nresults: c_int, errfunc: c_int) c_int {
        return get().lua_pcall(L, nargs, nresults, errfunc);
    }
    pub inline fn lua_cpcall(L: ?*lua_State, func: lua_CFunction, ud: ?*anyopaque) c_int {
        return get().lua_cpcall(L, func, ud);
    }
    pub inline fn lua_callyieldable(L: ?*lua_State, nargs: c_int, nresults: c_int) c_int {
        return get().lua_callyieldable(L, nargs, nresults);
    }
    pub inline fn lua_pcallyieldable(L: ?*lua_State, nargs: c_int, nresults: c_int, errfunc: c_int) c_int {
        return get().lua_pcallyieldable(L, nargs, nresults, errfunc);
    }

    // Coroutine
    pub inline fn lua_yield(L: ?*lua_State, nresults: c_int) c_int {
        return get().lua_yield(L, nresults);
    }
    pub inline fn lua_break(L: ?*lua_State) c_int {
        return get().lua_break(L);
    }
    pub inline fn lua_resume(L: ?*lua_State, from: ?*lua_State, narg: c_int) c_int {
        return get().lua_resume(L, from, narg);
    }
    pub inline fn lua_resumeerror(L: ?*lua_State, from: ?*lua_State) c_int {
        return get().lua_resumeerror(L, from);
    }
    pub inline fn lua_status(L: ?*lua_State) c_int {
        return get().lua_status(L);
    }
    pub inline fn lua_isyieldable(L: ?*lua_State) c_int {
        return get().lua_isyieldable(L);
    }
    pub inline fn lua_getthreaddata(L: ?*lua_State) ?*anyopaque {
        return get().lua_getthreaddata(L);
    }
    pub inline fn lua_setthreaddata(L: ?*lua_State, data: ?*anyopaque) void {
        get().lua_setthreaddata(L, data);
    }
    pub inline fn lua_costatus(L: ?*lua_State, co: ?*lua_State) c_int {
        return get().lua_costatus(L, co);
    }
    pub inline fn lua_hasfinalizers(L: ?*lua_State) c_int {
        return get().lua_hasfinalizers(L);
    }
    pub inline fn lua_pushfinalizerfunction(L: ?*lua_State, co: ?*lua_State, toclose: c_int) void {
        get().lua_pushfinalizerfunction(L, co, toclose);
    }
    pub inline fn lua_addfinalizer(L: ?*lua_State, co: ?*lua_State, idx: c_int) void {
        get().lua_addfinalizer(L, co, idx);
    }

    // GC & Memory
    pub inline fn lua_gc(L: ?*lua_State, what: c_int, data: c_int) c_int {
        return get().lua_gc(L, what, data);
    }
    pub inline fn lua_setmemcat(L: ?*lua_State, category: c_int) void {
        get().lua_setmemcat(L, category);
    }
    pub inline fn lua_totalbytes(L: ?*lua_State, category: c_int) usize {
        return get().lua_totalbytes(L, category);
    }

    // Misc
    pub inline fn lua_error(L: ?*lua_State) noreturn {
        get().lua_error(L);
    }
    pub inline fn lua_next(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_next(L, idx);
    }
    pub inline fn lua_rawiter(L: ?*lua_State, idx: c_int, iter: c_int) c_int {
        return get().lua_rawiter(L, idx, iter);
    }
    pub inline fn lua_concat(L: ?*lua_State, n: c_int) void {
        get().lua_concat(L, n);
    }
    pub inline fn lua_encodepointer(L: ?*lua_State, p: usize) usize {
        return get().lua_encodepointer(L, p);
    }
    pub inline fn lua_clock() f64 {
        return get().lua_clock();
    }
    pub inline fn lua_getupvalue(L: ?*lua_State, funcindex: c_int, n: c_int) [*c]const u8 {
        return get().lua_getupvalue(L, funcindex, n);
    }
    pub inline fn lua_setupvalue(L: ?*lua_State, funcindex: c_int, n: c_int) [*c]const u8 {
        return get().lua_setupvalue(L, funcindex, n);
    }
    pub inline fn lua_ref(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_ref(L, idx);
    }
    pub inline fn lua_unref(L: ?*lua_State, r: c_int) c_int {
        return get().lua_unref(L, r);
    }
    pub inline fn lua_setuserdatatag(L: ?*lua_State, idx: c_int, tag: c_int) void {
        get().lua_setuserdatatag(L, idx, tag);
    }
    pub inline fn lua_setuserdatadtor(L: ?*lua_State, tag: c_int, dtor: lua_Destructor) void {
        get().lua_setuserdatadtor(L, tag, dtor);
    }
    pub inline fn lua_getuserdatadtor(L: ?*lua_State, tag: c_int) lua_Destructor {
        return get().lua_getuserdatadtor(L, tag);
    }
    pub inline fn lua_setuserdatametatable(L: ?*lua_State, tag: c_int) void {
        get().lua_setuserdatametatable(L, tag);
    }
    pub inline fn lua_getuserdatametatable(L: ?*lua_State, tag: c_int) void {
        get().lua_getuserdatametatable(L, tag);
    }
    pub inline fn lua_setlightuserdataname(L: ?*lua_State, tag: c_int, name: [*c]const u8) void {
        get().lua_setlightuserdataname(L, tag, name);
    }
    pub inline fn lua_getlightuserdataname(L: ?*lua_State, tag: c_int) [*c]const u8 {
        return get().lua_getlightuserdataname(L, tag);
    }
    pub inline fn lua_clonefunction(L: ?*lua_State, idx: c_int) void {
        get().lua_clonefunction(L, idx);
    }
    pub inline fn lua_usesexport(L: ?*lua_State, idx: c_int) c_int {
        return get().lua_usesexport(L, idx);
    }
    pub inline fn lua_cleartable(L: ?*lua_State, idx: c_int) void {
        get().lua_cleartable(L, idx);
    }
    pub inline fn lua_clonetable(L: ?*lua_State, idx: c_int) void {
        get().lua_clonetable(L, idx);
    }
    pub inline fn lua_callbacks(L: ?*lua_State) [*c]lua_Callbacks {
        return get().lua_callbacks(L);
    }
    pub inline fn lua_getallocf(L: ?*lua_State, ud: [*c]?*anyopaque) lua_Alloc {
        return get().lua_getallocf(L, ud);
    }
    pub inline fn lua_registeruserdatadirectfieldget(L: ?*lua_State, tag: c_int, field: [*c]const u8, f: lua_UserdataDirectFieldGet) void {
        get().lua_registeruserdatadirectfieldget(L, tag, field, f);
    }

    // Debug
    pub inline fn lua_stackdepth(L: ?*lua_State) c_int {
        return get().lua_stackdepth(L);
    }
    pub inline fn lua_getinfo(L: ?*lua_State, level: c_int, what: [*c]const u8, ar: [*c]lua_Debug) c_int {
        return get().lua_getinfo(L, level, what, ar);
    }
    pub inline fn lua_getargument(L: ?*lua_State, level: c_int, n: c_int) c_int {
        return get().lua_getargument(L, level, n);
    }
    pub inline fn lua_getlocal(L: ?*lua_State, level: c_int, n: c_int) [*c]const u8 {
        return get().lua_getlocal(L, level, n);
    }
    pub inline fn lua_setlocal(L: ?*lua_State, level: c_int, n: c_int) [*c]const u8 {
        return get().lua_setlocal(L, level, n);
    }
    pub inline fn lua_singlestep(L: ?*lua_State, enabled: c_int) void {
        get().lua_singlestep(L, enabled);
    }
    pub inline fn lua_breakpoint(L: ?*lua_State, funcindex: c_int, line: c_int, enabled: c_int) c_int {
        return get().lua_breakpoint(L, funcindex, line, enabled);
    }
    pub inline fn lua_getcoverage(L: ?*lua_State, funcindex: c_int, context: ?*anyopaque, callback: lua_Coverage) void {
        get().lua_getcoverage(L, funcindex, context, callback);
    }
    pub inline fn lua_getcounters(L: ?*lua_State, funcindex: c_int, context: ?*anyopaque, functionvisit: lua_CounterFunction, countervisit: lua_CounterValue) void {
        get().lua_getcounters(L, funcindex, context, functionvisit, countervisit);
    }
    pub inline fn lua_debugtrace(L: ?*lua_State) [*c]const u8 {
        return get().lua_debugtrace(L);
    }

    // Auxlib
    pub inline fn luaL_callmeta(L: ?*lua_State, obj: c_int, e: [*c]const u8) c_int {
        return get().luaL_callmeta(L, obj, e);
    }
    pub inline fn luaL_typeerrorL(L: ?*lua_State, narg: c_int, tname: [*c]const u8) noreturn {
        get().luaL_typeerrorL(L, narg, tname);
    }
    pub inline fn luaL_argerrorL(L: ?*lua_State, narg: c_int, extramsg: [*c]const u8) noreturn {
        get().luaL_argerrorL(L, narg, extramsg);
    }
    pub inline fn luaL_checkudata(L: ?*lua_State, ud: c_int, tname: [*c]const u8) ?*anyopaque {
        return get().luaL_checkudata(L, ud, tname);
    }
    pub inline fn luaL_tolstring(L: ?*lua_State, idx: c_int, len: [*c]usize) [*c]const u8 {
        return get().luaL_tolstring(L, idx, len);
    }
    pub inline fn luaL_newstate() ?*lua_State {
        return get().luaL_newstate();
    }
    pub inline fn luaL_findtable(L: ?*lua_State, idx: c_int, fname: [*c]const u8, szhint: c_int) [*c]const u8 {
        return get().luaL_findtable(L, idx, fname, szhint);
    }
    pub inline fn luaL_typename(L: ?*lua_State, idx: c_int) [*c]const u8 {
        return get().luaL_typename(L, idx);
    }
    pub inline fn luaL_openlibs(L: ?*lua_State) void {
        get().luaL_openlibs(L);
    }
    pub inline fn luaL_sandbox(L: ?*lua_State) void {
        get().luaL_sandbox(L);
    }
    pub inline fn luaL_sandboxthread(L: ?*lua_State) void {
        get().luaL_sandboxthread(L);
    }

    // Macros from lualib.h
    pub const luaL_typeerror = luaL_typeerrorL;
    pub const luaL_callyieldable = lua_callyieldable;

    // Builtin libs
    pub inline fn luaopen_base(L: ?*lua_State) c_int {
        return get().luaopen_base(L);
    }
    pub inline fn luaopen_coroutine(L: ?*lua_State) c_int {
        return get().luaopen_coroutine(L);
    }
    pub inline fn luaopen_table(L: ?*lua_State) c_int {
        return get().luaopen_table(L);
    }
    pub inline fn luaopen_os(L: ?*lua_State) c_int {
        return get().luaopen_os(L);
    }
    pub inline fn luaopen_string(L: ?*lua_State) c_int {
        return get().luaopen_string(L);
    }
    pub inline fn luaopen_bit32(L: ?*lua_State) c_int {
        return get().luaopen_bit32(L);
    }
    pub inline fn luaopen_buffer(L: ?*lua_State) c_int {
        return get().luaopen_buffer(L);
    }
    pub inline fn luaopen_utf8(L: ?*lua_State) c_int {
        return get().luaopen_utf8(L);
    }
    pub inline fn luaopen_math(L: ?*lua_State) c_int {
        return get().luaopen_math(L);
    }
    pub inline fn luaopen_debug(L: ?*lua_State) c_int {
        return get().luaopen_debug(L);
    }
    pub inline fn luaopen_vector(L: ?*lua_State) c_int {
        return get().luaopen_vector(L);
    }
};

pub const c_api = if (build_config.external_api) dispatch else c_raw;

test {
    std.testing.refAllDecls(dispatch);
}

test "bind validation" {
    const saved = current;
    defer current = saved;

    var fake: LuauApi = undefined;
    fake.abi_version = ABI_VERSION;
    fake.struct_size = @sizeOf(LuauApi);
    fake.luau_version_major = @intCast(build_config.luau_version.major);
    fake.luau_version_minor = @intCast(build_config.luau_version.minor);
    fake.vector_size = if (build_config.use_4_vector) 4 else 3;
    fake.vector_double = if (build_config.use_double_vector) 1 else 0;
    fake.reserved = .{ 0, 0 };

    try bind(&fake);
    try std.testing.expectEqual(&fake, current);

    var bad_abi = fake;
    bad_abi.abi_version = ABI_VERSION + 1;
    try std.testing.expectError(error.AbiVersionMismatch, bind(&bad_abi));

    var bad_size = fake;
    bad_size.struct_size = @sizeOf(LuauApi) - 1;
    try std.testing.expectError(error.StructSizeTooSmall, bind(&bad_size));

    var bad_vec_size = fake;
    bad_vec_size.vector_size = if (build_config.use_4_vector) 3 else 4;
    try std.testing.expectError(error.VectorConfigMismatch, bind(&bad_vec_size));

    var bad_vec_double = fake;
    bad_vec_double.vector_double = if (build_config.use_double_vector) 0 else 1;
    try std.testing.expectError(error.VectorConfigMismatch, bind(&bad_vec_double));

    if (comptime !build_config.external_api) {
        const host = comptime hostTable();
        try bind(&host);
        try std.testing.expectEqual(ABI_VERSION, host.abi_version);
        try std.testing.expectEqual(@as(u32, @sizeOf(LuauApi)), host.struct_size);
    }
}
