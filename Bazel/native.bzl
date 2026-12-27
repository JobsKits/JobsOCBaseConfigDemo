"""Build selected production sources directly, independently of CocoaPods and the host."""

load("@rules_apple//apple:ios.bzl", "ios_application", "ios_unit_test")
load("@rules_cc//cc:objc_library.bzl", "objc_library")
load("@rules_xcodeproj//xcodeproj:xcodeproj.bzl", "xcodeproj")

_NATIVE = [
    "JobsAsyncUIKit",
    "JobsAvatarInitials",
    "JobsOCListCellContextMenu",
    "JobsOCStabilitySupport",
    "JobsRandomUtils",
    "JobsStringUtils",
]

def jobs_native_modules(registry):
    """Use each checkout's verified registry, excluding test fixtures and SwiftPM shim headers."""
    targets = []
    for name in _NATIVE:
        patterns, dependencies = registry[name]
        missing = [dep for dep in dependencies if dep not in _NATIVE]
        if missing:
            fail("Native dependencies of %s require review: %s" % (name, missing))
        files = native.glob(
            patterns,
            exclude = ["**/Tests/**", "**/Test/**", "**/SPMSupport/**", "**/.build/**", "**/build/**"],
        )
        srcs = [path for path in files if path.endswith(".m")]
        hdrs = [path for path in files if path.endswith(".h")]
        if not srcs or not hdrs:
            fail("Missing Objective-C implementation or headers for " + name)
        frameworks = ["Foundation", "UIKit"]
        if name == "JobsAsyncUIKit":
            frameworks += ["CoreGraphics", "CoreText", "ImageIO", "QuartzCore", "UniformTypeIdentifiers"]
        objc_library(
            name = "native_" + name,
            srcs = srcs,
            hdrs = hdrs,
            includes = sorted({path.rpartition("/")[0]: True for path in hdrs}),
            sdk_frameworks = frameworks,
            deps = [":native_" + dep for dep in dependencies],
            tags = ["manual"],
        )
        targets.append(":native_" + name)

    native.filegroup(
        name = "native_modules",
        srcs = targets,
        tags = ["manual"],
    )
    objc_library(
        name = "JobsOCNativeTestCases",
        srcs = ["//Bazel:JobsOCNativeTests.m"],
        deps = targets,
        testonly = True,
        tags = ["manual"],
    )
    ios_unit_test(
        name = "JobsOCNativeTests",
        visibility = ["//visibility:public"],
        minimum_os_version = "16.6",
        deps = [":JobsOCNativeTestCases"],
        tags = ["manual"],
    )
    objc_library(
        name = "AvatarDemo",
        sdk_frameworks = ["CoreGraphics"],
        srcs = ["//Bazel:App/AvatarDemo.m"],
        deps = [":native_JobsAvatarInitials"],
        tags = ["manual"],
    )
    ios_application(
        name = "JobsOCBazel",
        visibility = ["//visibility:public"],
        bundle_id = "com.jobskits.JobsOCBazel",
        families = ["iphone", "ipad"],
        infoplists = ["//Bazel:App/Info.plist"],
        minimum_os_version = "16.6",
        deps = [":AvatarDemo"],
        tags = ["manual"],
    )
    # Keep the standalone app independent of test-only code in both views.
    for name, roots, focus in [
        ("xcodeproj", [":JobsOCBazel"], [":JobsOCBazel", ":AvatarDemo", ":native_JobsAvatarInitials"]),
        ("xcodeproj_all", [":JobsOCBazel", ":JobsOCNativeTests"], []),
    ]:
        xcodeproj(
            name = name,
            bazel_path = "./bazelw",
            install_directory = "",
            project_name = "JobsOCBazel",
            focused_targets = focus,
            tags = ["manual"],
            top_level_targets = roots,
        )
