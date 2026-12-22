const std = @import("std");
const Io = std.Io;

fn readFile(io: Io, gpa: std.mem.Allocator, path: []const u8) ![]u8 {
    const file = try Io.Dir.cwd().openFile(io, path, .{});
    defer file.close(io);

    const MAX_FILE_SIZE = comptime 15 << 20; // 15 MiB

    var buf: [4096]u8 = undefined;
    var reader = file.reader(io, &buf);

    return reader.interface.allocRemaining(gpa, .limited(MAX_FILE_SIZE));
}

fn usage() void {
    std.debug.print("Usage:", .{});
    std.debug.print("\tzcat <path> -> Print the contents of the file located at <path>", .{});
    std.debug.print("\tzcat <path> <path> -> Print contents of both files in order.", .{});
    std.debug.print("\tSo on and so forth.", .{});
    std.debug.print("Note: I am aware of the fact that the actual cat command allows you to also give it prompts via stdin.\nI'm just very lazy and didn't want to implement that.", .{});
}

pub fn main(init: std.process.Init) !void {
    const io = init.io; // Because I'm lazy
    const args = try init.minimal.args.toSlice(init.gpa);
    defer init.gpa.free(args);
    const stdout = Io.File.stdout();

    if (args.len < 2) {
        usage();
        return;
    }

    for (args[1..], 0..) |arg, idx| {
        const contents = readFile(io, init.gpa, arg) catch |err| {
            switch (err) {
                error.StreamTooLong => std.debug.print("zcat: {s}: file is over 15 MiB", .{arg}),
                error.FileNotFound => std.debug.print("zcat: {s}: No such file or directory", .{arg}),
                error.OutOfMemory => std.debug.print("zcat: System out of memory", .{}),
                error.AccessDenied => std.debug.print("zcat: No permission to run program", .{}),
                else => std.debug.print("zcat: An unexpected issue occured\nerr:{s} arg:{s}", .{ @errorName(err), arg }), // Yes, I am intentionally making this last one sound intimidating for normal users
            }
            std.process.exit(1);
        };
        defer init.gpa.free(contents);

        if (idx != 0) try stdout.writeStreamingAll(io, "\n");
        try stdout.writeStreamingAll(io, contents);
    }
}
