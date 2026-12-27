require_relative 'build_pods'

module JobsComponents
  CACHE_DIR = 'Modules'

  def self.build(names, output, derived, logs, assemble: false)
    return JobsPodsBuild.build(names, output, derived, logs) unless assemble

    bundles = JobsPodsBuild.check_targets(names)
    log = JobsHost.build(derived, logs)
    # Reject stale products if a Pod has been removed from the host dependency graph.
    built = []
    File.foreach(log) do |line|
      match = line.match(/^\s*Target '([^']+)' in project 'Pods'/)
      built << match[1] if match
    end
    missing = names - built
    abort "Host skipped #{missing.join(', ')}. See #{log}" unless missing.empty?
    JobsPodsBuild.export(names, output, File.join(derived, 'Build', 'Products'), bundles, JobsHost::ARCH)
  end
end
