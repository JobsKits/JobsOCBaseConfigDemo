require 'open3'
require 'tmpdir'
require_relative 'registry'

def check(value, message)
  abort message unless value
end

def swift_product(dir, product)
  text, error, status = Dir.mktmpdir('JobsManifest-') do |scratch|
    Open3.capture3('xcrun', 'swift', 'package', '--package-path', dir, '--scratch-path', scratch, 'dump-package')
  end
  check(status.success?, "Cannot parse #{dir}/Package.swift: #{error}")
  check(JSON.parse(text).fetch('products').any? { |item| item.fetch('name') == product },
        "Missing SwiftPM product #{product} in #{dir}")
end

JobsRegistry.check_install
entries = JobsRegistry.check
scheme = JobsHost::SCHEME
entry = "项目入口/#{scheme}入口"
workspace = File.read("#{entry}/#{scheme}.xcworkspace/contents.xcworkspacedata")
%W[#{scheme}.xcodeproj ../../Pods/Pods.xcodeproj].each do |project|
  check(workspace.include?("group:#{project}"), "Missing workspace member #{project}")
end
project = "#{entry}/#{scheme}.xcodeproj/project.pbxproj"
json, status = Open3.capture2('plutil', '-convert', 'json', '-o', '-', project)
check(status.success?, "Cannot read #{project}")
objects = JSON.parse(json).fetch('objects')
targets = objects.select { |_, obj| obj['isa'] == 'PBXNativeTarget' }
[scheme, "#{scheme}Tests", 'JobsOCWidgetExtension'].each do |name|
  check(targets.values.one? { |obj| obj['name'] == name }, "Missing or duplicate target #{name}")
end
host_id, host = targets.find { |_, obj| obj['name'] == scheme }
phases = host.fetch('buildPhases').map { |key| objects.fetch(key) }
names = phases.map { |phase| phase['name'] || phase.fetch('isa') }
required = ['[CP] Check Pods Manifest.lock', 'PBXSourcesBuildPhase', 'PBXFrameworksBuildPhase',
            'PBXResourcesBuildPhase', '[CP] Embed Pods Frameworks', '[CP] Copy Pods Resources',
            'Package Markdown Documents', 'Embed App Extensions', 'Save Build IPA']
hooks = %w[pre_install post_install post_integrate recover_xcode_pif_after_pod_install!
           run_pod_install_post_scripts jobs_schedule_dependency_sync]
if JobsLayout::PODS
  require_relative 'build_pods'
  JobsPodsBuild.check_targets(entries.keys)
  hooks << 'generate_jobs_spm_manifests'
  swift_product('.', 'JobsAllPods')
  package = File.read('Package.swift')
  manifests = []
  entries.each do |name, (paths, _)|
    path = paths.first
    tool = name == 'JobsAppIconRibbon'
    manifests << [path, tool ? 'jobs-app-icon-ribbon' : name]
    next if tool
    check(package.include?(".package(path: \"#{path}\")") && package.include?(".product(name: \"#{name}\""),
          "Missing #{name} in JobsAllPods")
  end
  # Bound SwiftPM subprocesses on CI and leave no .build directories in the checkout.
  manifests.each_slice(3) do |batch|
    batch.map { |path, name| Thread.new { swift_product(path, name) } }.each(&:value)
  end
else
  required.insert(1, 'Generate AppIcon Environment Ribbon')
  JobsLayout.check_membership(objects, host_id)
end

missing = required - names
check(missing.empty?, "Missing Xcode phases: #{missing.join(', ')}")
podfile = File.read('Podfile')
check(podfile.lines.map(&:strip).include?("project '#{entry}/#{scheme}.xcodeproj'"),
      'Podfile must select the application project in its own entry directory.')
hooks.each { |hook| check(podfile.include?(hook), "Missing integration hook: #{hook}") }
check(File.file?(JobsHost::STABILITY), 'Missing stability runner')
puts "Verified #{entries.size} components, #{names.size} host phases, Podfile hooks and workspace targets."
