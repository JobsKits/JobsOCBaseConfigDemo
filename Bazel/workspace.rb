# Run from the checkout. CocoaPods hooks and the Xcode workspace own integration.
require 'json'
require_relative 'host'

Dir.chdir(JobsHost::ROOT)
command = ARGV.shift
case command
when 'prepare'
  exec 'pod', 'install', *ARGV
when 'verify'
  require_relative 'verify'
when 'modules'
  labels = ARGV.empty? ? ['all_modules'] : ARGV
  abort 'Expected component names' unless labels.all? { |name| name.match?(/\A[A-Za-z0-9_.+-]+\z/) }
  exec './bazelw', 'build', *labels.map { |name| "//JobsOCModules:#{name}" }
when 'stability'
  exec 'ruby', JobsHost::STABILITY, *ARGV
when 'app', 'tests'
  exec 'xcodebuild', *ARGV unless ARGV.empty?
  require_relative 'registry'
  JobsRegistry.check_install
  JobsHost.with_lock do |derived|
    exit system(*JobsHost.arguments(derived, tests: command == 'tests'))
  end
else
  abort "Unknown command: #{command}"
end
