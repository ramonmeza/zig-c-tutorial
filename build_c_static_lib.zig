const std = @import("std");

pub fn build(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode) *std.Build.Step.Compile {
    const lib = b.addLibrary(.{ .linkage = .static, .name = "zmath-static", .root_module = b.createModule(.{
        .target = target,
        .optimize = optimize,
    }) });

    lib.addIncludePath(b.path("include"));
    lib.addCSourceFiles(.{ .files = &[_][]const u8{"src/zmath.c"} });

    lib.linkLibC();
    var stdio = std.fs.File.stdout().writerStreaming(&.{});

    stdio.interface.print("\nXXBuild static library name {s}. \n", .{lib.out_lib_filename}) catch {};
    return lib;
}
