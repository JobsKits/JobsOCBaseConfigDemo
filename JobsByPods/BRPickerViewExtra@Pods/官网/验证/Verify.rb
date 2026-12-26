# 在临时应用中链接宿主已安装的 CocoaPods，取用真实 UIKit 控件与 XCUITest 事件。
require 'tmpdir'
require 'fileutils'
require 'shellwords'
require 'xcodeproj'

def run!(*args)
  system(*args) || abort("命令失败 #{args.first}")
end

def create_project(tmp, products, pods)
  project = Xcodeproj::Project.new(File.join(tmp, 'PickerHost.xcodeproj'))
  app = project.new_target(:application, 'PickerHost', :ios, '17.0')
  tests = project.new_target(:ui_test_bundle, 'PickerUITests', :ios, '17.0')
  tests.add_dependency(app)
  frameworks = Dir[File.join(products, '**', '*.framework')].sort
  config = File.join(pods, 'Target Support Files/BRPickerViewExtra/BRPickerViewExtra.unit-stability.debug.xcconfig')
  flags = File.readlines(config).find { |line| line.start_with?('OTHER_LDFLAGS = ') }.split(' = ', 2).last.shellsplit
  # 依照已安装的 Stability 依赖链接，业务应用本身不直接引入 XCTest。
  pos = flags.each_index.find { |i| flags[i, 2] == ['-framework', 'XCTest'] }
  flags.slice!(pos, 2) if pos
  headers = File.join(pods, 'Headers/Public')
  abort('未找到真实组件') unless frameworks.any? { |f| File.file?(File.join(f, 'BRPickerViewExtra')) }
  paths = frameworks.map { |f| %Q{"#{File.dirname(f)}"} }.uniq
  [app, tests].each do |target|
    source = target == app ? "PickerHost.m" : "PickerUITests.swift"
    FileUtils.cp(File.join(__dir__, "#{source}.in"), File.join(tmp, source))
    target.add_file_references([project.main_group.new_file(source)])
    target.build_configurations.each do |configuration|
      settings = configuration.build_settings
      settings['GENERATE_INFOPLIST_FILE'] = 'YES'
      settings['PRODUCT_BUNDLE_IDENTIFIER'] = "org.jobs.extracheck.#{target.name}"
      settings['SWIFT_VERSION'] = '5.0'
      settings['TARGETED_DEVICE_FAMILY'] = '1'
      if target == app
        settings['FRAMEWORK_SEARCH_PATHS'] = ['$(inherited)'] + paths
        settings['HEADER_SEARCH_PATHS'] = ['$(inherited)', %Q{"#{headers}"}, %Q{"#{headers}/JobsGetWindow"}, %Q{"#{headers}/JobsOCProtocols"}]
        settings['CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES'] = 'YES'
        settings['OTHER_LDFLAGS'] = flags
        settings['INFOPLIST_KEY_UIApplicationSceneManifest_Generation'] = 'YES'
        settings['INFOPLIST_KEY_UILaunchScreen_Generation'] = 'YES'
      else
        settings['TEST_TARGET_NAME'] = app.name
      end
    end
  end
  project.save
  scheme = Xcodeproj::XCScheme.new
  scheme.configure_with_targets(app, tests, launch_target: true)
  scheme.save_as(project.path, app.name, true)
  project.path.to_s
end

udid = ENV.fetch('SIMULATOR_UDID')
host = File.expand_path('../../../..', __dir__)
pod_project = File.join(host, 'Pods/Pods.xcodeproj')
abort('请先在 OC byPods 基础工程准备已安装的 Pods') unless File.directory?(pod_project)
Dir.mktmpdir('picker-check-') do |tmp|
  destination = "platform=iOS Simulator,id=#{udid}"
  options = ['-configuration', 'Debug', '-destination', destination, '-jobs', '3',
             'ONLY_ACTIVE_ARCH=YES', 'OTHER_SWIFT_FLAGS=$(inherited) -j2']
  products = File.join(tmp, 'Products')
  run!('xcodebuild', '-project', pod_project, '-scheme', 'BRPickerViewExtra',
       '-derivedDataPath', File.join(tmp, 'Dependencies'),
       "BUILD_DIR=#{products}", "SYMROOT=#{products}", "OBJROOT=#{tmp}/Intermediates",
       'CODE_SIGNING_ALLOWED=NO', *options, 'build')
  project = create_project(tmp, File.join(products, 'Debug-iphonesimulator'), File.dirname(pod_project))
  run!('xcodebuild', '-project', project, '-scheme', 'PickerHost',
       '-derivedDataPath', File.join(tmp, 'Application'),
       '-parallel-testing-enabled', 'NO', *options, 'test')
end
