"""A Bazel label selects a component. Batch its local dependencies in one Xcode invocation."""

_Module = provider(fields = ["inputs", "names"])

def _build(ctx, inputs, names):
    mode = "assemble" if ctx.attr.assemble else "modules"
    output = ctx.actions.declare_directory(ctx.label.name + ".products")
    ctx.actions.run(
        mnemonic = "JobsOCSimulatorBuild",
        progress_message = "Building %s with Xcode" % ctx.label,
        executable = "/usr/bin/ruby",
        arguments = ["-EUTF-8", ctx.file._driver.path, output.path, ",".join(names.to_list()), mode],
        inputs = depset([ctx.file._driver] + ctx.files._tools, transitive = [inputs]),
        outputs = [output],
        use_default_shell_env = True,
        env = {"LANG": "en_US.UTF-8", "LC_ALL": "en_US.UTF-8"},
        # The installed workspace and DerivedData are mutable machine-local state.
        execution_requirements = {"local": "1", "no-cache": "1"},
    )
    return DefaultInfo(files = depset([output]))

def _impl(ctx):
    inputs = depset(ctx.files.srcs, transitive = [dep[_Module].inputs for dep in ctx.attr.deps])
    names = depset(
        [] if ctx.attr.batch else [ctx.label.name],
        transitive = [dep[_Module].names for dep in ctx.attr.deps],
    )
    return [_Module(inputs = inputs, names = names), _build(ctx, inputs, names)]

_module = rule(
    implementation = _impl,
    attrs = {
        "srcs": attr.label_list(allow_files = True),
        "deps": attr.label_list(providers = [_Module]),
        "batch": attr.bool(),
        "assemble": attr.bool(),
        "_driver": attr.label(default = "//Bazel:build_modules.rb", allow_single_file = True),
        "_tools": attr.label(default = "//Bazel:tools", allow_files = True),
    },
)

def jobs_modules(registry):
    for name, (patterns, deps) in registry.items():
        _module(
            name = name,
            srcs = native.glob(
                patterns,
                exclude = [
                    "**/Tests/**", "**/Test/**", "**/.官网/**", "**/SPMSupport/**",
                    "**/target/**", "**/.build/**", "**/.build-rust-ocr/**",
                    "**/DerivedData/**", "**/build/**", "**/.DS_Store", "**/*.md",
                ],
            ),
            deps = [":" + dep for dep in deps],
            tags = ["manual"],
        )
    _module(
        name = "all_modules",
        batch = True,
        deps = [":" + dep for dep in registry],
    )

def jobs_assemble():
    # Read the dependency provider only. No standalone component action runs here.
    _module(
        name = "assemble",
        batch = True,
        assemble = True,
        deps = [":all_modules"],
        tags = ["manual"],
    )
