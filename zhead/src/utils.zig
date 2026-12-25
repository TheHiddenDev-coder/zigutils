const print = @import("std").debug.print;

pub fn usage() void {
    print("Usage:\n", .{});
    print("\tzhead <path> -> print the first 10 lines of the file at <path>\n", .{});
    print("\tzhead -l 15 <path> -> print the first 15 lines of the file at <path>\n", .{});
    print("\tzhead <path1> <path1> -> print the first 10 lines of the files at <path1> and <path2>\n", .{});
    print("\tzhead -l 15 <path1> <path2> -> print the first 15 lines of the files at <path1> and <path2>", .{});
}
