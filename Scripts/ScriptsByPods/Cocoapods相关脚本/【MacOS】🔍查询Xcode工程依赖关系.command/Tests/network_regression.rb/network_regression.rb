# frozen_string_literal: true

# JOBS_TERMINAL_STYLE_GUARD_V1_BEGIN
if $PROGRAM_NAME == __FILE__
  # 直接运行时由 fork 父进程保护配色；子进程继续原文件，不重放 Ruby 参数和预载模块。
  def jobs_terminal_style_bootstrap_v1
    return unless $PROGRAM_NAME == __FILE__
    plain = lambda do
      ENV.update('PLAIN_OUTPUT' => '1', 'NO_COLOR' => '1', 'FORCE_COLOR' => '0',
                 'CLICOLOR' => '0', 'ANSI_COLORS_DISABLED' => '1', 'npm_config_color' => 'false')
    end
    notify = lambda do |message|
      encoding = $stderr.external_encoding || Encoding::UTF_8
      $stderr.write((message + "\n").encode(encoding, invalid: :replace, undef: :replace))
    end
    return unless $stdin.tty? && $stdout.tty?
    return if ENV.key?('NO_COLOR') || ENV['PLAIN_OUTPUT'] == '1' ||
              ENV['IS_SOURCETREE_RUNTIME'] == '1' ||
              ENV.keys.any? { |key| key.match?(/\A(?:SOURCETREE|SOURCE_TREE)/i) }
    return if ['', 'dumb'].include?(ENV.fetch('TERM', ''))
    if File::ALT_SEPARATOR == '\\' || !Process.respond_to?(:fork) ||
       Thread.list.length > 1 || ENV['TMUX'] || ENV['STY']
      plain.call
      return
    end
    tty_name = IO.popen(['tty'], err: File::NULL, &:read).strip
    groups = IO.popen(['ps', '-o', 'pgid=', '-o', 'tpgid=', '-p', Process.pid.to_s], err: File::NULL, &:read).split
    unless tty_name.match?(%r{\A/dev/[A-Za-z0-9_./-]+\z}) && groups.length == 2 &&
           groups.all? { |group| group.match?(/\A\d+\z/) } && groups[0].to_i > 0 && groups[0] == groups[1]
      plain.call
      return
    end
    owner = ENV['JOBS_TERMINAL_STYLE_OWNER']
    if ENV['JOBS_TERMINAL_STYLE_TTY'] == tty_name && owner && owner.match?(/\A\d+\z/)
      begin
        Process.kill(0, owner.to_i)
        return
      rescue Errno::ESRCH, Errno::EPERM
      end
    end
    require 'io/console'
    require 'tmpdir'
    if Thread.list.length > 1
      plain.call
      return
    end
    tty = File.open('/dev/tty', 'r+')
    tty.binmode
    tty.sync = true
    keys = ['10', '11', '12'] + (0..15).map { |index| "4;#{index}" }
    palette = %w[000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee
                 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff]
    targets = { '10' => 'ffffff', '11' => '000000', '12' => 'ffffff' }
    palette.each_with_index { |color, index| targets["4;#{index}"] = color }
    query = lambda do |key|
      tty.write("\e]#{key};?\a")
      bytes = ''.b
      deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + 0.3
      loop do
        remaining = deadline - Process.clock_gettime(Process::CLOCK_MONOTONIC)
        return nil if remaining <= 0 || !IO.select([tty], nil, nil, remaining)
        piece = tty.read_nonblock(256, exception: false)
        next if piece == :wait_readable
        return nil unless piece && !piece.empty?
        bytes << piece
        return nil if bytes.bytesize > 256 || !bytes.start_with?("\e".b)
        break if bytes.end_with?("\a".b) || bytes.end_with?("\e\\".b)
      end
      match = bytes.match(/\A\e\]#{Regexp.escape(key)};rgb:([0-9a-fA-F]{1,4})\/([0-9a-fA-F]{1,4})\/([0-9a-fA-F]{1,4})(?:\a|\e\\)\z/n)
      return nil unless match
      components = match.captures.map { |hex| (hex.to_i(16) * 65535.0 / (16**hex.length - 1)).round }
      { raw: bytes, rgb: components }
    rescue IOError, SystemCallError
      nil
    end
    snapshot = lambda do
      values = {}
      tty.raw(min: 0, time: 0, intr: true) do
        keys.each do |key|
          value = query.call(key)
          return nil unless value
          values[key] = value
        end
      end
      values
    rescue IOError, SystemCallError, ArgumentError
      nil
    end
    original = snapshot.call
    unless original
      notify.call('终端不支持完整配色保存，或启动时收到其它输入；保留原配色并使用纯文本。')
      tty.close
      plain.call
      return
    end
    directory = Dir.mktmpdir('jobs-terminal-style-')
    recovery = File.join(directory, 'restore.sh')
    original_bytes = keys.map { |key| original.fetch(key).fetch(:raw) }.join
    recovery_source = "#!/bin/sh\n" \
      "[ -t 0 ] && [ \"$(tty)\" = '#{tty_name}' ] || { printf '请在原终端运行恢复入口。\\n' >&2; exit 1; }\n" \
      "printf '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2\n" \
      "IFS= read -r jobs_restore_choice\n[ \"$jobs_restore_choice\" = YES ] || exit 1\n" \
      "printf '%s\\033[0m' '#{original_bytes}' > /dev/tty\n"
    File.open(recovery, File::WRONLY | File::CREAT | File::EXCL, 0o600) do |file|
      file.binmode
      file.write(recovery_source.b)
    end
    notify.call("本次终端临时使用黑底白字；强退后恢复入口：sh \"#{recovery}\"")
    changed = false
    applied = nil
    # 比较仍生效的本轮颜色，只恢复未被用户另行修改的项。
    cleanup = lambda do
      current = applied && snapshot.call
      unless current
        notify.call("终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh \"#{recovery}\"")
        return false
      end
      conflicts = []
      restore_bytes = ''.b
      keys.each do |key|
        if current.fetch(key).fetch(:rgb) == applied.fetch(key).fetch(:rgb)
          restore_bytes << original.fetch(key).fetch(:raw)
        else
          conflicts << key
        end
      end
      tty.write(restore_bytes + "\e[0m".b)
      if conflicts.empty?
        File.unlink(recovery)
        Dir.rmdir(directory)
        true
      else
        notify.call("检测到运行期间的配色变更，已保留这些项：#{conflicts.join(' ')}")
        notify.call("确认要覆盖后续改色时才使用恢复入口：sh \"#{recovery}\"")
        false
      end
    rescue IOError, SystemCallError
      notify.call("终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh \"#{recovery}\"")
      false
    end
    child_pid = nil
    guardian = false
    interrupted = nil
    previous_signals = {}
    %w[INT TERM HUP].each do |name|
      previous_signals[name] = Signal.trap(name) do
        interrupted = name
        if child_pid && name != 'INT'
          begin
            Process.kill(name, child_pid)
          rescue Errno::ESRCH
          end
        end
      end
    end
    begin
      changed = true
      tty.write(targets.map { |key, color| "\e]#{key};##{color}\a" }.join + "\e[0m")
      applied = snapshot.call
      unless applied
        notify.call('无法核实本次临时配色，已停止启动业务。')
        raise SystemExit, 1
      end
      desired = targets.all? do |key, hex|
        rgb = hex.scan(/../).map { |component| component.to_i(16) * 257 }
        applied.fetch(key).fetch(:rgb).zip(rgb).all? { |actual, expected| (actual - expected).abs <= 255 }
      end
      unless desired
        notify.call('终端未接受本次配色，恢复后使用纯文本。')
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      if interrupted
        raise SystemExit, 128 + Signal.list.fetch(interrupted)
      end
      if Thread.list.length > 1
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      $stdout.flush
      $stderr.flush
      begin
        child_pid = Process.fork
      rescue NotImplementedError, SystemCallError
        restored = cleanup.call
        changed = false
        raise SystemExit, 1 unless restored
        plain.call
        return
      end
      unless child_pid
        changed = false
        ENV['JOBS_TERMINAL_STYLE_TTY'] = tty_name
        ENV['JOBS_TERMINAL_STYLE_OWNER'] = Process.ppid.to_s
        raise SystemExit, 128 + Signal.list.fetch(interrupted) if interrupted
        return
      end
      guardian = true
      result = nil
      loop do
        begin
          _, result = Process.wait2(child_pid)
          break
        rescue Interrupt, Errno::EINTR
        end
      end
      status_code = result.exitstatus || 128 + result.termsig
      %w[INT TERM HUP].each { |name| Signal.trap(name, 'IGNORE') }
      restored = cleanup.call
      changed = false
      status_code = 1 if !restored && status_code.zero?
      tty.close
      Process.exit!(status_code)
    ensure
      if changed
        %w[INT TERM HUP].each { |name| Signal.trap(name, 'IGNORE') }
        cleanup.call
      end
      previous_signals.each { |name, handler| Signal.trap(name, handler) } unless guardian
      tty.close unless tty.closed?
    end
  rescue IOError, SystemCallError, LoadError => error
    if guardian
      notify.call("终端保护监督进程异常：#{error.message}")
      Process.exit!(1)
    end
    raise SystemExit, 1 if changed
    notify.call("终端保护不可用，使用纯文本：#{error.message}")
    plain.call
  end
  jobs_terminal_style_bootstrap_v1

