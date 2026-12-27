"""Run workspace tools on the checkout so existing Podfile hooks and Xcode phases still run."""

def _workspace_tool_impl(ctx):
    script = ctx.actions.declare_file(ctx.label.name + ".sh")
    ctx.actions.write(
        output = script,
        content = """#!/bin/bash
set -eu
cd "$BUILD_WORKSPACE_DIRECTORY"
exec /usr/bin/ruby Bazel/workspace.rb %s "$@"
""" % ctx.label.name,
        is_executable = True,
    )
    return [DefaultInfo(executable = script)]

workspace_tool = rule(
    implementation = _workspace_tool_impl,
    executable = True,
)
