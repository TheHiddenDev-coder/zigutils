const fio = @import("file-io");
const utils = @import("utils");
const std = @import("std");

const Io = std.Io;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;
    const arena = init.arena.allocator();

    const stdout = Io.File.stdout();
    var out_buf: [4096]u8 = undefined;
    var out_writer = stdout.writerStreaming(init.io, &out_buf);
    const out = &out_writer.interface;

    const args = try init.minimal.args.toSlice(arena);
    if (args.len < 2) {
        utils.usage();
        return;
    }

    const custom_length = if (std.mem.eql(u8, args[1], "-l")) true else false;
    var failed = false;

    const length: usize = if (custom_length and args.len >= 4) try std.fmt.parseInt(u8, args[2], 10) else 10;

    if (custom_length) {
        for (args[3..]) |arg| {
            var lines = fio.readLines(io, gpa, arg, length) catch |err| {
                switch (err) {
                    error.FileNotFound => {
                        std.log.err("no such file or directory: {s}", .{arg});
                    },
                    error.AccessDenied => {
                        std.log.err("Missing permission to read file {s}", .{arg});
                    },
                    error.StreamTooLong => {
                        std.log.err("A line in {s} is over 4096 bytes (max stream len)", .{arg});
                    },
                    else => {
                        std.log.err("Some error occured: {s}", .{@errorName(err)});
                    },
                }
                failed = true;
                continue;
            };
            defer {
                for (lines.items) |item| {
                    gpa.free(item);
                }
                lines.deinit(gpa);
            }

            for (lines.items) |line| {
                try out.print("{s}\n", .{line});
                try out.flush();
            }
        }
    } else {
        for (args[1..]) |arg| {
            var lines = fio.readLines(init.io, init.gpa, arg, length) catch |err| {
                switch (err) {
                    error.FileNotFound => {
                        std.log.err("no such file or directory: {s}", .{arg});
                    },
                    error.AccessDenied => {
                        std.log.err("Missing permission to read file {s}", .{arg});
                    },
                    error.StreamTooLong => {
                        std.log.err("A line in {s} is over 4096 bytes (max stream len)", .{arg});
                    },
                    else => {
                        std.log.err("Some error occured: {s}", .{@errorName(err)});
                    },
                }
                failed = true;
                continue;
            };
            defer {
                for (lines.items) |item| {
                    gpa.free(item);
                }
                lines.deinit(gpa);
            }

            for (lines.items) |line| {
                try out.print("{s}\n", .{line});
                try out.flush();
            }
        }
    }
    if (failed) std.process.exit(1);
}
