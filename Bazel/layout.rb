require_relative 'main_sources'

module JobsLayout
  PODS = false
  SOURCE = /\.(?:m|mm|c|cc|cpp|swift)\z/
  TEST_SUPPORT = 'JobsOCStabilitySupport'
  GENERATOR = 'JobsAppIconRibbon'
  OCR = 'JobsRustOCR'

  module_function

  # The host compiles these groups together. No extra Pod dependencies are implied.
  def entries
    JobsMainSources.entries.transform_values { |paths| [paths, []] }
  end

  def files(paths)
    paths.flat_map do |path|
      File.directory?(path) ? Dir.glob('**/*', base: path).map { |part| File.join(path, part) } : [path]
    end.select { |file| File.file?(file) }.sort
  end

  def check_membership(objects, host_id)
    host = objects.fetch(host_id)
    members = {}
    objects.each do |id, group|
      next unless group['isa'] == 'PBXFileSystemSynchronizedRootGroup'
      path = group.fetch('path')
      next unless ['Libs', JobsHost::SCHEME].include?(path)
      # Both groups currently opt individual files into the target via exceptions.
      abort "Recheck synchronized group #{path}" if host.fetch('fileSystemSynchronizedGroups', []).include?(id)
      group.fetch('exceptions').each do |key|
        rule = objects.fetch(key)
        next unless rule.fetch('target') == host_id
        rule.fetch('membershipExceptions').each { |file| members[File.join(path, file)] = true }
      end
    end
    explicit = { OCR => 'JobsRustOCRLegacy', TEST_SUPPORT => "#{JobsHost::SCHEME}Tests" }
    owners = {}
    JobsMainSources.entries.each do |name, paths|
      files(paths).grep(SOURCE).each do |file|
        abort "Overlapping components: #{file}" if owners.key?(file)
        owners[file] = name
        next if name == GENERATOR
        if explicit.key?(name)
          target = objects.values.find { |obj| obj['isa'] == 'PBXNativeTarget' && obj['name'] == explicit[name] }
          phases = target.fetch('buildPhases').map { |id| objects.fetch(id) }
          sources = phases.find { |phase| phase['isa'] == 'PBXSourcesBuildPhase' }.fetch('files')
          next if sources.any? do |id|
            ref = objects.fetch(objects.fetch(id).fetch('fileRef'))
            [file, File.basename(file)].include?(ref['path'])
          end
        end
        abort "#{file} is not a member of #{name}'s expected Xcode target" unless members[file]
      end
    end
    puts "Checked #{owners.size} implementation files against target membership and build tools."
  end
end
