const c = @import("api.zig").c_api;
const build_config = @import("config");

const lua = @import("lua.zig");

const LuauClock = struct {
    extern "c" fn lua_clock() f64;
};

pub fn clock() f64 {
    if (comptime build_config.external_api)
        return c.lua_clock();
    return LuauClock.lua_clock();
}
