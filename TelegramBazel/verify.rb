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
entries = base + '项目入口'
workspace = entries + "Jobs#{language}WithTelegram.xcworkspace"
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
# 聚合工作区只列两个应用。每个应用的主分组各自引用一个 Pods 子工程。
def verify_child(project, child, source)
  data, status = Open3.capture2('/usr/bin/plutil', '-convert', 'json', '-o', '-', (project + 'project.pbxproj').to_s)
  assert(status.success?, "无法解析工程索引 #{project.basename}")
  index = JSON.parse(data)
  objects = index.fetch('objects')
  main = objects.fetch(index.fetch('rootObject')).fetch('mainGroup')
  refs = objects.fetch(main).fetch('children').map { |id| objects.fetch(id) }
  children = refs.select { |ref| ref['isa'] == 'PBXFileReference' && ref['lastKnownFileType'] == 'wrapper.pb-project' }
  pods = children.select { |ref| ref['path'].to_s.start_with?('Pods/') }
  assert(pods.size == 1 && pods.first['path'] == child && pods.first['sourceTree'] == '<group>',
         "#{project.basename} 必须直接引用自己的 #{child}")
  relative = objects.fetch(index.fetch('rootObject')).fetch('projectDirPath')
  assert((project.parent + relative).realpath == source, "源码根目录不匹配 #{project}")
  assert((source + child + 'project.pbxproj').file?, "未安装 #{child}")
end

projects = [original, demo].map { |name| "#{name}入口/#{name}.xcodeproj" }
references = (workspace + 'contents.xcworkspacedata').read.scan(/location\s*=\s*"group:([^"]+)"/).flatten
assert(references == projects, '聚合工作区顶层只保留原应用和 Telegram Demo')
verify_child(entries + projects.first, 'Pods/Pods.xcodeproj', base)
verify_child(entries + projects.last, "Pods/Telegram#{language}Pods.xcodeproj", base + demo)

# 入口必须是仓库内的实体包。Pods 工程由各自的 Podfile 生成。
[base, base + demo].each do |source|
  assert(source.children.none? { |item| %w[.xcodeproj .xcworkspace].include?(item.extname) }, "旧入口残留在 #{source}")
end
packages = [workspace]
[original, demo].each do |name|
  directory = entries + "#{name}入口"
  %w[xcworkspace xcodeproj].each { |suffix| packages << directory + "#{name}.#{suffix}" }
end
packages.each do |package|
  file = package + (package.extname == '.xcworkspace' ? 'contents.xcworkspacedata' : 'project.pbxproj')
  assert(file.file? && file.realpath == file, "缺少实体入口 #{package}")
end
out, status = Open3.capture2('xcodebuild', '-workspace', workspace.to_s, '-list', '-json')
assert(status.success?, '无法加载工作区')
schemes = JSON.parse(out).fetch('workspace').fetch('schemes')
["Pods-#{original}", "Pods-#{demo}", original, demo].each { |name| assert(schemes.count(name) == 1, "缺少或重复 Scheme #{name}") }
puts "#{workspace.basename} · #{original} / #{demo} · #{names.length} local Pods"
