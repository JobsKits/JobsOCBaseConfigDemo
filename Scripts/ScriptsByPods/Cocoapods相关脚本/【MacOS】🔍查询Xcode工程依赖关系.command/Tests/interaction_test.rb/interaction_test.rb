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
require 'pty'
require 'timeout'
require 'shellwords'

# 使用临时目录、伪终端与替身命令验证依赖图入口。保留相邻 PIF 脚本的隔离授权回归。
class JobsPodReportInteractionTest < Minitest::Test
  PACKAGE = File.expand_path('../..', __dir__)
  REPORT = File.join(PACKAGE, File.basename(PACKAGE))
  PIF = File.expand_path('../../../../自动化测试相关脚本/【MacOS】🧹恢复Xcode PIF构建会话.command/【MacOS】🧹恢复Xcode PIF构建会话.command', __dir__)

  def setup
    @temporary = Dir.mktmpdir('jobs-pod-report-test-')
    @project = File.join(@temporary, '工程 空格 (测试)')
    @trace = File.join(@temporary, 'trace')
    @bin = File.join(@temporary, 'bin')
    @output = File.join(@project, '.官网/Dependencies/graph.json')
    FileUtils.mkdir_p([@project, @bin])
    File.write(File.join(@project, 'Podfile'), '# fixture')
    File.write(File.join(@project, 'Fixture.podspec'), "s.name = 'Fixture'")
    @libraries = { pif: File.join(@temporary, 'pif.zsh') }
    File.write(@libraries[:pif], File.read(PIF).sub(/\nmain "\$@"\s*\z/, "\n"))
    %w[brew curl dot gem pod].each do |name|
      write_tool(name, %(print "#{name}" >> "$FIXTURE_TRACE"\nexit 94))
    end
    @environment = {
      'HOME' => @temporary, 'TMPDIR' => @temporary, 'FIXTURE_PROJECT' => @project,
      'FIXTURE_TRACE' => @trace, 'FIXTURE_BIN' => @bin, 'JOBS_PROJECT_ROOT' => @project,
      'PATH' => "#{@bin}:/usr/bin:/bin:/usr/sbin:/sbin", 'NO_COLOR' => '1',
      'JOBS_POD_INSTALL_HOOK' => '1', 'JOBS_SKIP_README' => '1',
      'JOBS_POD_INSTALL_PURE' => nil, 'JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS' => nil,
      'JOBS_POD_INSTALL_INTERACTION' => 'interactive', 'TERM' => 'xterm-256color',
      'TERM_PROGRAM' => 'Apple_Terminal'
    }
  end

  def teardown
    FileUtils.remove_entry(@temporary)
  end

  def test_no_terminal_skip_and_read_only_never_write
    rows = [{}, { 'JOBS_POD_INSTALL_INTERACTION' => 'check-only' }, { 'JOBS_POD_INSTALL_INTERACTION' => 'skip' },
            { 'JOBS_POD_INSTALL_PURE' => '1' }, { 'JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS' => '1' }]
    rows.each do |env|
      out, err, status = Open3.capture3(@environment.merge(env), '/bin/zsh', REPORT)
      assert status.success?, out + err
    end
    _, _, status = Open3.capture3(@environment, '/bin/zsh', REPORT, '--check')
    refute status.success?
    refute File.exist?(File.join(@project, '.官网'))
    assert_empty events
  end

  def test_confirmation_nonempty_then_cancel_and_no_log
    text, status = interactive(["x\n", "\u0004"])
    refute status.success?
    assert_includes text, '空回车'
    refute_includes text, "\e[1;31m"
    refute File.exist?(@output)
    assert_empty Dir.glob(File.join(@temporary, '【MacOS】*'))
  end

  def test_confirm_from_unrelated_directory_and_validate
    text, result = interactive(["\n"], env: { 'NO_COLOR' => nil })
    assert result.success?, text
    assert_includes text, "\e[1;31m按空回车继续，Ctrl+C 或 Ctrl+D 取消。\e[0m"
    assert File.file?(@output)
    assert_empty events
    out, err, status = Open3.capture3(@environment, '/bin/zsh', REPORT, '--check')
    assert status.success?, out + err
    assert_includes out, '内容一致'
  end

  def test_relocated_package_and_dragged_directory
    copied = File.join(@temporary, '移动后 目录')
    FileUtils.cp_r(PACKAGE, copied)
    other = File.join(copied, File.basename(REPORT))
    text, status = interactive(["\n", "\e[D", "\n", Shellwords.escape(@project) + "\n"],
                               script: other, env: { 'JOBS_PROJECT_ROOT' => nil })
    assert status.success?, text
    assert_equal 2, text.scan('请拖入包含 Podfile').length
    assert File.file?(@output)
    assert_empty events
  end

  def test_generator_failure_survives_log_pipeline
    write_tool('ruby', 'exit 17')
    _, status = interactive(["\n"])
    assert_equal 17, status.exitstatus
    refute File.exist?(@output)
  end

  def test_discovery_from_nested_package
    moved = File.join(@project, 'Scripts', 'ScriptsByPods', 'Cocoapods相关脚本', '替换脚本名')
    FileUtils.mkdir_p(File.dirname(moved))
    FileUtils.cp_r(PACKAGE, moved)
    text, status = interactive(["\n"], script: File.join(moved, File.basename(REPORT)), env: { 'JOBS_PROJECT_ROOT' => nil })
    assert status.success?, text
    assert File.file?(@output)
  end

  def test_pif_hook_without_terminal_never_mutates
    output, status = shell(:pif, 'main --project-root "$FIXTURE_PROJECT"')
    assert status.success?, output
    assert_includes output, '无可交互终端'
    assert_empty Dir.glob(File.join(@temporary, '*.log'))
  end

  def test_pif_nonempty_input_reprompts_and_eof_cancels
    [" \n", "YES\n", "yes\n", "x\n", ""].each do |prefix|
      input = prefix + "\u0004"
      output, status = shell(:pif, 'show_script_intro_and_wait; print -r -- CONTINUED', input: input)
      assert_equal 130, status.exitstatus, output
      assert_equal(prefix.empty? ? 1 : 2, output.scan('按回车继续，Ctrl+C 取消。').length)
      refute_includes output, 'CONTINUED'
      assert_empty Dir.glob(File.join(@temporary, '*.log'))
    end
  end

  def test_pif_install_hook_recovers_without_input_despite_optional_skip
    FileUtils.mkdir_p(File.join(@project, 'Fixture.xcworkspace'))
    fixture = pif_fixture + <<~'ZSH'
      function /bin/ps() {
        mock_pif_process_snapshot
        print -r -- "903 1 501 Fri Dec 4 00:00:00 2026 S /usr/bin/zsh"
        print -r -- "904 903 501 Fri Dec 4 00:00:00 2026 S $XCODE_APP_ROOT/Contents/SharedFrameworks/SwiftBuild.framework/PlugIns/SWBBuildService.bundle/Contents/MacOS/SWBBuildService"
      }
      run_workspace_verification() {
        print -r -- "verify:$WORKSPACE_PATH" >> "$FIXTURE_TRACE"
      }
      main --pod-install-hook --project-root "$FIXTURE_PROJECT"
    ZSH
    output, status = shell(:pif, fixture, environment: { 'JOBS_POD_INSTALL_INTERACTION' => 'skip' })
    assert status.success?, output
    assert_includes output, '正在自动解锁'
    refute_includes output, '直接回车恢复'
    refute_includes output, '输入全大写 YES'
    assert_equal ['kill:-TERM 900', "verify:#{File.join(@project, 'Fixture.xcworkspace')}"], events
  end

  def test_pif_install_hook_reports_active_build_without_signalling_services
    fixture = pif_fixture + <<~'ZSH'
      # 只推进测试子进程的时间，保留活动构建超时保护。
      function /bin/sleep() { (( SECONDS += 31 )); }
      function /bin/ps() {
        mock_pif_process_snapshot
        print -r -- "901 1 501 Fri Dec 4 00:00:00 2026 S $XCODE_APP_ROOT/Contents/Developer/usr/bin/xcodebuild"
      }
      main --pod-install-hook --project-root "$FIXTURE_PROJECT"
    ZSH
    output, status = shell(:pif, fixture)
    assert_equal 1, status.exitstatus, output
    assert_includes output, 'PIF 尚未解锁'
    assert_empty events
  end

  def test_pif_install_hook_reports_replaced_service_without_signalling_it
    fixture = pif_fixture + <<~'ZSH'
      function /bin/ps() {
        if [[ -f "$HOME/pif-snapshot-taken" ]]; then
          mock_pif_process_snapshot 00:00:02
        else
          : > "$HOME/pif-snapshot-taken"
          mock_pif_process_snapshot
        fi
      }
      main --pod-install-hook --project-root "$FIXTURE_PROJECT"
    ZSH
    output, status = shell(:pif, fixture)
    assert_equal 1, status.exitstatus, output
    assert_includes output, '身份或活动状态已变化'
    assert_empty events
  end

  def test_pif_empty_return_reaches_approved_mock_actions
    output, status = shell(:pif, pif_fixture + 'main --project-root "$FIXTURE_PROJECT" --skip-verify', input: "\n")
    assert status.success?, output
    assert_includes output, '按回车继续，Ctrl+C 取消。'
    refute_includes output, '输入全大写 YES'
    assert_includes events, 'kill:-TERM 900'
  end

  def test_pif_check_only_uses_memory_snapshot_and_never_writes
    output, status = shell(:pif, pif_fixture + 'main --project-root "$FIXTURE_PROJECT" --check-only')
    assert status.success?, output
    assert_includes output, '未创建日志、进程快照文件或恢复锁'
    assert_empty Dir.glob(File.join(@temporary, '*.log'))
    assert_empty Dir.glob(File.join(@temporary, '*.processes'))
    refute events.any? { |entry| entry.start_with?('kill:') }
  end

  def test_pif_active_build_signal_preserves_all_services
    fixture = pif_fixture + <<~'ZSH'
      function /bin/ps() {
        mock_pif_process_snapshot
        print -r -- "901 1 501 Fri Dec 4 00:00:00 2026 S $XCODE_APP_ROOT/Contents/Developer/usr/bin/xcodebuild"
      }
    ZSH
    output, status = shell(:pif, fixture + 'main --project-root "$FIXTURE_PROJECT" --skip-verify', input: "\n")
    assert status.success?, output
    assert_includes output, '跳过构建服务回收'
    refute events.any? { |entry| entry.start_with?('kill:') }
  end


  private

  def interactive(inputs, script: REPORT, env: {})
    output = +''
    child = nil
    status = nil
    Timeout.timeout(15) do
      PTY.spawn(@environment.merge(env), '/bin/zsh', '-f', script, chdir: @temporary) do |reader, writer, pid|
        child = pid
        inputs.each do |input|
          prompt = +''
          prompt << reader.readpartial(4096) until prompt.include?('取消。'.b)
          output << prompt
          writer.write(input)
        end
        begin
          loop { output << reader.readpartial(4096) }
        rescue EOFError, Errno::EIO
          # 伪终端在子进程退出后结束。
        end
        _, status = Process.wait2(pid)
        child = nil
      end
    end
    [output.force_encoding('UTF-8'), status]
  ensure
    Process.kill('TERM', child) if child
  end

  def events
    File.exist?(@trace) ? File.readlines(@trace, chomp: true) : []
  end

  def write_tool(name, body)
    path = File.join(@bin, name)
    File.write(path, "#!/bin/zsh\n" + body)
    File.chmod(0o755, path)
  end

  def pif_fixture
    <<~'ZSH'
      validate_environment() {
        CURRENT_UID=501
        if (( REQUIRED_RECOVERY == 1 )); then
          XCODE_APP_ROOT='/Applications/Xcode Test.app'
        fi
      }
      acquire_cross_project_lock() { return 0; }
      mock_pif_process_snapshot() {
        local app="${XCODE_APP_ROOT:-/Applications/Xcode.app}"
        local started="${1:-00:00:01}"
        print -r -- "899 1   501 Fri Dec 4 00:00:00 2026 S $app/Contents/MacOS/Xcode"
        print -r -- "900 899 501 Fri Dec 4 $started 2026 S $app/Contents/SharedFrameworks/SwiftBuild.framework/PlugIns/SWBBuildService.bundle/Contents/MacOS/SWBBuildService"
      }
      function /bin/ps() { mock_pif_process_snapshot; }
      process_is_alive() { return 0; }
      wait_for_process_exit() { return 0; }
      function /bin/kill() { print -r -- "kill:$*" >> "$FIXTURE_TRACE"; }
    ZSH
  end

  def shell(kind, body, input: nil, environment: {})
    setup = <<~'ZSH'
      source "$FIXTURE_LIBRARY"
      LOG_FILE="$HOME/run.log"
      VERIFY_LOG="$HOME/verify.log"
      LOCK_FILE="$HOME/pif.lock"
    ZSH
    env = @environment.merge('FIXTURE_LIBRARY' => @libraries.fetch(kind)).merge(environment)
    if input.nil?
      output, error, status = Open3.capture3(env, '/bin/zsh', '-f', '-c', setup + body)
      return [output + error, status]
    end
    output = +''
    child = nil
    status = nil
    Timeout.timeout(15) do
      PTY.spawn(env, '/bin/zsh', '-f', '-c', setup + body) do |reader, writer, pid|
        child = pid
        writer.write(input)
        begin
          output << reader.read
        rescue Errno::EIO
          # 子进程退出后伪终端以 EIO 表示结束。
        end
        _, status = Process.wait2(pid)
        child = nil
      end
    end
    [output, status]
  ensure
    Process.kill('TERM', child) if child
  end
end
