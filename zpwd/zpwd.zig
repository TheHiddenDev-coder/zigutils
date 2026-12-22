const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const stdout = std.Io.File.stdout();
    var out_buf: [4096]u8 = undefined;
    var writer = stdout.writer(init.io, &out_buf);
    const out = &writer.interface;

    const cwd = try std.process.currentPathAlloc(init.io, init.gpa);
    defer init.gpa.free(cwd);

    try out.print("Current Working Directory: {s}\n", .{cwd});
    try out.flush();
}
