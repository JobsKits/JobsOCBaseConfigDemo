# frozen_string_literal: true

require 'io/console'

# Jobs 的 Pod 输出只在展示时加样式，日志与非交互调用保留纯文本。
module JobsPodOutput
  ANSI = /\e(?:\[[0-?]*[ -\/]*[@-~]|\][^\a\e]*(?:\a|\e\\)|[ -\/]*[0-~])/
  RESET = "\e[0m"
  CLEAR = "\r\e[2K"
  STAMP = /\A[ \t]*(?:\[\d{4}-\d\d-\d\d \d\d:\d\d:\d\d\]\s*)?/
  SKIP = /\A(?:
    \[SKIP\]|⏭|
    (?:[ℹ➤]\uFE0F?\s*)?(?:\[[^\]]+\]\s*)?(?:已(?:选择|显式)?跳过|已取消|用户选择跳过|Skip(?:ped)?[: ])|
    汇总：.*?跳过(?:=|\s+)[1-9]|
    (?:\[[^\]]+\]\s*)?(?:⚠|\[WARN\]).*?(?:已跳过|[，。； ]跳过|\bskipped\b)|
    \[[^\]]+\]\s*skip,
  )/ix
  SUCCESS = /\A(?:
    [✔✓✅]|\[OK\]|\[SUCCESS\]|Got\ dependencies!|Pod\ (?:installation|update)\ complete!|
    工作区依赖图验证通过。|\[Jobs\ Pod\ 网络\]\ 已复用|已获取跨工程\ PIF\ 恢复锁|构建服务\ PID\ \d+\ 已退出|
    (?:◇\s+)?(?:Repository\ cloned|Installation\ complete|Installed\ \d+\ skills?\b)
  )/x
  TRANSFER = /\A(?:
    Downloading\b|Fetching\b|Installing\s+\S|Cloning\ (?:into|repository)|
    Updating\ (?:local\ specs|specs?\ repo|CocoaPods)|(?:Resolving|Analyzing)\ dependencies|
    ==>\ (?:Downloading|Fetching|Cloning)\b|
    (?:[▶ℹ]\s*)?执行：(?:\S*\/)?(?:brew\ (?:install|upgrade|update)|git\ (?:clone|pull|fetch)|npm\ install|flutter\ pub\ get)\b|
    (?:[▶➤ℹ]\s*)?正在(?:从\ .*?同步|下载|拉取|克隆)|ℹ\s*模式：.*?同一探测样本：
  )/x
  FRAME = /[◒◐◓◑]\s*Cloning repository[.…]*/
  SPINNER = %w[| / - \\].freeze
  URL = %r{(?<![a-z0-9+.-])[a-z][a-z0-9+.-]*://[^[:space:]\e<>"'`，。；：！？、（）【】《》「」『』“”‘’…]+}i
  CLOSERS = { ')' => '(', ']' => '[', '}' => '{' }.freeze

  def self.color?(io)
    io.tty? && !ENV.key?('NO_COLOR') && !['', 'dumb'].include?(ENV['TERM'].to_s) &&
      ENV['PLAIN_OUTPUT'] != '1' && ENV['IS_SOURCETREE_RUNTIME'] != '1' &&
      ENV.keys.none? { |key| key.match?(/\A(?:SOURCETREE|SOURCE_TREE)/i) }
  end

  # 仅接受调用方预建的私有空文件，不创建或覆盖用户文件。
  def self.record_skip(path)
    return if path.to_s.empty?
    File.open(path, File::WRONLY | File::NONBLOCK | File::NOFOLLOW) do |file|
      stat = file.stat
      return unless stat.file? && stat.owned? && stat.size.zero? && stat.nlink == 1 && (stat.mode & 0o077).zero?
      file.puts 'skip'
    end
  rescue SystemCallError => error
    warn "[WARN] 无法记录跳过状态（#{error.class}）。"
  end

  class Display
    attr_reader :skipped

    def initialize(output, log = nil, color: JobsPodOutput.color?(output))
      @output, @log, @color = output, log, color
      @output.sync = true
      @buffer = +''.b
      @skipped = false
    end

    # 在等待输入和下载静默期也能刷新。分片的 UTF-8 与 ANSI 先短暂合并。
    def run(input)
      loop do
        timeout = @progress ? [@next_frame - monotonic, 0].max : nil
        timeout = [timeout || 0.04, 0.04].min unless @buffer.empty? || @cloning
        if IO.select([input], nil, nil, timeout)
          chunk = input.read_nonblock(16_384, exception: false)
          break if chunk.nil?
          next if chunk == :wait_readable
          @buffer << chunk
          consume_lines
        else
          flush_partial unless @cloning
        end
        # CLI 连续推送动画时也要按时刷新，不能等到管道空闲才换帧。
        draw if @progress && monotonic >= @next_frame
      end
      flush_partial
    ensure
      finish_progress
    end

    def line(raw, ending = "\n")
      plain = raw.gsub(ANSI, '')
      message = plain.sub(STAMP, '').sub(/\A│\s+/, '')
      kind = classify(message)
      @skipped = true if kind == :skip
      @log&.write(plain, ending)
      unless @color
        @output.write(plain, ending)
        return
      end
      finish_progress
      if kind == :download
        @progress = plain
        @frame = 0
        @started = monotonic
        @next_frame = @started + 0.16
        draw unless message.start_with?('Installing ', 'Analyzing dependencies')
      else
        @output.write(highlight_details(format_line(kind, raw, plain)), ending)
      end
    end

    private

    # skills CLI 的动画符号可能连续写在同一行，首次收到就开始显示。
    def consume_lines
      while (index = @buffer.index(/[\r\n]/n))
        part = @buffer.slice!(0, index + 1)
        emit(part.chop.force_encoding('UTF-8').scrub, part[-1])
      end
      if @buffer.include?('Cloning repository'.b) && !@cloning
        start_clone if @buffer.dup.force_encoding('UTF-8').scrub.gsub(ANSI, '').match?(FRAME)
      end
      flush_partial if @buffer.bytesize > 65_536
    end

    def start_clone
      line('Cloning repository...') unless @cloning
      @cloning = true
    end

    def emit(text, ending)
      if @cloning || text.include?('Cloning repository')
        clean = text.gsub(ANSI, '')
        if clean.match?(FRAME)
          start_clone
          text = clean.gsub(FRAME, '').strip
          return if text.empty?
        end
        @cloning = false
      end
      line(text, ending)
    end

    def flush_partial
      return if @buffer.empty?
      part = @buffer
      @buffer = +''.b
      emit(part.force_encoding('UTF-8').scrub, '')
    end

    def classify(message)
      return :prompt if message.start_with?('👉', '➤ 按 [Enter]', '➤ 是否进行环境自检')
      return :error if message.match?(/\A(?:\[ERROR\]|✖|❌|\[!\] Error)/)
      return :skip if message.match?(SKIP)
      return :warning if message.match?(/\A(?:⚠|\[WARN\]|Warning:|\[!\])/)
      return :success if message.match?(SUCCESS)
      return :download if message.match?(TRANSFER)
    end

    def format_line(kind, raw, plain)
      code = { success: 32, skip: 33, error: 31, warning: 33, prompt: 31 }[kind]
      return raw if !code || (kind == :warning && raw != plain)
      "\e[1;#{code}m#{plain}#{RESET}"
    end

    # 在可见字符上定位，包含普通行、已有颜色的警告以及跨 SGR 的数字。
    def highlight_details(text)
      return text unless text.match?(/:\/\/|退出码|退出状态码|exit code|命令返回/i)
      starts, ends = {}, {}
      plain = text.gsub(ANSI, '')
      urls = []
      plain.scan(URL) do |candidate|
        match = Regexp.last_match
        url = candidate.sub(/[.,;:!?]+\z/, '')
        while (opener = CLOSERS[url[-1]]) && url.count(url[-1]) > url.count(opener)
          url = url.chop.sub(/[.,;:!?]+\z/, '')
        end
        start = match.begin(0)
        starts[start] = match.pre_match.match?(/下载出口\s*[^·\r\n]*·\s*\z/) ? "\e[34;4m" : "\e[32;4m"
        urls << (start...(start + url.length))
        ends[start + url.length] = true
      end
      plain.scan(/(?:退出码|退出状态码|exit code|命令返回)[[:space:]：:=为]*(-?\d+)/i) do
        match = Regexp.last_match
        start = match.begin(1)
        # 不拆开 URL 的下划线样式。
        next if urls.any? { |range| range.cover?(start) }
        starts[start] = match[1].to_i.zero? ? "\e[1;32m" : "\e[1;31m"
        ends[match.end(1)] = true
      end
      return text if starts.empty?

      # 保留原有 SGR，地址中途换色时重新强调，结束时还原最近一次复位后的样式。
      output, active = +'', +''
      position = 0
      highlight = nil
      text.scan(/#{ANSI}|./m) do |token|
        if token.start_with?("\e")
          output << token
          if token.match?(/\A\e\[[\d;:]*m\z/)
            if token == RESET || token == "\e[m"
              active.clear
            else
              active << token
            end
            output << highlight if highlight
          end
          next
        end
        if starts.key?(position)
          highlight = starts[position]
          output << highlight
        end
        output << token
        position += 1
        next unless ends[position]
        output << RESET << active
        highlight = nil
      end
      output
    end

    def monotonic
      Process.clock_gettime(Process::CLOCK_MONOTONIC)
    end

    def draw
      @next_frame = monotonic + 0.16
      elapsed = (monotonic - @started).to_i
      suffix = " #{elapsed}s #{SPINNER[@frame % 4]}"
      label = @progress.sub(/\.{3}\z/, '')
      dots = label == 'Cloning repository' ? '.' * (1 + (@frame / 2) % 3) : ''
      columns = begin
        @output.winsize.last.nonzero? || 80
      rescue SystemCallError
        80
      end
      # 按双列字符的上限裁切过长路径，完整原文仍在日志。
      max = [(columns - suffix.size - 5) / (label.ascii_only? ? 1 : 2), 1].max
      label = label[0, max - 1] + '…' if label.size > max
      @output.write(highlight_details("#{CLEAR}\e[1;32m#{label}#{dots}#{suffix}#{RESET}"))
      @frame += 1
    end

    def finish_progress
      return unless @progress
      # 进度表示等待，不预判下载成功。只有克隆行保留用户指定的绿色。
      if @frame.zero?
        @output.puts(highlight_details(@progress))
      else
        text = @progress.start_with?('Cloning repository') ? "\e[1;32m#{@progress}#{RESET}" : @progress
        @output.write(CLEAR, highlight_details(text), "\n")
      end
      @progress = nil
    end
  end

  # Finder 和手动 pod 直连终端。已有外层日志管道时由该入口统一展示。
  def self.attach!
    command = ARGV.find { |arg| !arg.start_with?('-') }
    return unless File.basename($PROGRAM_NAME) == 'pod' && %w[install update].include?(command)
    return unless STDIN.tty? && STDOUT.tty? && STDERR.tty? && !ARGV.include?('--silent')
    return if @attached

    out, err = STDOUT.dup, STDERR.dup
    display = Display.new(out, color: color?(out) && !ARGV.include?('--no-ansi'))
    reader, writer = IO.pipe
    STDOUT.reopen(writer)
    STDERR.reopen(writer)
    STDOUT.sync = STDERR.sync = true
    writer.close
    @attached = true
    pid = Process.pid
    previous = ENV['JOBS_XCODE_POD_PROMPT_TTY']
    ENV['JOBS_XCODE_POD_PROMPT_TTY'] = '1' if color?(out) && !ARGV.include?('--no-ansi')
    worker = Thread.new { display.run(reader) }
    at_exit do
      next unless Process.pid == pid
      result = $!
      STDOUT.reopen(out)
      STDERR.reopen(err)
      ENV['JOBS_XCODE_POD_PROMPT_TTY'] = previous
      # 某些外部工具会把写端留给后台进程，不能让它们阻塞 pod 退出。
      worker.kill.join unless worker.join(2)
      reader.close
      code = case result
             when SystemExit then result.status
             when SignalException then 128 + result.signo
             when nil then 0
             else 1
             end
      if ENV['JOBS_POD_OUTER_SUMMARY'] == '1'
        record_skip(ENV['JOBS_POD_RESULT_FILE']) if display.skipped
      else
        if code != 0
          display.line("[ERROR] pod #{command} 失败，退出码：#{code}。")
        elsif display.skipped
          display.line("[SKIP] pod #{command} 已完成，部分步骤已跳过，退出码：0。")
        else
          display.line("[OK] pod #{command} 已完成，退出码：0。")
        end
      end
    ensure
      out.close
      err.close
    end
  end

  def self.filter(args)
    options = Hash[*args]
    log = File.open(options['--log'], 'ab') if options['--log']
    log.sync = true if log
    display = Display.new(STDOUT, log)
    display.run(STDIN)
    record_skip(options['--result']) if display.skipped
  ensure
    log&.close
  end
end

JobsPodOutput.filter(ARGV) if $PROGRAM_NAME == __FILE__
