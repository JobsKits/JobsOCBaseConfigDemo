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
# 聚合工作区只列两个应用。每个应用的主分组各自引用一个 Pods 子工程。
def verify_child(project, child)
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
  assert((project.parent + child + 'project.pbxproj').file?, "未安装 #{child}")
end

projects = ["#{original}.xcodeproj", "#{demo}/#{demo}.xcodeproj"]
references = (workspace + 'contents.xcworkspacedata').read.scan(/location\s*=\s*"group:([^"]+)"/).flatten
assert(references == projects, '聚合工作区顶层只保留原应用和 Telegram Demo')
verify_child(base + projects.first, 'Pods/Pods.xcodeproj')
verify_child(base + projects.last, "Pods/Telegram#{language}Pods.xcodeproj")

# 拒绝指回其他 checkout 的链接，避免 Finder 和命令行使用不同的工程。
entries = base + '项目入口'
links = { entries + workspace.basename => workspace }
[[original, base], [demo, base + demo]].each do |name, directory|
  %w[xcworkspace xcodeproj].each do |suffix|
    file = "#{name}.#{suffix}"
    links[entries + "#{name}入口" + file] = directory + file
  end
end
links.each do |link, expected|
  assert(link.symlink? && link.readlink.relative? && link.realpath == expected.realpath, "入口失效 #{link}")
end
out, status = Open3.capture2('xcodebuild', '-workspace', workspace.to_s, '-list', '-json')
assert(status.success?, '无法加载工作区')
schemes = JSON.parse(out).fetch('workspace').fetch('schemes')
["Pods-#{original}", "Pods-#{demo}", original, demo].each { |name| assert(schemes.count(name) == 1, "缺少或重复 Scheme #{name}") }
puts "#{workspace.basename} · #{original} / #{demo} · #{names.length} local Pods"
