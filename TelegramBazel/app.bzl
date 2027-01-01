"""在独立的 CocoaPods 沙盒中构建模拟器应用。"""

def _app_impl(ctx):
    inputs = ctx.files.sources
    manifest = ctx.actions.declare_file(ctx.label.name + ".inputs")
    ctx.actions.write(manifest, "\n".join([f.path for f in inputs]) + "\n")
    app = ctx.actions.declare_directory(ctx.attr.scheme + ".app")
    ctx.actions.run(
        executable = "/usr/bin/ruby",
        arguments = [ctx.file._driver.path, manifest.path, ctx.attr.scheme, app.path],
        inputs = inputs + [ctx.file._driver, manifest],
        outputs = [app],
        mnemonic = "TelegramSimulator",
        progress_message = "Building " + ctx.attr.scheme + " for iOS Simulator",
        use_default_shell_env = True,
        execution_requirements = {"local": "1", "no-cache": "1"},
    )
    return [DefaultInfo(files = depset([app]))]

telegram_app = rule(
    implementation = _app_impl,
    attrs = {
        "scheme": attr.string(mandatory = True),
        "sources": attr.label(allow_files = True, mandatory = True),
        "_driver": attr.label(default = ":assemble.rb", allow_single_file = True),
    },
)
