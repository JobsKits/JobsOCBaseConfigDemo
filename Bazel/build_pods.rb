# Compile the installed development targets in one Xcode dependency graph.
require 'fileutils'
require 'json'
require 'open3'
require 'tmpdir'

module JobsPodsBuild
  PROJECT = 'Pods/Pods.xcodeproj'.freeze
  RIBBON = 'JobsAppIconRibbon'.freeze
  HEADER_ONLY = %w[JobsGetWindow JobsOCProtocols].freeze

  def self.check_targets(names)
    text, status = Open3.capture2('plutil', '-convert', 'json', '-o', '-', "#{PROJECT}/project.pbxproj")
    abort 'Cannot read the installed Pods project. Run ./bazelw run //:prepare.' unless status.success?
    project = JSON.parse(text)
    objects = project.fetch('objects')
    targets = objects.fetch(project.fetch('rootObject')).fetch('targets').map { |id| objects.fetch(id) }
    installed = targets.group_by { |target| target.fetch('name') }
    abort 'Expected a non-empty set of distinct modules' if names.empty? || names.uniq != names
    names.each_with_object({}) do |name, bundles|
      matches = installed.fetch(name, [])
      abort "Expected one installed Pod target for #{name}. Run ./bazelw run //:prepare." unless matches.one?
      target = matches.first
      if name == RIBBON || HEADER_ONLY.include?(name)
        abort "Expected an aggregate target for #{name}" unless target['isa'] == 'PBXAggregateTarget'
      else
        product = objects.dig(target['productReference'], 'path')
        unless target['productType'] == 'com.apple.product-type.framework' && product == "#{name}.framework"
          abort "Unexpected Pod product for #{name}"
        end
        # Take only declared bundles, never stale resources from an earlier build.
        bundles[name] = target.fetch('dependencies').map do |id|
          dep = objects[objects.fetch(id)['target']]
          next unless dep && dep['productType'] == 'com.apple.product-type.bundle'
          file = objects.fetch(dep.fetch('productReference')).fetch('path')
          abort "Unexpected bundle for #{name}" unless file.end_with?('.bundle') && file == File.basename(file)
          file
        end.compact
      end
    end
  end

  # The installed script phase generates an icon set beside its input. Give it a private copy.
  def self.ribbon_input(folder)
    config = File.read("JobsOCModules/#{RIBBON}@Pods/#{RIBBON}.config")
    path = config[/^SOURCE_APPICONSET=(.+)$/, 1].to_s.strip
    unless path.end_with?('.appiconset') && !path.start_with?('/') && !path.split('/').include?('..') &&
           File.directory?(path) && File.realpath(path).start_with?(Dir.pwd + '/')
      abort 'Invalid ribbon SOURCE_APPICONSET'
    end
    destination = File.join(folder, path)
    FileUtils.mkdir_p(File.dirname(destination))
    FileUtils.cp_r(path, destination)
  end

  def self.build(names, output, derived, logs)
    bundles = check_targets(names)
    products = File.join(derived, 'Build', 'Products')
    log = File.join(logs, 'OwnedPodsBatch.log')
    command = ['xcodebuild', '-quiet', '-project', PROJECT, '-parallelizeTargets', '-jobs', '3']
    names.each { |name| command.concat(['-target', name]) }
    command.concat(['-configuration', 'Debug', '-sdk', 'iphonesimulator',
                    "OBJROOT=#{derived}/Build/Intermediates.noindex", "SYMROOT=#{products}",
                    "BUILD_DIR=#{products}", "MODULE_CACHE_DIR=#{derived}/ModuleCache.noindex",
                    'CODE_SIGNING_ALLOWED=NO', 'ONLY_ACTIVE_ARCH=YES', 'ARCHS=arm64'])
    Dir.mktmpdir('JobsPods-', derived) do |scratch|
      if names.include?(RIBBON)
        ribbon_input(scratch)
        command << "JOBS_APP_ICON_RIBBON_PROJECT_DIR=#{scratch}"
      end
      command << 'build'
      File.open(log, 'w') do |io|
        io.puts JSON.generate(command)
        io.flush
        unless system(*command, out: io, err: [:child, :out])
          system('tail', '-n', '30', log)
          abort "Pod build failed. See #{log}"
        end
      end
    end

    export(names, output, products, bundles, 'arm64')
  end

  def self.export(names, output, products, bundles, arch)
    names.each do |name|
      if name == RIBBON
        source = "JobsOCModules/#{name}@Pods/Scripts/#{name}Generator.swift"
        abort "Cannot build #{name}Generator" unless system('xcrun', '--sdk', 'macosx', 'swiftc',
          '-swift-version', '5', source, '-o', File.join(output, "#{name}Generator"))
      elsif HEADER_ONLY.include?(name)
        headers = Dir["Pods/Headers/Public/#{name}/**/*.h"]
        abort "Missing installed public headers for #{name}" if headers.empty?
        destination = File.join(output, name, 'Headers')
        FileUtils.mkdir_p(destination)
        FileUtils.cp(headers, destination)
      else
        directory = File.join(products, 'Debug-iphonesimulator', name)
        framework = File.join(directory, "#{name}.framework")
        binary = File.join(framework, name)
        abort "Missing #{arch} product #{binary}" unless File.file?(binary) &&
          system('xcrun', 'lipo', binary, '-verify_arch', arch)
        destination = File.join(output, name)
        FileUtils.mkdir_p(destination)
        resources = bundles.fetch(name).map { |file| File.join(directory, file) }
        resources.each do |bundle|
          abort "Missing resource bundle #{bundle}" unless File.file?(File.join(bundle, 'Info.plist'))
        end
        FileUtils.cp_r([framework] + resources, destination, preserve: true)
      end
    end
  end
end
