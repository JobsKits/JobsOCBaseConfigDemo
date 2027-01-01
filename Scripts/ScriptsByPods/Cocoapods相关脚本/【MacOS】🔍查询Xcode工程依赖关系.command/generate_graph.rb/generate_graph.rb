#!/usr/bin/env ruby
# frozen_string_literal: true

# 离线读取本地 Podspec 与 Podfile.lock，生成官网唯一的依赖数据。只解析输入，不执行工程代码。
require 'find'
require 'json'
require 'optparse'
require 'psych'
require 'ripper'
require 'set'
require 'tempfile'
require 'tsort'

module PodGraph
  class Invalid < StandardError; end

  OUTPUT = '.官网/Dependencies/graph.json'
  SKIP = %w[.git .codegraph .dart_tool .symlinks .build node_modules Pods build DerivedData
            __MACOSX PodspecDependencyReport].freeze

  module_function

  def root_name(value)
    # 子规格可能包含中文或表情，只将合法的根名送入公开数据。
    unless value.is_a?(String) && value.match?(%r{\A[[:alnum:]_+][[:alnum:]_+.-]*(?:/[^/:\s\\]+)*\z})
      raise Invalid, 'Pod 名称格式异常'
    end
    value.split('/').first
  end

  def read_file(path)
    raise Invalid, '输入必须是普通文件，不能是符号链接' unless File.lstat(path).file?

    content = File.open(path, File::RDONLY | File::NOFOLLOW, &:read).force_encoding('UTF-8')
    raise Invalid, '输入不是有效的 UTF-8 文本' unless content.valid_encoding?

    content.delete_prefix("\uFEFF")
  end

  def walk(node, testing = false, &visit)
    return unless node.is_a?(Array)

    if node.first == :method_add_block
      call = node[1]
      call = call[1] if call.first == :method_add_arg
      testing ||= [:call, :command_call].include?(call.first) && call.dig(3, 1) == 'test_spec'
    end
    yield node, testing
    node.each { |child| walk(child, testing, &visit) if child.is_a?(Array) }
  end

  def literal(node)
    return unless node.is_a?(Array) && node.first == :string_literal

    content = node[1]
    token = content[1]
    token[1] if content.size == 2 && token.first == :@tstring_content
  end

  # 仅接受 Ruby 字符串字面量。保留子规格、平台和测试规格的声明，不把注释和示例文本当作依赖。
  def ruby_spec(text, basename)
    tree = Ripper.sexp(text)
    raise Invalid, 'Podspec 语法错误' unless tree

    name = nil
    dependencies = []
    tests = []
    walk(tree) do |node, testing|
      section = testing ? tests : dependencies
      case node.first
      when :assign
        field = node[1]
        name ||= literal(node[2]) if field.first == :field && field[3][1] == 'name'
      when :command_call
        section << literal(node.dig(4, 1, 0)) if node[3][1] == 'dependency'
      when :method_add_arg
        call = node[1]
        next unless call.first == :call && call[3][1] == 'dependency'

        section << literal(node.dig(2, 1, 1, 0))
      end
    end
    if name.nil? && dependencies.empty? && tests.empty? && !text.match?(/Pod::Spec(?:ification)?\.new\b/)
      raise Invalid, "无法识别 #{basename} 的声明"
    end
    partial = name.nil? || dependencies.include?(nil) || tests.include?(nil)
    [name || basename, (dependencies + tests).compact, partial ? 'static' : 'ripper', tests.compact, dependencies.compact]
  end

  def json_dependencies(spec)
    raise Invalid, 'Podspec JSON 对象异常' unless spec.is_a?(Hash)

    deps = spec.fetch('dependencies', {})
    raise Invalid, 'Podspec JSON 依赖异常' unless deps.is_a?(Hash)

    children = %w[subspecs testspecs appspecs].flat_map do |key|
      list = spec.fetch(key, [])
      raise Invalid, 'Podspec JSON 子规格异常' unless list.is_a?(Array)

      list
    end
    children.concat(spec.values_at('ios', 'osx', 'tvos', 'watchos', 'visionos').compact)
    deps.keys + children.flat_map { |child| json_dependencies(child) }
  end

  def specification(path, relative)
    raise Invalid, 'Podspec 路径含不适合发布的字符' if relative.match?(/[[:cntrl:]:\\]/)

    text = read_file(path)
    if path.end_with?('.json')
      data = JSON.parse(text)
      deps = json_dependencies(data)
      name = data['name']
      parser = 'json'
    else
      name, deps, parser, tests, runtime = ruby_spec(text, File.basename(path, '.podspec'))
    end
    name = root_name(name)
    result = { name: name, path: relative, parser: parser, dependencies: (deps.map { |dep| root_name(dep) }.uniq - [name]).sort }
    if tests
      only = tests.map { |dep| root_name(dep) }.uniq - runtime.map { |dep| root_name(dep) } - [name]
      result[:testOnly] = only.sort unless only.empty?
    end
    result
  rescue JSON::ParserError
    raise Invalid, "无法解析 Podspec JSON（#{File.basename(path)}）"
  end

  def declarations(root)
    specs = []
    Find.find(root, ignore_error: false) do |path|
      next if path == root

      file = File.basename(path)
      # 只统计当前宿主。另一个工作区的子工程有自己的锁文件与依赖目录。
      Find.prune if File.dirname(path) == root && %w[TelegramOCKit TelegramOCKitDemo].include?(file)
      Find.prune if SKIP.include?(file) || file.start_with?('._')
      next unless file.end_with?('.podspec', '.podspec.json')

      specs << specification(path, path.delete_prefix(root + '/'))
    end
    raise Invalid, '未找到本地 Podspec' if specs.empty?

    specs.sort_by { |item| [item[:name], item[:path]] }
  end

  # 用 YAML 节点读取 PODS 与 DEPENDENCIES，避免反序列化来源信息和任意 Ruby 对象。
  def list(node)
    raise Invalid, 'Podfile.lock 列表异常' unless node.is_a?(Psych::Nodes::Sequence)

    node.children
  end

  def label(node)
    raise Invalid, 'Podfile.lock 条目异常' unless node.is_a?(Psych::Nodes::Scalar) && node.tag.nil?

    node.value
  end

  def reference(node)
    match = label(node).match(/\A(\S+)(?: \(.+\))?\z/)
    raise Invalid, 'Podfile.lock 依赖格式异常' unless match

    root_name(match[1])
  end

  def resolved_graph(path)
    unless File.exist?(path) || File.symlink?(path)
      warn '警告：未找到 Podfile.lock，只核对声明，已有锁定快照不会被替换。'
      return nil
    end

    docs = Psych.parse_stream(read_file(path)).children
    unless docs.size == 1 && docs.first.root.is_a?(Psych::Nodes::Mapping)
      raise Invalid, 'Podfile.lock 顶层结构异常'
    end
    sections = {}
    docs.first.root.children.each_slice(2) do |key, value|
      key = label(key)
      raise Invalid, 'Podfile.lock 存在重复分区' if sections.key?(key)

      sections[key] = value
    end

    versions = {}
    edges = Set.new
    list(sections['PODS']).each do |item|
      dependencies = []
      if item.is_a?(Psych::Nodes::Mapping)
        raise Invalid, 'Podfile.lock 条目必须对应一个具体版本' unless item.children.length == 2

        item, targets = item.children
        dependencies = list(targets)
      end
      match = label(item).match(/\A(\S+) \(([0-9][a-zA-Z0-9.+-]*)\)\z/)
      raise Invalid, 'Podfile.lock 缺少有效的 Pod 版本' unless match

      owner = root_name(match[1])
      raise Invalid, 'Podfile.lock 同一根 Pod 出现版本冲突' if versions.key?(owner) && versions[owner] != match[2]

      versions[owner] = match[2]
      dependencies.each do |target|
        dependency = reference(target)
        edges << [owner, dependency] unless owner == dependency
      end
    end
    direct = list(sections['DEPENDENCIES']).map { |item| reference(item) }.uniq.sort
    nodes = versions.keys.sort
    missing = (direct + edges.map(&:last)) - nodes
    raise Invalid, 'Podfile.lock 有未解析的依赖' unless missing.empty?

    { nodes: nodes, edges: edges.to_a.sort, versions: versions.sort.to_h, direct: direct }
  rescue Psych::SyntaxError
    raise Invalid, 'Podfile.lock 不是有效的 YAML'
  end

  # 仅在强连通分量内搜索有向环，以最小根名起步去除旋转重复。
  def cycle_paths(names, edges)
    links = names.to_h { |name| [name, []] }
    edges.each { |source, target| links.fetch(source) << target }
    paths = []
    TSort.each_strongly_connected_component(names.method(:each), ->(name, &block) { links.fetch(name).each(&block) }) do |group|
      next if group.size < 2

      component = group.to_set
      group.sort.each do |start|
        visit = lambda do |path|
          links.fetch(path.last).each do |target|
            next unless component.include?(target) && target >= start

            if target == start
              paths << path + [target]
              raise Invalid, '循环路径过多，停止生成' if paths.size > 10_000
            elsif !path.include?(target)
              visit.call(path + [target])
            end
          end
        end
        visit.call([start])
      end
    end
    paths.sort
  end

  def build(root)
    specs = declarations(root)
    internal = specs.map { |spec| spec[:name] }
    raise Invalid, '发现同名根 Pod，请排除重复的 Podspec 后重试' unless internal.uniq.length == internal.length
    edges = specs.flat_map do |spec|
      spec[:dependencies].map { |target| [spec[:name], target] }
    end.uniq.sort
    nodes = (internal + edges.map(&:last)).uniq.sort
    internal_edges = edges.select { |_, target| internal.include?(target) }
    paths = cycle_paths(internal, internal_edges)
    fallback = specs.count { |spec| spec[:parser] == 'static' }
    warn "警告：#{fallback} 个 Podspec 仅提取可识别的字面量，请核对动态依赖。" if fallback.positive?
    notes = ['声明包含本地 Podspec 的子规格与测试规格，宿主内直接编译的模块不计作独立 Pod。']
    test_edges = specs.flat_map { |spec| Array(spec[:testOnly]).map { |dep| [spec[:name], dep] } }
    paths.each do |path|
      links = path.each_cons(2).select { |edge| test_edges.include?(edge) }
      next if links.empty?
    
      notes << "#{links.map { |edge| edge.join(' → ') }.join('、')} 仅由测试规格声明，包含此边的环不代表生产代码循环。"
    end
    { schemaVersion: 1, notes: notes.uniq, nodes: nodes, internal: internal, edges: edges,
      internalEdgeCount: internal_edges.length, fallback: fallback, cycles: paths.length,
      cyclePaths: paths, specs: specs, resolved: resolved_graph(File.join(root, 'Podfile.lock')) }
  end

  # 不同版本 JSON.pretty_generate 对空数组的排版不同。按记录换行，保留一条依赖边或一份 Podspec 的完整差异。
  def render(value, indent = '')
    child = indent + '  '
    case value
    when Hash
      return '{}' if value.empty?

      rows = value.map { |key, item| "#{child}#{JSON.generate(key.to_s)}: #{render(item, child)}" }
      "{\n#{rows.join(",\n")}\n#{indent}}"
    when Array
      return '[]' if value.empty?

      rows = value.map { |item| child + JSON.generate(item) }
      "[\n#{rows.join(",\n")}\n#{indent}]"
    else
      JSON.generate(value)
    end
  end

  def publish(root, graph, check)
    content = render(graph) + "\n"
    dir = root
    File.dirname(OUTPUT).split('/').each do |name|
      dir = File.join(dir, name)
      raise Invalid, '输出目录不能是符号链接' if File.symlink?(dir)
      next if File.directory?(dir)

      raise Invalid, '官网依赖图目录不存在' if check

      Dir.mkdir(dir)
    end
    output = File.join(root, OUTPUT)
      previous = read_file(output) if File.exist?(output) || File.symlink?(output)
      # OC 工程不跟踪锁文件。新检出时只验证声明，保留上次成功安装的解析快照。
      if graph[:resolved].nil? && previous
        saved = JSON.parse(previous)
        raise Invalid, '官网依赖图结构异常' unless saved.is_a?(Hash)
        if saved['resolved']
          raise Invalid, '缺少锁文件，无法刷新已变更的声明，请先同步依赖。' unless saved.merge('resolved' => nil) == JSON.parse(content)
          content = previous
        end
      end
      if check
        raise Invalid, '官网依赖图缺失或已过期' unless previous == content
        return '内容一致'
      end

      # 双击官网时无法 fetch，缓存只用于本机。检查两个目标后才写入，始终保留 JSON 作为唯一底稿。
      cache = File.join(dir, 'offline.js')
      old_cache = read_file(cache) if File.exist?(cache) || File.symlink?(cache)
      script = "window.JobsGraph = #{content}"
      replace(output, content) unless previous == content
      replace(cache, script) unless old_cache == script
      previous == content ? '内容一致' : '已更新'
    rescue JSON::ParserError
      raise Invalid, '官网依赖图 JSON 格式异常'
    end

    def replace(output, content)
      Tempfile.create(['.graph-', '.tmp'], File.dirname(output)) do |file|
        file.binmode
        file.write(content)
        file.chmod(0o644)
        file.fsync
        file.close
        File.rename(file.path, output)
      end
  end

  def run(args)
    root = nil
    check = false
    options = OptionParser.new do |parser|
      parser.banner = '用法：ruby generate_graph.rb --root 工程根目录 [--check]'
      parser.on('--root DIR', '指定包含 Podfile 的目录') { |value| root = value }
      parser.on('--check', '只读校验，不创建或修改文件') { check = true }
      parser.on('-h', '--help', '显示用法') { puts parser; return 0 }
    end
    options.parse!(args)
    if root.to_s.empty? || !args.empty?
      warn options.banner
      return 2
    end
    root = File.expand_path(root)
    podfile = File.join(root, 'Podfile')
    if root == '/' || File.symlink?(root) || !File.file?(podfile) || File.symlink?(podfile)
      raise Invalid, '请指定直接包含普通 Podfile 的真实工程目录'
    end
    graph = build(root)
    status = publish(root, graph, check)
    installed = graph.dig(:resolved, :nodes)
    detail = installed ? "已锁定 #{installed.length} 个" : '当前未核验锁定版本'
    puts "#{OUTPUT} #{status}。本地声明 #{graph[:internal].length} 个，依赖边 #{graph[:edges].length} 条，#{detail}。"
    0
  rescue OptionParser::ParseError
    warn options.banner
    2
  rescue Invalid => e
    warn "依赖图生成失败：#{e.message}"
    1
  rescue SystemCallError, IOError, EncodingError, ArgumentError, SystemStackError => e
    warn "依赖图生成失败（#{e.class}），请检查输入文件、目录权限或数据深度。"
    1
  end
end

exit PodGraph.run(ARGV) if $PROGRAM_NAME == __FILE__
