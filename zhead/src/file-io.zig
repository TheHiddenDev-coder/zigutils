const utils = @import("utils");
const std = @import("std");

const Io = std.Io;
const Alloc = std.mem.Allocator;

const MAX_LINE_SIZE = 4096;

pub fn readLines(
    io: Io,
    gpa: Alloc,
    path: []const u8,
    count: usize,
) !std.ArrayList([]u8) {
    var lines: std.ArrayList([]u8) = .empty;
    errdefer {
        for (lines.items) |item| {
            gpa.free(item);
        }
        lines.deinit(gpa);
    }

    const file = try Io.Dir.cwd().openFile(io, path, .{});
    defer file.close(io);
    var buf: [MAX_LINE_SIZE]u8 = undefined;
    var reader = file.reader(io, &buf);
    const in = &reader.interface;

    while (lines.items.len < count) {
        const line = try in.takeDelimiter('\n') orelse break;

        const copy = try gpa.dupe(u8, line);
        errdefer gpa.free(copy);

        try lines.append(gpa, copy);
    }

    return lines;
}
