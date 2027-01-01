# frozen_string_literal: true

require 'timeout'
require 'tmpdir'

# 仅为无终端的 Sourcetree 提供选择窗口。原 pod 进程保留工作目录、环境和退出码。
module JobsPodTerminal
  module_function

  WAIT_SECONDS = 180
  OPEN_PICKER = <<~'APPLESCRIPT'
    on run argv
      set marker to item 1 of argv
      set launcher to "exec /usr/bin/ruby"
      repeat with arg in rest of argv
        set launcher to launcher & " " & quoted form of (contents of arg)
      end repeat
      tell application "Terminal"
        set pickerTab to do script launcher
        set custom title of pickerTab to marker
        set deviceName to tty of pickerTab
        activate
        return deviceName
      end tell
    end run
  APPLESCRIPT

  # Terminal 的退出偏好可能保留窗口。只处理本次创建、仍为单标签的专用窗口。
  CLOSE_PICKER = <<~'APPLESCRIPT'
    on run argv
      set marker to item 1 of argv
      if application "Terminal" is running then
        tell application "Terminal"
          repeat with candidate in windows
            try
              if (count of tabs of candidate) is 1 then
                if (custom title of tab 1 of candidate) is marker then
                  close candidate saving no
                  return
                end if
              end if
            end try
          end repeat
        end tell
      end if
    end run
  APPLESCRIPT

  def sourcetree?
    return false if ENV['JOBS_REQUIRED_TOOL_TERMINAL'] == '1'
    return true if ENV.keys.any? { |key| key.match?(/\A(?:SOURCETREE|SOURCE_TREE)/i) }

    pid = Process.ppid
    8.times do
      break if pid <= 1

      row = IO.popen(['/bin/ps', '-p', pid.to_s, '-o', 'ppid=', '-o', 'comm='], err: File::NULL, &:read)
      parent, command = row.split(' ', 2)
      break unless command
      return true if command.match?(/sourcetree/i)

      pid = parent.to_i
    end
    false
  rescue SystemCallError
    false
  end

  def pick(script, action, app, demo)
    raise '仅支持从 Sourcetree 打开选择窗口。' unless sourcetree?
    raise '不支持的 Pod 操作。' unless %w[install update].include?(action)
    raise '无法定位依赖选择脚本。' unless script.start_with?('/') && File.file?(script)

    Dir.mktmpdir('jobs-pod-picker-') do |dir|
      result = File.join(dir, 'scope')
      marker = File.basename(dir)
      begin
        device = terminal(OPEN_PICKER, marker, script, '--pick', action, app, demo, result)
        raise '未能获取选择窗口的终端。' unless device.match?(%r{\A/dev/ttys\d+\z})

        wait_for_result(result, device)
      ensure
        begin
          terminal(CLOSE_PICKER, marker)
        rescue RuntimeError => e
          warn "无法自动关闭选择窗口：#{e.message}"
        end
      end
    end
  rescue SystemCallError => e
    raise "读取依赖选择失败：#{e.message}"
  end

  def wait_for_result(path, device)
    deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + WAIT_SECONDS
    loop do
      # 先检查设备，再读结果，兼容写完即退出并自动关闭窗口的终端偏好。
      alive = File.exist?(device)
      value = read_result(path)
      case value
      when 'app', 'telegram', 'all' then return value
      when 'cancel' then raise Interrupt
      when 'error' then raise '选择窗口执行失败，请检查 fzf 和系统 Ruby。'
      when nil, '' then raise Interrupt unless alive
      else raise '选择窗口返回了无效内容。'
      end
      raise '等待依赖选择超时。' if Process.clock_gettime(Process::CLOCK_MONOTONIC) >= deadline

      sleep 0.15
    end
  end

  def read_result(path)
    File.open(path, File::RDONLY | File::NOFOLLOW | File::NONBLOCK) do |file|
      stat = file.stat
      raise '选择文件不安全。' unless stat.file? && stat.uid == Process.euid && stat.nlink == 1

      file.read(16)
    end
  rescue Errno::ENOENT
    nil
  end

  def terminal(source, *args)
    output = IO.popen(['/usr/bin/osascript', '-e', source, *args], err: [:child, :out]) do |io|
      begin
        Timeout.timeout(15) { io.read }
      rescue Timeout::Error, Interrupt
        begin
          Process.kill('KILL', io.pid)
        rescue Errno::ESRCH
          # AppleScript 已自行退出。
        end
        raise
      end
    end
    raise "请检查 Sourcetree 控制终端的自动化权限。#{output.strip}" unless $?.success?

    output.strip
  rescue Timeout::Error
    raise '终端没有及时响应。'
  rescue SystemCallError => e
    raise "无法调用终端：#{e.message}"
  end
  private_class_method :read_result, :wait_for_result, :terminal
end
