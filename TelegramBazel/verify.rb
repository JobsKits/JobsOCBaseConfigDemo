# frozen_string_literal: true

require 'yaml'
require 'json'
require 'open3'
require 'pathname'

def assert(condition, message)
  abort message unless condition
end

def lock(root)
  file = root + 'Podfile.lock'
  assert(file.binread == (root + 'Pods/Manifest.lock').binread, "请先在 #{root} 安装锁定的依赖")
  YAML.safe_load(file.read, permitted_classes: [Symbol])
end

base = Pathname.new(__dir__).parent.realpath
language = 'OC'
kit = base + "Telegram#{language}Kit"
demo = "#{kit.basename}Demo"
original = "Jobs#{language}BaseConfigDemo"
workspace = base + "Jobs#{language}WithTelegram.xcworkspace"
stable = lock(base)
sample = lock(base + demo)
names = sample.fetch('SPEC CHECKSUMS').keys
sources = sample.fetch('EXTERNAL SOURCES')
assert(names.sort == sources.keys.sort, '演示包含外部依赖')
assert((stable.fetch('SPEC CHECKSUMS').keys & names).empty?, '两个宿主的 Pod 有交集')
assert(!(base + 'Podfile.lock').read.include?(kit.basename.to_s), '稳定工程引用了 Telegram 组件')
paths = sources.map do |name, entry|
  dir = (base + demo + entry.fetch(:path)).realpath
  assert(dir.parent == kit && (dir + "#{name}.podspec").file?, "越界或缺失组件 #{name}")
  dir.basename.to_s
end
assert(paths.sort == Dir.glob(kit.join('*/*.podspec').to_s).map { |f| File.basename(File.dirname(f)) }.sort,
       '组件目录与锁文件不匹配')
projects = ["#{original}.xcodeproj", 'Pods/Pods.xcodeproj', "#{demo}/#{demo}.xcodeproj",
            "#{demo}/Pods/Telegram#{language}Pods.xcodeproj"]
references = (workspace + 'contents.xcworkspacedata').read.scan(/location\s*=\s*"group:([^"]+)"/).flatten
assert(references.sort == projects.sort, '工作区引用不符合双工程边界')
projects.each { |path| assert((base + path + 'project.pbxproj').file?, "缺少 #{path}") }
out, status = Open3.capture2('xcodebuild', '-workspace', workspace.to_s, '-list', '-json')
assert(status.success?, '无法加载工作区')
schemes = JSON.parse(out).fetch('workspace').fetch('schemes')
[original, demo].each { |name| assert(schemes.count(name) == 1, "缺少或重复 Scheme #{name}") }
puts "#{workspace.basename} · #{original} / #{demo} · #{names.length} local Pods"
