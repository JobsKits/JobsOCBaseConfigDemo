#!/usr/bin/ruby
# Bazel expands the relative SDK path in this launcher, next to its declared products.
require 'digest'
require 'fileutils'
require 'tmpdir'

FRAMEWORK = 'JobsOCRCore.xcframework'
RECEIPT = '.JobsOCRCore-build.sha256'

def matches_receipt?(folder, receipt)
  return false unless File.file?(File.join(folder, 'Info.plist'))
  entries = receipt.lines.map(&:chomp)
  return false unless entries.shift&.match?(/\A[0-9a-f]{64}\z/)
  actual = Dir.chdir(folder) do
    Dir.glob('**/*').select { |path| File.file?(path) }.map do |path|
      return false if File.symlink?(path)
      "#{Digest::SHA256.file(path).hexdigest}  #{FRAMEWORK}/#{path}"
    end
  end
  entries.sort == actual.sort
end

def publish(source, receipt, sdk, cache)
  output = File.join(sdk, 'Frameworks')
  names = [FRAMEWORK, RECEIPT]
  names.each do |name|
    abort "Refusing to replace symlink: #{name}" if File.symlink?(File.join(output, name))
  end
  old_receipt = File.join(output, RECEIPT)
  if File.file?(old_receipt) && File.read(old_receipt) == receipt &&
     matches_receipt?(File.join(output, FRAMEWORK), receipt)
    puts 'JobsOCRCore is already installed and verified.'
    return
  end

  Dir.mktmpdir('install-', cache) do |stage|
    candidate = File.join(stage, FRAMEWORK)
    FileUtils.cp_r(source, candidate)
    abort 'JobsOCRCore checksum mismatch' unless matches_receipt?(candidate, receipt)
    File.write(File.join(stage, RECEIPT), receipt)
    old = names.select { |name| File.exist?(File.join(output, name)) }
    backup = Dir.mktmpdir('previous-', cache) unless old.empty?
    installed = []
    begin
      old.each { |name| File.rename(File.join(output, name), File.join(backup, name)) }
      names.each do |name|
        File.rename(File.join(stage, name), File.join(output, name))
        installed << name
      end
    rescue StandardError, Interrupt
      installed.reverse_each { |name| File.rename(File.join(output, name), File.join(stage, name)) }
      old.each do |name|
        saved = File.join(backup, name)
        File.rename(saved, File.join(output, name)) if File.exist?(saved)
      end
      raise
    end
    puts "Previous SDK artifacts preserved in #{backup}" if backup
    puts "Installed and verified #{File.join(output, FRAMEWORK)}"
  end
end

abort 'install_ocr does not take arguments' unless ARGV.empty?
workspace = File.realpath(ENV.fetch('BUILD_WORKSPACE_DIRECTORY'))
sdk = File.realpath(File.join(workspace, "@SDK@"))
abort 'Invalid OCR SDK path' unless sdk.start_with?(workspace + '/') && File.file?(File.join(sdk, 'Source/JobsOCR/Cargo.lock'))
cache = File.join(sdk, '.build-rust-ocr')
[cache, File.join(sdk, 'Frameworks')].each do |path|
  abort "Refusing symlink: #{path}" if File.symlink?(path)
  FileUtils.mkdir_p(path)
end

# Share the legacy builder's installation lock and retain previous platform slices.
lock = File.join(cache, 'Build.lock')
Dir.mkdir(lock)
begin
  products = File.dirname(File.realpath(__FILE__))
  publish(File.join(products, FRAMEWORK), File.read(File.join(products, 'JobsOCRCore-build.sha256')), sdk, cache)
ensure
  Dir.rmdir(lock)
end
