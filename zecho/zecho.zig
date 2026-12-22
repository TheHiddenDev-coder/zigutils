const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const stdout = std.Io.File.stdout();
    var out_buf: [4096]u8 = undefined;
    var writer = stdout.writer(init.io, &out_buf);
    const out = &writer.interface;

    if (args.len < 2) {
        std.debug.print("Usage:\n", .{});
        std.debug.print("\t`zecho '<text>'` -> print said text to stdout\n", .{});
        std.debug.print("\tUse pipes for redirecting output to file\n", .{});
        return;
    }

    for (args[1..]) |arg| {
        try out.print("{s}\n", .{arg});
    }

    try out.flush();
}
