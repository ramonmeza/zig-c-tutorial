const std = @import("std");
const zmath = @cImport(@cInclude("zmath.h"));

pub fn main() !void {
    // const stdio = std.io.getStdOut().writer();
    var stdio = std.fs.File.stdout().writerStreaming(&.{});
    try stdio.interface.print("zig_call_c_app.zig .. calls zmath.c \n", .{});
    const a = 10;
    const b = 5;

    const resultAdd = zmath.add(a, b);
    try stdio.interface.print("{} + {} = {}\n", .{ a, b, resultAdd });

    const resultSub = zmath.sub(a, b);
    try stdio.interface.print("{} - {} = {}\n", .{ a, b, resultSub });
}
