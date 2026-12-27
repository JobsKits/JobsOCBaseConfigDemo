# Keep the real host's PCH, header maps and linker inputs. Export archives for
# inspection only; the app still links these objects exactly once through Xcode.
module JobsComponents
  CACHE_DIR = 'DerivedData'
  SCHEME = JobsHost::SCHEME

  module_function

  def build(names, output, derived, logs, assemble: false)
    JobsHost.build(derived, logs, test_support: assemble || names.include?(JobsLayout::TEST_SUPPORT))
    export(names, output, derived)
  end

  def target(name)
    case name
    when JobsLayout::TEST_SUPPORT then "#{SCHEME}Tests"
    when JobsLayout::OCR then 'JobsRustOCRLegacy'
    else SCHEME
    end
  end

  def linked_objects(derived, target)
    directory = File.join(derived, 'Build', 'Intermediates.noindex', "#{SCHEME}.build",
                          'Debug-iphonesimulator', "#{target}.build", 'Objects-normal', JobsHost::ARCH)
    list = File.join(directory, "#{target}.LinkFileList")
    abort "Missing linker input list: #{list}" unless File.file?(list)
    paths = File.readlines(list, chomp: true).map { |line| line.sub(/\A"(.*)"\z/, '\1') }
    paths.group_by { |path| File.basename(path, '.o').sub(/-[0-9a-f]{32}\z/, '') }
  end

  # Xcode appends a digest to same-name object files. Check the exact input,
  # including its directory, against Clang's dependencies or Swift's output map.
  def object_for(source, linked)
    candidates = linked.fetch(File.basename(source, '.*'), [])
    absolute = File.expand_path(source)
    matches = candidates.select do |object|
      next false unless File.file?(object)
      if source.end_with?('.swift')
        map = File.join(File.dirname(object), "#{SCHEME}-OutputFileMap.json")
        JSON.parse(File.read(map)).dig(absolute, 'object') == object
      else
        deps = object.sub(/\.o\z/, '.d')
        File.file?(deps) && File.foreach(deps).any? do |line|
          line.strip.delete_suffix(' \\').gsub('\\ ', ' ') == absolute
        end
      end
    end
    abort "Expected one linked object for #{source}, found #{matches.size}" unless matches.one?
    matches.first
  end

  def export(names, output, derived)
    groups = JobsMainSources.entries
    linked = {}
    names.each do |name|
      files = JobsLayout.files(groups.fetch(name))
      sources = files.grep(JobsLayout::SOURCE)
      if name == JobsLayout::GENERATOR
        abort 'Missing ribbon generator' unless sources.one? && system(
          'xcrun', '--sdk', 'macosx', 'swiftc', '-swift-version', '5', sources.first,
          '-o', File.join(output, "#{name}Generator")
        )
        next
      end
      destination = File.join(output, name)
      FileUtils.mkdir_p(destination)
      headers = files.grep(/\.h\z/)
      abort "Empty component #{name}" if sources.empty? && headers.empty?
      headers.each do |header|
        path = File.join(destination, 'Headers', header)
        FileUtils.mkdir_p(File.dirname(path))
        FileUtils.cp(header, path)
      end
      unless sources.empty?
        key = target(name)
        linked[key] ||= linked_objects(derived, key)
        objects = sources.map { |source| object_for(source, linked[key]) }
        archive = File.join(destination, "lib#{name}.a")
        abort "Archive failed for #{name}" unless system(
          'xcrun', 'libtool', '-static', '-no_warning_for_no_symbols', '-o', archive, *objects
        )
      end
      File.write(File.join(destination, 'sources.json'), JSON.pretty_generate(sources) + "\n")
    end
  end
end
