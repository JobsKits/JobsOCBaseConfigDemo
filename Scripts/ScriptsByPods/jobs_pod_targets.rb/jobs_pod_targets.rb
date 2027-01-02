# frozen_string_literal: true

require 'open3'
require 'rbconfig'
require_relative 'terminal_picker'

# 在 Podfile 的安装钩子、外援脚本和输出重定向之前确定依赖范围。
module JobsPodTargets
  module_function

  CLEAN_ENV = %w[FZF_DEFAULT_OPTS FZF_DEFAULT_OPTS_FILE FZF_DEFAULT_COMMAND].to_h { |k| [k, nil] }.freeze
  FLAGS = %w[--layout=reverse --no-sort --no-multi --no-mouse --bind=tab:down,shift-tab:up].freeze
  SCOPES = %w[all app telegram].freeze

  def targets(root)
    # 仅认同一聚合工作区的两份应用清单。测试、扩展及 Pods 自身都不单独安装。
    entries = File.join(root, '项目入口')
    %w[OC Swift].each do |language|
      workspace = File.join(entries, "Jobs#{language}WithTelegram.xcworkspace", 'contents.xcworkspacedata')
      next unless File.file?(workspace)

      app = "Jobs#{language}BaseConfigDemo"
      demo = "Telegram#{language}KitDemo"
      projects = [app, demo].map { |name| "#{name}入口/#{name}.xcodeproj" }
      refs = File.read(workspace).scan(/location\s*=\s*"group:([^"]+)"/).flatten
      raise '聚合工作区的应用入口不完整。' unless refs.sort == projects.sort

      projects.each do |project|
        path = File.join(entries, project, 'project.pbxproj')
        raise "工作区缺少实体工程 #{project}" unless File.file?(path) && File.realpath(path) == path
      end
      raise '独立 Podfile 不应指向外部目录' unless File.realpath(File.join(root, demo, 'Podfile')) == File.join(root, demo, 'Podfile')

      return [app, demo]
    end
    nil
  end

  def probe(bin, *args, input: '')
    Open3.popen2e(CLEAN_ENV, bin, *args) do |stdin, stdout, child|
      stdin.write(input)
      stdin.close
      unless child.join(5)
        Process.kill('KILL', child.pid) if child.alive?
        raise 'fzf 启动自检超时。'
      end
      [stdout.read, child.value]
    end
  end

  def checked_fzf(options)
    dirs = ENV.fetch('PATH', '').split(File::PATH_SEPARATOR) + %w[/opt/homebrew/bin /usr/local/bin]
    bin = dirs.select { |dir| dir.start_with?('/') }.uniq.map { |dir| File.join(dir, 'fzf') }
              .find { |file| File.file?(file) && File.executable?(file) }
    raise '未找到 fzf。请先用 brew install fzf 安装。' unless bin

    bin = File.realpath(bin)
    version, status = probe(bin, '--version')
    raise 'fzf 版本检查失败，请检查 brew info fzf。' unless status.success? && version.match?(/\A\d+\.\d+/)

    sample = "probe-1\nprobe-2\n"
    result, status = probe(bin, *options, '--filter=probe-2', input: sample)
    raise 'fzf 选项或输入输出链检查失败，请检查安装版本。' unless status.success? && result == "probe-2\n"

    warn "[OK] #{bin} · #{version.strip} · 菜单选项与输入输出正常"
    bin
  end

  def pick(action, app, demo)
    raise '选择依赖范围需要交互终端。' unless STDIN.tty? && ENV['TERM'] != 'dumb'

    rows = ['全部（默认）', app, demo]
    options = FLAGS + ["--prompt=pod #{action} › ", '--header=选择应用 · ↑↓ 移动 · 回车执行 · Esc / Ctrl+C 取消']
    bin = checked_fzf(options)
    File.open('/dev/tty', 'r+') do |tty|
      out, status = Open3.capture2(CLEAN_ENV, bin, *options, stdin_data: rows.join("\n") + "\n", err: tty)
      raise Interrupt if status.exitstatus == 130 || status.termsig == Signal.list['INT']
      raise '未选定有效目标，已停止。' unless status.success? && rows.include?(out.chomp)

      SCOPES.fetch(rows.index(out.chomp))
    end
  end

  def selection(action, app, demo)
    explicit = ENV['JOBS_POD_SCOPE']
    return explicit if SCOPES.include?(explicit)
    raise 'JOBS_POD_SCOPE 仅接受 all、app、telegram。' if explicit

    # 自动构建维持原宿主行为。无终端的手工更新不能隐式扩大范围。
    return 'app' if %w[1 true yes].include?(ENV['CI'].to_s.downcase) || ENV['JOBS_BAZEL_PREPARE'] == '1'
    return pick(action, app, demo) if STDIN.tty?
    return JobsPodTerminal.pick(__FILE__, action, app, demo) if JobsPodTerminal.sourcetree?
    return 'app' if action == 'install'

    raise '无交互终端。请显式指定 JOBS_POD_SCOPE 再更新。'
  end

  def stop(code, message)
    warn message
    STDERR.flush
    STDOUT.flush
    # CocoaPods 在 Podfile 求值时会把普通 SystemExit 包装成语法错误。
    Process.exit!(code)
  end

  def route!(directory)
    return unless File.basename($PROGRAM_NAME) == 'pod'

    action = ARGV.find { |arg| !arg.start_with?('-') }
    return unless %w[install update].include?(action)

    root = File.realpath(directory)
    pair = targets(root)
    return unless pair

    app, demo = pair
    scope = selection(action, app, demo)
    raise '没有有效的目标选择。' unless SCOPES.include?(scope)

    names = ARGV.drop_while { |arg| arg != action }.drop(1).reject { |arg| arg.start_with?('-') }
    if scope == 'all' && action == 'update' && (!names.empty? || ARGV.any? { |arg| arg.start_with?('--exclude-pods', '--sources') })
      raise '定向更新请选单个应用，避免向另一套 Podfile 传递错误的筛选条件。'
    end
    warn "[Pods] #{action} → #{scope == 'all' ? pair.join(' + ') : (scope == 'app' ? app : demo)}"
    return if scope == 'app'

    args = ARGV.reject { |arg| arg.start_with?('--project-directory=') }
    command = [RbConfig.ruby, File.expand_path($PROGRAM_NAME), *args]
    # 只选演示时整体替换当前命令，让原宿主的所有钩子都不执行。
    child = { chdir: File.join(root, demo) }
    exec(*command, child) if scope == 'telegram'

    ok = system(*command, child)
    stop($?.exitstatus || 1, "演示依赖失败，尚未执行 #{app}。") unless ok
    # 原命令继续处理原应用，保留基础/完整模式、报告和退出码。
  rescue Interrupt
    stop(130, '已取消，未开始后续操作。')
  rescue StandardError => e
    stop(1, "依赖范围选择失败：#{e.message}")
  end
end

if $PROGRAM_NAME == __FILE__ && ARGV[0] == '--pick'
  _, action, app, demo, output = ARGV
  value = begin
    JobsPodTargets.pick(action, app, demo)
  rescue Interrupt
    'cancel'
  rescue StandardError => e
    warn e.message
    'error'
  end
  File.open(output, File::CREAT | File::EXCL | File::WRONLY, 0o600) { |file| file.write(value) }
end