end
# JOBS_TERMINAL_STYLE_GUARD_V1_END

require 'minitest/autorun'
require 'tmpdir'
require 'fileutils'
require 'open3'
require 'timeout'
require 'json'

# 在禁网沙盒中通过独立进程运行真实生成器，工程、来源、符号链接和锁文件全部是临时夹具。
class JobsDependencyGraphTest < Minitest::Test
  GENERATOR = File.expand_path('../../generate_graph.rb/generate_graph.rb', __dir__)
  PROFILE = '(version 1)(allow default)(deny network*)(deny process-exec (literal "/usr/bin/curl") (literal "/usr/bin/sudo"))'
  LOCK = <<~'YAML'
    PODS:
      - A (1.0):
        - A/Core
        - B/Extra (>= 2)
      - A/Core (1.0):
        - B
      - B/Extra (2.1.0):
        - C
      - C (3.4-rc1)
    DEPENDENCIES:
      - A (from `/Users/private/Repo`)
      - A/Core
    EXTERNAL SOURCES:
      A:
        :git: https://private.example.invalid/auth-token
  YAML

  def setup
    @base = Dir.mktmpdir('jobs-offline-')
    @project = File.join(@base, '工程 (中文 空格)')
    @lock = File.join(@project, 'Podfile.lock')
    @output = File.join(@project, '.官网/Dependencies/graph.json')
    @spec = File.join(@project, 'A.podspec')
    FileUtils.mkdir_p(@project)
    File.write(File.join(@project, 'Podfile'), 'abort "不得读取 Podfile 中的代码"')
    File.write(@spec, <<~'SPEC')
      File.write(File.join(__dir__, 'executed'), '禁止执行')
      Pod::Spec.new do |s|
        s.name = 'A'
        s.ios.dependency 'B/Sub', '~> 2.0'
        s.dependency('B')
        s.dependency 'A/Sibling'
        # s.dependency 'No'
        s.summary = "s.dependency 'No'"
        s.source = { :git => 'https://private.example.invalid/auth-token' }
      end
    SPEC
    File.write(File.join(@project, 'B.podspec.json'),
               JSON.generate(name: 'B', subspecs: [{ dependencies: { 'C/Sub' => [] } }]))
    File.write(@lock, LOCK)
  end

  def teardown
    FileUtils.remove_entry(@base)
  end

  def generate(*args, success: true)
    out, error, status = Open3.capture3('/usr/bin/sandbox-exec', '-p', PROFILE, RbConfig.ruby,
                                        GENERATOR, '--root', @project, *args, chdir: @base)
    assert_equal success, status.success?, out + error
    refute_match(%r{auth-token|private\.example|/Users/private}, out + error)
    out + error
  end

  def graph
    JSON.parse(File.read(@output))
  end

  def test_podfile_success_callback_waits_for_the_final_lock
    root = File.expand_path('../../../../../..', __dir__)
    podfile = File.read(File.join(root, 'Podfile'))
    assert_match(/^post_integrate do \|installer\|.*?^  jobs_schedule_dependency_sync\nend/m, podfile)
    callback = podfile[/^def jobs_schedule_dependency_sync\n.*?^end\n/m]
    refute_nil callback
    guard = 'Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】📦Pod Install离线保护.command/jobs_pod_install_offline_guard.rb/jobs_pod_install_offline_guard.rb'
    require File.join(root, guard)
    podfile.scan(/JobsPodInstallOfflineGuard\.([a-z_]+[!?]?)/).flatten.uniq.each do |name|
      assert_respond_to JobsPodInstallOfflineGuard, name
    end
    generator = GENERATOR.delete_prefix(root + '/')
    [guard, generator].each do |relative|
      path = File.join(@project, relative)
      FileUtils.mkdir_p(File.dirname(path))
      FileUtils.cp(File.join(root, relative), path)
    end
    entry = File.join(@project, 'pod')
    File.write(entry, <<~RUBY)
      require_relative '#{guard}'
      #{callback}
      abort '安装命令识别异常' unless JobsPodInstallOfflineGuard.pod_install_command? == (ARGV.first == 'install')
      jobs_schedule_dependency_sync
      File.write(File.join(__dir__, 'Podfile.lock'), #{LOCK.inspect}) unless ENV['NO_LOCK']
      exit ENV.fetch('RESULT', '0').to_i
    RUBY
    run = lambda do |command, overrides|
      env = {
        'RESULT' => nil, 'NO_LOCK' => nil, 'JOBS_POD_INSTALL_PURE' => nil, 'JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS' => nil,
        'JOBS_POD_INSTALL_INTERACTION' => nil, 'JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY' => nil
      }.merge(overrides)
      out, error, status = Open3.capture3(env, '/usr/bin/sandbox-exec', '-p', PROFILE, RbConfig.ruby,
                                         entry, command, chdir: @base)
      assert_equal env['RESULT'].to_i, status.exitstatus, out + error
      out + error
    end
    File.unlink(@lock)
    assert_includes run.call('install', 'NO_LOCK' => '1'), '未写入'
    refute File.exist?(@output)
    %w[install update].each do |command|
      [{}, { 'JOBS_POD_INSTALL_PURE' => '1', 'JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS' => '1' }].each do |mode|
        File.write(@lock, 'missing final lock')
        assert_includes run.call(command, mode), '已更新'
        assert_equal '3.4-rc1', graph.dig('resolved', 'versions', 'C')
        File.unlink(@output)
      end
      [{ 'RESULT' => '9' }, { 'JOBS_POD_INSTALL_INTERACTION' => 'skip' },
       { 'JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY' => '1' }].each do |mode|
        run.call(command, mode)
        refute File.exist?(@output)
      end
    end
    run.call('ipc', {})
    refute File.exist?(@output)
    File.unlink(File.join(@project, generator))
    assert_includes run.call('install', {}), '生成器缺失'
    refute File.exist?(@output)
  end

  def test_offline_declarations_and_transitive_dependencies
    dir = File.join(@project, 'Vendor/Pods/Local Podspecs')
    FileUtils.mkdir_p(dir)
    File.write(File.join(dir, 'Ignored.podspec.json'), 'broken')
    generate
    refute File.exist?(File.join(@project, 'executed'))
    refute File.exist?(File.join(@project, 'PodspecDependencyReport'))
    assert_equal %w[graph.json offline.js], Dir.children(File.dirname(@output)).sort
    assert_equal "window.JobsGraph = #{File.read(@output)}", File.read(File.join(File.dirname(@output), 'offline.js'))
    refute_match(%r{auth-token|https?://|/Users/|#{Regexp.escape(@base)}}, File.read(@output))
    data = graph
    assert_equal 1, data['schemaVersion']
    assert_equal %w[A B], data['internal']
    assert_equal %w[A B C], data['nodes']
    assert_equal [%w[A B], %w[B C]], data['edges']
    assert_equal 1, data['internalEdgeCount']
    assert_equal %w[A.podspec B.podspec.json], data['specs'].map { |s| s['path'] }
    assert_equal 0, data['fallback']
    assert_equal 0, data['cycles']
    assert_equal %w[A], data['resolved']['direct']
    assert_equal data['edges'], data['resolved']['edges']
    assert_equal data['nodes'], data['resolved']['nodes']
    assert_equal({ 'A' => '1.0', 'B' => '2.1.0', 'C' => '3.4-rc1' }, data['resolved']['versions'])
  end

  def test_idempotent_publication_and_lock_refresh
    generate('--check', success: false)
    refute File.exist?(File.join(@project, '.官网'))
    generate
    File.utime(100, 100, @output)
    original = File.stat(@output)
    generate
    generate('--check')
    assert_equal original.ino, File.stat(@output).ino
    assert_equal 100, File.mtime(@output).to_i
    File.write(@lock, LOCK.sub('3.4-rc1', '3.4.0'))
    generate('--check', success: false)
    assert_equal '3.4-rc1', graph.dig('resolved', 'versions', 'C')
    generate
    refute_equal original.ino, File.stat(@output).ino
    assert_equal '3.4.0', graph.dig('resolved', 'versions', 'C')
    File.unlink(@lock)
    assert_includes generate, '未找到 Podfile.lock'
    assert_equal '3.4.0', graph.dig('resolved', 'versions', 'C')
    cache = File.join(File.dirname(@output), 'offline.js')
    File.unlink(cache)
    generate('--check')
    refute File.exist?(cache)
    generate
    assert_equal "window.JobsGraph = #{File.read(@output)}", File.read(cache)
    File.write(@spec, "s.name = 'Other'")
    generate('--check', success: false)
    generate(success: false)
    assert_equal %w[A B], graph['internal']
  end

  def test_corrupt_lock_does_not_replace_last_valid_graph
    generate
    before = File.binread(@output)
    ['PODS: [', '', 'DEPENDENCIES: []', "PODS: {}\nDEPENDENCIES: []", LOCK.sub('A/Core (1.0)', 'A/Core (5)'),
     LOCK.sub('C (3.4-rc1)', 'D (3.4)'), LOCK.sub('C (3.4-rc1)', 'C (https://private.example/auth-token)'),
     LOCK + "PODS: []\n", LOCK + "---\n{}"].each do |text|
      File.write(@lock, text)
      generate(success: false)
      assert_equal before, File.binread(@output)
    end
  end

  def test_static_fallback_preserves_literal_edges_and_reports_cycles
    File.write(File.join(@project, 'C.podspec'), <<~'SPEC')
      Pod::Spec.new do |s|
        s.name = 'C'
        s.dependency 'A/Sub'
        s.dependency unknown_variable
      end
    SPEC
    assert_includes generate, '字面量'
    assert_equal 1, graph['fallback']
    assert_equal 'static', graph['specs'].last['parser']
    assert_equal 1, graph['cycles']
    assert_equal [%w[A B C A]], graph['cyclePaths']
  end

  def test_symlinks_never_redirect_reads_or_writes
    generate
    [File.join(File.dirname(@output), 'offline.js'), @output, File.dirname(@output), File.join(@project, '.官网'), @lock, @spec, File.join(@project, 'Podfile')].each do |path|
      original = path + '.backup'
      File.rename(path, original)
      File.symlink(original, path)
      generate(success: false)
      assert File.symlink?(path)
      File.unlink(path)
      File.rename(original, path)
    end
    File.unlink(@lock)
    File.symlink(File.join(@base, 'missing'), @lock)
    generate(success: false)
    refute_nil graph['resolved']
  end

  def test_only_edges_in_a_cycle_are_identified
    File.write(@spec, <<~'SPEC')
      s.name = 'A'
      s.dependency 'B'
      s.test_spec 'Stability' do |test|
        test.dependency 'B'
        test.dependency 'C'
      end
    SPEC
    File.write(File.join(@project, 'C.podspec'), "s.name = 'C'\ns.dependency 'A'")
    generate
    assert_equal ['C'], graph['specs'].first['testOnly']
    assert graph['notes'].any? { |text| text.include?('A → C') }
  end

  def test_duplicate_pod_names_do_not_merge_unrelated_edges

    generate
    original = File.binread(@output)
    File.write(File.join(@project, 'Backup.podspec'), "s.name = 'A'\ns.dependency 'Unexpected'")
    assert_includes generate(success: false), '同名根 Pod'
    assert_equal original, File.binread(@output)
  end

  def test_invalid_spec_and_unrelated_files
    generate
    keep = File.join(File.dirname(@output), 'README.md')
    File.write(keep, 'user')
    original = File.binread(@output)
    ['s.name =', '', "s.name = 'https://private.example/auth-token'"].each do |text|
      File.write(@spec, text)
      generate(success: false)
      assert_equal original, File.binread(@output)
    end
    assert_equal 'user', File.read(keep)
  end
end
