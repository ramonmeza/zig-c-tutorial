const std = @import("std");

pub fn build(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, lib: *std.Build.Step.Compile) *std.Build.Step.Compile {
    const exe = b.addExecutable(.{ .name = "zig_app_shared", .root_module = b.createModule(.{
        .root_source_file = b.path("src/zig_c_wrapper.zig"),
        .target = target,
        .optimize = optimize,
    }) });

    // exe.addObjectFile(b.path("zig-out/lib/libzmath-shared.dylib"));
    exe.linkLibrary(lib);
    // exe.addRPath(b.path("zig-out/lib"));

    return exe;
}
