"""Build the iOS Rust/ORT XCFramework without producing files in the checkout."""

def _ios_impl(ctx):
    framework = ctx.actions.declare_directory("JobsOCRCore.xcframework")
    receipt = ctx.actions.declare_file("JobsOCRCore-build.sha256")
    args = ctx.actions.args()
    args.add_all(["-EUTF-8", ctx.file._driver.path, ctx.attr.sdk, framework.path, receipt.path])
    args.add_all(ctx.files.srcs)
    ctx.actions.run(
        executable = "/usr/bin/ruby",
        arguments = [args],
        inputs = ctx.files.srcs + [ctx.file._driver],
        outputs = [framework, receipt],
        mnemonic = "JobsOCRiOS",
        progress_message = "Building JobsOCRCore for iOS and Simulator (Rust + ONNX Runtime)",
        use_default_shell_env = True,
        # Rustup, Cargo and Apple's local SDK use host caches outside the execroot.
        execution_requirements = {"no-remote": "1", "no-sandbox": "1"},
    )
    return [DefaultInfo(files = depset([framework, receipt]))]

_ios = rule(
    implementation = _ios_impl,
    attrs = {
        "srcs": attr.label_list(allow_files = True, mandatory = True),
        "sdk": attr.string(),
        "_driver": attr.label(default = "//Bazel/OCR:build.rb", allow_single_file = True),
    },
)

def jobs_ocr_ios(srcs, sdk = ""):
    """A product checkout supplies Core and CLI, consumer SDKs supply their own build script."""
    _ios(name = "ocr_ios", srcs = srcs, sdk = sdk)
    if sdk:
        _install(name = "install_ocr", product = ":ocr_ios", sdk = sdk)

def _install_impl(ctx):
    installer = ctx.actions.declare_file(ctx.label.name + ".rb")
    ctx.actions.expand_template(
        template = ctx.file._template,
        output = installer,
        substitutions = {"\"@SDK@\"": json.encode(ctx.attr.sdk)},
        is_executable = True,
    )
    return [DefaultInfo(
        executable = installer,
        runfiles = ctx.runfiles(files = ctx.files.product),
    )]

_install = rule(
    implementation = _install_impl,
    executable = True,
    attrs = {
        "product": attr.label(mandatory = True),
        "sdk": attr.string(mandatory = True),
        "_template": attr.label(default = "//Bazel/OCR:install.rb", allow_single_file = True),
    },
)
