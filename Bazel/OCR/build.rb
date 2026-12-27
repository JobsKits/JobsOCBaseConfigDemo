# Preserve the pod's receipt algorithm by giving its builder a private SDK tree.
require 'fileutils'
require 'tmpdir'

def sdk_path(path, sdk)
  unless sdk.empty?
    abort "Unexpected OCR input #{path}" unless path.start_with?("#{sdk}/")
    return path.delete_prefix("#{sdk}/")
  end

  case path
  when 'Bazel/OCR/BuildRustOCR.command' then 'Scripts/BuildRustOCR.command'
  when 'Bazel/OCR/ONNXRuntime.json' then 'Source/ONNXRuntime.json'
  when '代码/项目代码/C/JobsOCRCore.h' then 'Source/JobsOCR/include/JobsOCRCore.h'
  when '代码/项目代码/CLI/main.rs' then 'Source/JobsOCR/src/main.rs'
  when %r{\A代码/项目代码/Core/} then path.sub('代码/项目代码/Core/', 'Source/JobsOCR/')
  else abort "Unexpected OCR input #{path}"
  end
end

sdk, framework, receipt, *inputs = ARGV
Dir.mktmpdir('jobs-ocr-ios-') do |root|
  inputs.each do |input|
    destination = File.join(root, sdk_path(input, sdk))
    FileUtils.mkdir_p(File.dirname(destination))
    FileUtils.cp(input, destination)
  end
  if sdk.empty?
    manifest = File.join(root, 'Source/JobsOCR/Cargo.toml')
    text = File.read(manifest)
    abort 'Unsupported Core manifest' unless text.sub!('crate-type = ["rlib"]', 'crate-type = ["rlib", "staticlib"]') &&
                                             text.sub!('path = "../CLI/main.rs"', 'path = "src/main.rs"')
    File.write(manifest, text)
  end

  command = ['/bin/zsh', File.join(root, 'Scripts/BuildRustOCR.command'), '--non-interactive', '--ios-only']
  command << '--offline' if ENV['JOBS_OCR_OFFLINE'] == '1'
  abort 'Rust OCR build failed' unless system(*command, chdir: root)

  FileUtils.mkdir_p(framework)
  FileUtils.cp_r(File.join(root, 'Frameworks/JobsOCRCore.xcframework/.'), framework)
  FileUtils.cp(File.join(root, 'Frameworks/.JobsOCRCore-build.sha256'), receipt)
end
