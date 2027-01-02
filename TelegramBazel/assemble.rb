# frozen_string_literal: true

require 'fileutils'
require 'tmpdir'

# Bazel 只传入本语言的组件和独立宿主。CocoaPods 的写入限定在临时副本。
manifest, scheme, product = ARGV
output = File.expand_path(product)
Dir.mktmpdir('TelegramKit-') do |root|
  File.foreach(manifest, chomp: true) do |source|
    dest = File.join(root, source)
    FileUtils.mkdir_p(File.dirname(dest))
    FileUtils.copy_file(source, dest, true)
  end
  Dir.chdir(File.join(root, scheme)) do
    ENV['COCOAPODS_DISABLE_STATS'] = 'true'
    abort 'Telegram Pod 安装失败' unless system('pod', 'install', '--deployment', '--no-repo-update')
    args = ['xcodebuild', '-quiet', '-workspace', "../项目入口/#{scheme}入口/#{scheme}.xcworkspace", '-scheme', scheme,
            '-configuration', 'Debug', '-destination', 'generic/platform=iOS Simulator',
            '-derivedDataPath', File.join(root, 'Build'), '-jobs', '4',
            "ARCHS=#{`uname -m`.strip}", 'ONLY_ACTIVE_ARCH=YES', 'CODE_SIGNING_ALLOWED=NO', 'build']
    abort 'Telegram 模拟器编译失败' unless system(*args)
    app = File.join(root, "Build/Build/Products/Debug-iphonesimulator/#{scheme}.app")
    abort '缺少可执行文件' unless File.executable?(File.join(app, scheme))
    FileUtils.mkdir_p(output)
    FileUtils.cp_r("#{app}/.", output)
  end
end
