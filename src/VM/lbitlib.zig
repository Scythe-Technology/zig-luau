const c = @import("api.zig").c_api;

const lua = @import("lua.zig");

pub inline fn open(L: *lua.State) void {
    _ = c.luaopen_bit32(@ptrCast(L));
}
