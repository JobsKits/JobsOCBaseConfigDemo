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

require 'tmpdir'
require 'fileutils'
require 'json'
require 'digest'
require 'open3'

pod_root = File.expand_path('..', __dir__)
source = File.join(pod_root, 'Scripts', 'JobsAppIconRibbonGenerator.swift')
fixture_image = File.expand_path('../JobsBlock@Pods/Resource/icon.png', pod_root)

Dir.mktmpdir('jobs-ribbon-regression-') do |root|
  executable = File.join(root, 'generator')
  output, status = Open3.capture2e('swiftc', source, '-o', executable)
  abort output unless status.success?
  input = File.join(root, 'AppIcon.appiconset')
  FileUtils.mkdir_p(input)
  FileUtils.cp(fixture_image, File.join(input, 'icon.png'))
  contents = { images: [{ filename: 'icon.png', idiom: 'universal', size: '1024x1024', scale: '1x' }], info: { version: 1, author: 'Jobs' } }
  File.write(File.join(input, 'Contents.json'), JSON.generate(contents))
  config = File.join(root, 'Ribbon.conf')
  generated = File.join(root, 'JobsAppIconRibbon-Debug.appiconset')
  write_config = lambda do |source_name, prefix|
    File.write(config, "SOURCE_APPICONSET=#{source_name}\nOUTPUT_NAME_PREFIX=#{prefix}\n")
  end
  run = lambda do
    Open3.capture2e(executable, '--project-root', root, '--config', config, '--configuration', 'Debug')
  end
  write_config.call('AppIcon.appiconset', 'JobsAppIconRibbon')
  2.times do
    output, status = run.call
    abort output unless status.success?
  end
  last_good = Digest::SHA256.file(File.join(generated, 'icon.png')).hexdigest
  File.write(File.join(input, 'Contents.json'), JSON.generate(contents.merge(images: contents[:images] + [{ filename: 'missing.png' }])))
  output, status = run.call
  abort 'Missing image must fail' if status.success?
  abort 'Failed render replaced last good output' unless last_good == Digest::SHA256.file(File.join(generated, 'icon.png')).hexdigest
  File.write(File.join(input, 'Contents.json'), JSON.generate(contents.merge(images: [{ filename: '../icon.png' }])))
  _, status = run.call
  abort 'Traversal must fail' if status.success?
  write_config.call('AppIcon.appiconset', '../escape')
  _, status = run.call
  abort 'Unsafe prefix must fail' if status.success?
  write_config.call('JobsAppIconRibbon-Debug.appiconset', 'JobsAppIconRibbon')
  _, status = run.call
  abort 'Input/output alias must fail' if status.success?
  abort 'Alias deleted input' unless File.exist?(File.join(generated, 'Contents.json'))
  abort 'Staging directories leaked' unless Dir.glob(File.join(root, '.JobsAppIconRibbon-*')).empty?
  puts 'PASS: first render, atomic replacement, missing image, traversal, unsafe prefix, alias, staging cleanup'

  catalog = File.join(root, 'SourceAssets.xcassets')
  FileUtils.mkdir_p(catalog)
  File.write(File.join(input, 'Contents.json'), JSON.generate(contents))
  FileUtils.cp_r(input, File.join(catalog, 'AppIcon.appiconset'))
  File.write(File.join(catalog, 'Contents.json'), JSON.generate(info: { version: 1, author: 'Jobs' }))
  FileUtils.mkdir_p(File.join(catalog, 'Other.imageset'))
  FileUtils.cp(fixture_image, File.join(catalog, 'Other.imageset', 'image.png'))
  snapshot = lambda do |directory|
    Dir.glob(File.join(directory, '**', '*')).select { |path| File.file?(path) }.sort.to_h do |path|
      [path.delete_prefix(directory + '/'), Digest::SHA256.file(path).hexdigest]
    end
  end
  source_before = snapshot.call(catalog)
  write_config.call('SourceAssets.xcassets/AppIcon.appiconset', 'JobsAppIconRibbon')
  derived = File.join(root, 'Derived Build Output', 'Assets.xcassets')
  2.times do
    output, status = Open3.capture2e(executable, '--project-root', root, '--config', config, '--configuration', 'Debug', '--output-catalog', derived)
    abort output unless status.success?
    abort 'Build generation changed source assets' unless snapshot.call(catalog) == source_before
    abort 'Other source assets were omitted' unless File.binread(File.join(derived, 'Other.imageset', 'image.png')) == File.binread(fixture_image)
    abort 'Derived ribbon was not rendered' if Digest::SHA256.file(File.join(derived, 'JobsAppIconRibbon-Debug.appiconset', 'icon.png')).hexdigest == Digest::SHA256.file(fixture_image).hexdigest
  end
  accepted = snapshot.call(derived)
  File.write(File.join(catalog, 'AppIcon.appiconset', 'Contents.json'), JSON.generate(contents.merge(images: [{ filename: 'missing.png' }])))
  _, status = Open3.capture2e(executable, '--project-root', root, '--config', config, '--configuration', 'Debug', '--output-catalog', derived)
  abort 'Invalid build input must fail' if status.success?
  abort 'Failed catalog render replaced accepted output' unless snapshot.call(derived) == accepted
  File.write(File.join(catalog, 'AppIcon.appiconset', 'Contents.json'), JSON.generate(contents))
  _, status = Open3.capture2e(executable, '--project-root', root, '--config', config, '--configuration', 'Debug', '--output-catalog', catalog)
  abort 'Source catalog alias must fail' if status.success?
  abort 'Source catalog alias changed source' unless snapshot.call(catalog) == source_before
  link = File.join(root, 'SourceAlias.xcassets')
  File.symlink(catalog, link)
  _, status = Open3.capture2e(executable, '--project-root', root, '--config', config, '--configuration', 'Debug', '--output-catalog', link)
  abort 'Source symlink alias must fail' if status.success?
  abort 'Source symlink alias changed source' unless snapshot.call(catalog) == source_before
  script = File.join(pod_root, 'Scripts', 'JobsAppIconRibbon.sh')
  output, status = Open3.capture2e(
    { 'JOBS_APP_ICON_RIBBON_NONINTERACTIVE' => '1', 'JOBS_APP_ICON_RIBBON_PROJECT_DIR' => root,
      'JOBS_APP_ICON_RIBBON_CONFIG_PATH' => config, 'BUILD_DIR' => File.join(root, 'Products'),
      'CONFIGURATION' => 'Release', 'EFFECTIVE_PLATFORM_NAME' => '-iphonesimulator' },
    '/bin/zsh', script
  )
  abort output unless status.success?
  built = File.join(root, 'Products', 'JobsAppIconRibbonAssets', 'Release-iphonesimulator', 'Assets.xcassets')
  abort 'Build wrapper did not use derived configuration/platform assets' unless File.file?(File.join(built, 'JobsAppIconRibbon-Release.appiconset', 'icon.png'))
  abort 'Build wrapper changed source assets' unless snapshot.call(catalog) == source_before
  abort 'Catalog staging directories leaked' unless Dir.glob(File.join(root, '**', '.JobsAppIconRibbonCatalog-*')).empty?
  puts 'PASS: complete derived catalogs, source freeze, repeat build, atomic failure preservation, alias guards and actual build wrapper'

  build_environment = {
    'JOBS_APP_ICON_RIBBON_NONINTERACTIVE' => '1',
    'JOBS_APP_ICON_RIBBON_IN_PLACE' => '1',
    'JOBS_APP_ICON_RIBBON_PROJECT_DIR' => root,
    'JOBS_APP_ICON_RIBBON_CONFIG_PATH' => config,
    'BUILD_DIR' => File.join(root, 'In-Place Products'),
    'CONFIGURATION' => 'Debug'
  }
  results = %w[-iphoneos -iphonesimulator].map do |platform|
    Thread.new do
      Open3.capture2e(build_environment.merge('EFFECTIVE_PLATFORM_NAME' => platform), '/bin/zsh', script)
    end
  end
  results.each do |result|
    output, status = result.value
    abort output unless status.success?
  end
  generated_name = 'JobsAppIconRibbon-Debug.appiconset'
  after = snapshot.call(catalog)
  abort 'In-place generation changed originals' unless after.reject { |path, _| path.start_with?(generated_name + '/') } == source_before
  abort 'In-place generator did not render the ribbon' unless after[generated_name + '/icon.png'] == accepted[generated_name + '/icon.png']
  abort 'In-place generator staged a separate catalog' if File.exist?(build_environment['BUILD_DIR'])
  abort 'In-place staging directories leaked' unless Dir.glob(File.join(catalog, '.JobsAppIconRibbon-*')).empty?
  puts 'PASS: concurrent device and simulator builds share the configuration icon without changing source assets'
end
