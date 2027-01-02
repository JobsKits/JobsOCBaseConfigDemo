require 'digest'
require 'fileutils'
require 'json'

module JobsHost
  ROOT = File.realpath('..', __dir__)
  ARCH = `/usr/bin/uname -m`.strip
  SCHEME = 'JobsOCBaseConfigDemo'
  STABILITY = 'Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb'
  CACHE = File.join(Dir.home, 'Library', 'Caches', 'JobsBazel', Digest::SHA256.hexdigest(ROOT)[0, 16])

  module_function

  def with_lock(folder = 'DerivedData')
    dir = File.expand_path(ENV.fetch('JOBS_BAZEL_DERIVED_DATA', File.join(CACHE, folder)), ROOT)
    FileUtils.mkdir_p(dir)
    File.open(File.join(dir, '.jobs-bazel.lock'), 'w') do |lock|
      lock.flock(File::LOCK_EX)
      yield dir
    end
  end

  def simulator
    available = IO.popen(%w[xcrun simctl list devices available -j], &:read)
    candidates = JSON.parse(available).fetch('devices').values.flatten.select do |device|
      device['deviceTypeIdentifier'].to_s.match?(/\.(iPhone|iPad)-/)
    end
    requested = ENV['JOBS_STABILITY_SIMULATOR'].to_s
    selected = if requested.empty?
                 phones, tablets = candidates.partition { |device| device['deviceTypeIdentifier'].include?('.iPhone-') }
                 phones.find { |device| device['state'] == 'Booted' } ||
                   tablets.find { |device| device['state'] == 'Booted' } ||
                   phones.last || tablets.last
               else
                 candidates.find { |device| device['udid'] == requested }
               end
    abort 'No matching iPhone or iPad simulator. Check JOBS_STABILITY_SIMULATOR.' unless selected
    selected.fetch('udid')
  end

  def arguments(derived, tests: false)
    destination = tests ? "platform=iOS Simulator,id=#{simulator}" : 'generic/platform=iOS Simulator'
    # Simulator Keychain tests need an app identity. Ad hoc signing uses no developer certificate.
    signing = tests ? %w[CODE_SIGNING_ALLOWED=YES CODE_SIGNING_REQUIRED=YES CODE_SIGN_IDENTITY=-] : ['CODE_SIGNING_ALLOWED=NO']
    action = tests ? ["-only-testing:#{SCHEME}Tests", 'test'] : ['build']
    ['xcodebuild', '-workspace', "项目入口/#{SCHEME}入口/#{SCHEME}.xcworkspace", '-scheme', SCHEME,
     '-configuration', 'Debug', '-sdk', 'iphonesimulator', '-destination', destination,
     '-derivedDataPath', derived, '-jobs', '4', *signing, 'JOBS_SKIP_BUILD_IPA=YES',
     'ONLY_ACTIVE_ARCH=YES', "ARCHS=#{ARCH}", *action]
  end

  # One invocation also provides the objects required by the test-only support library.
  def build(derived, logs, test_support: false)
    command = arguments(derived)
    if test_support
      command.pop
      command.concat(["-only-testing:#{SCHEME}Tests", 'build-for-testing'])
    end
    log = File.join(logs, 'Host.log')
    File.open(log, 'w') do |io|
      io.puts JSON.generate(command)
      io.flush
      unless system(*command, out: io, err: [:child, :out])
        system('tail', '-n', '30', log)
        abort "Host compilation failed. See #{log}"
      end
    end
    log
  end

  # A successful process alone is insufficient when a scheme does not build its app.
  def export_app(derived, output, logs)
    app = File.join(derived, 'Build', 'Products', 'Debug-iphonesimulator', "#{SCHEME}.app")
    plist = File.join(app, 'Info.plist')
    binary = File.join(app, SCHEME)
    log = File.join(logs, 'Host.log')
    abort "Missing executable #{binary}. See #{log}" unless File.file?(binary) && File.executable?(binary)
    info = IO.popen(['plutil', '-convert', 'json', '-o', '-', plist], &:read)
    abort "Cannot read #{plist}. See #{log}" unless $?.success?
    metadata = JSON.parse(info)
    unless metadata['CFBundleExecutable'] == SCHEME && metadata['CFBundlePackageType'] == 'APPL' &&
           metadata['DTPlatformName'] == 'iphonesimulator' && system('xcrun', 'lipo', binary, '-verify_arch', ARCH)
      abort "Invalid #{ARCH} simulator app #{app}. See #{log}"
    end
    # build-for-testing and previous test runs can leave an XCTest plug-in inside the host.
    # Filter the exported copy only. Keep Xcode's original product intact for subsequent tests.
    destination = File.join(output, File.basename(app))
    FileUtils.mkdir_p(destination)
    Dir.each_child(app) do |entry|
      source = File.join(app, entry)
      if entry == 'PlugIns'
        plugins = File.join(destination, entry)
        FileUtils.mkdir_p(plugins)
        Dir.each_child(source) do |plugin|
          next if plugin.end_with?('.xctest')
          FileUtils.cp_r(File.join(source, plugin), plugins, preserve: true)
        end
      else
        FileUtils.cp_r(source, destination, preserve: true)
      end
    end
    puts "Simulator app: #{destination}"
  end
end
