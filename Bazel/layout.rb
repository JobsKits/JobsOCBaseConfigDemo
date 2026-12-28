require 'yaml'

module JobsLayout
  PODS = true
  module_function

  # Declarations locate owned Pods. The lock also contains dynamic and subspec
  # dependencies that the static website scanner cannot always resolve.
  def entries
    JobsRegistry.check_install
    graph = JSON.parse(File.read('.官网/Dependencies/graph.json'))
    abort 'Unexpected Pod graph schema' unless graph.fetch('schemaVersion') == 1
    paths = Dir['JobsByPods/*@Pods/*.podspec'].reject { |path| path.start_with?('JobsByPods/ManualBy') }
    specs = graph.fetch('specs').select { |spec| paths.include?(spec.fetch('path')) }
    abort 'Refresh the dependency graph after installing Pods' unless specs.map { |s| s['path'] }.sort == paths.sort
    lock = YAML.safe_load(File.read('Podfile.lock'), permitted_classes: [Symbol])
    entries = {}
    specs.each do |spec|
      name = spec.fetch('name')
      dir = File.dirname(spec.fetch('path'))
      source = lock.fetch('EXTERNAL SOURCES').fetch(name, {})[:path]
      abort "Wrong development Pod source for #{name}: #{source}" unless
        dir == "JobsByPods/#{name}@Pods" && source && File.expand_path(source) == File.expand_path(dir)
      abort "Duplicate component #{name}" if entries.key?(name)
      entries[name] = [[dir], []]
    end
    lock.fetch('PODS').grep(Hash).each do |group|
      group.each do |label, edges|
        path = label.split(' ').first.split('/')
        name = path.first
        next unless entries.key?(name) && !path.include?('Stability')
        local = edges.map { |edge| edge.split(/[ \/]/).first }.uniq & entries.keys
        entries[name][1] |= local - [name]
      end
    end
    specs.each do |spec|
      name = spec.fetch('name')
      production = (spec.fetch('dependencies') - spec.fetch('testOnly', [])) & entries.keys
      missing = production - entries[name][1]
      abort "Lock is missing #{name} dependencies: #{missing.join(', ')}" unless missing.empty?
    end
    entries
  end
end
