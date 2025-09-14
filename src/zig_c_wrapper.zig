const std = @import("std");
const zmath = @import("zmath.zig");

pub fn main() !void {
    var stdio = std.fs.File.stdout().writerStreaming(&.{});
    try stdio.interface.print("Hello this is zig_wrappper \n", .{});
    const a = 10;
    const b = 5;

    const resultAdd = try zmath.add(a, b);
    try stdio.interface.print("{d} + {d} = {d}\n", .{ a, b, resultAdd });

    const resultSub = try zmath.sub(a, b);
    try stdio.interface.print("{d} - {d} = {d}\n", .{ a, b, resultSub });
}
