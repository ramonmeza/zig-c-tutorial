const std = @import("std");

pub fn build(b: *std.Build, target: std.Build.ResolvedTarget, optimize: std.builtin.OptimizeMode, lib: *std.Build.Step.Compile) *std.Build.Step.Compile {
    const exe = b.addExecutable(.{ .name = "c_app_with_static_lib", .root_module = b.createModule(.{
        .target = target,
        .optimize = optimize,
    }) });

    exe.addIncludePath(b.path("include"));
    exe.addCSourceFiles(.{ .files = &[_][]const u8{"src/c_app.c"} }); //, "src/zmath.c" } });
    exe.linkLibrary(lib);
    exe.linkLibC();

    return exe;
}
