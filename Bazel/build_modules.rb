require_relative 'registry'
require_relative 'build_components'

output = File.expand_path(ARGV.fetch(0))
names = ARGV.fetch(1).split(',').sort
mode = ARGV.fetch(2, 'modules')
abort 'Expected modules or assemble' unless %w[modules assemble].include?(mode)
assemble = mode == 'assemble'
Dir.chdir(JobsHost::ROOT)
JobsRegistry.check_install
entries = JobsRegistry.check
abort 'Unknown component selection' if names.empty? || !(names - entries.keys).empty?
abort 'Incomplete assembly' if assemble && names != entries.keys.sort
logs = File.expand_path(ENV.fetch('JOBS_BAZEL_LOG_DIR', File.join(JobsHost::CACHE, 'logs', File.basename(output))))
FileUtils.mkdir_p([output, logs])
JobsHost.with_lock(assemble ? 'DerivedData' : JobsComponents::CACHE_DIR) do |derived|
  JobsComponents.build(names, output, derived, logs, assemble: assemble)
  JobsHost.export_app(derived, output, logs) if assemble
  File.write(File.join(output, 'modules.json'), JSON.pretty_generate(names) + "\n")
  puts "Built #{names.length} component(s). Logs: #{logs}"
end
