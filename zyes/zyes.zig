const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const stdout = std.Io.File.stdout();
    var out_buf: [4096]u8 = undefined;
    var writer = stdout.writer(init.io, &out_buf);
    const out = &writer.interface;

    if (args.len > 2) {
        std.debug.print("Usage:\n", .{});
        std.debug.print("\t`zyes '<text>'` -> infinitely prints <text> (stop with ^C)\n", .{});
        std.debug.print("\tAny greater amount of arguments is invalid (leaving the argument blank will print 'yes')\n", .{});
        return;
    }

    const given_text = if (args.len > 1) args[1] else "yes";

    while (true) {
        if (out.end + given_text.len >= 4096) {
            try out.flush();
        }

        try out.print("{s}\n", .{given_text});
    }
}
