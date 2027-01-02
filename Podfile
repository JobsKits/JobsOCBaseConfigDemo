# ================================== Podfile ==================================
# 直连终端共用展示逻辑，Xcode 和 Sourcetree 已有输出管道时不重复接管。
require_relative 'Scripts/ScriptsByPods/jobs_pod_targets.rb/jobs_pod_targets'
JobsPodTargets.route!(__dir__)

require_relative 'Scripts/ScriptsByPods/jobs_pod_output.rb/jobs_pod_output.rb'
JobsPodOutput.attach!

ENV['COCOAPODS_DISABLE_STATS'] = 'true'

require 'fileutils'
require 'shellwords'
require 'pathname'
require 'securerandom'
require_relative 'Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_stability_integrated.rb/jobs_stability_integrated'

jobs_pod_install_guard_path = File.join(
  __dir__,
  'Scripts/ScriptsByPods',
  'Cocoapods相关脚本',
  '【MacOS】📦Pod Install离线保护.command',
  'jobs_pod_install_offline_guard.rb', 'jobs_pod_install_offline_guard.rb'
)
require jobs_pod_install_guard_path
JobsPodInstallOfflineGuard.guard!(__dir__)

# ⚠️ 与 post_install 保持一致
platform :ios, '16.6'
# 显式指定原应用入口，避免 CocoaPods 误选同目录的 Bazel 工程。
project '项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo.xcodeproj'
workspace '项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo'

# 同步准备当前安装进程的网络链路，让选源和后续源码下载继承同一配置。
jobs_pod_network_dir = File.join(__dir__, 'Scripts/ScriptsByPods', 'Cocoapods相关脚本', '【MacOS】🌐CocoaPods网络适配.command')
jobs_pod_network_path = File.join(jobs_pod_network_dir, 'jobs_cocoapods_network.rb', 'jobs_cocoapods_network.rb')
begin
  if File.file?(jobs_pod_network_path)
    require jobs_pod_network_path
    JobsCocoaPodsNetwork.apply!(project_root: __dir__)
  else
    warn '[PodNetwork] 网络适配模块缺失，沿用当前网络；请迁移完整脚本包。'
  end
rescue LoadError, SyntaxError, StandardError => error
  warn "[PodNetwork] 网络适配不可用，沿用当前网络（#{error.class}）。"
end

# 只在真实安装入口注册已核验依赖的官方归档回退，不改变依赖声明和版本。
jobs_pod_dependency_command = File.basename($PROGRAM_NAME) == 'pod' &&
  %w[install update].include?(ARGV.find { |argument| !argument.start_with?('-') })
if jobs_pod_dependency_command
  jobs_pod_download_fallback_path = File.join(jobs_pod_network_dir, 'jobs_cocoapods_download_fallback.rb', 'jobs_cocoapods_download_fallback.rb')
  begin
    if File.file?(jobs_pod_download_fallback_path)
      require jobs_pod_download_fallback_path
      JobsCocoaPodsDownloadFallback.install!
    else
      warn '[PodNetwork] 官方源码归档回退模块缺失，继续使用 CocoaPods 原下载器。'
    end
  rescue LoadError, SyntaxError, StandardError => error
    warn "[PodNetwork] 官方源码归档回退不可用，继续原下载流程（#{error.class}）。"
  end
end

# 源选择必须同步完成，才能影响本次依赖解析。
jobs_specs_source_path = File.join(
  __dir__,
  'Scripts/ScriptsByPods',
  'Cocoapods相关脚本',
  '【MacOS】🌐CocoaPods源自动选择.command',
  'jobs_cocoapods_source.rb', 'jobs_cocoapods_source.rb'
)
begin
  if File.file?(jobs_specs_source_path)
    require jobs_specs_source_path
    JobsCocoaPodsSource.apply!(self, project_root: __dir__)
  else
    warn '[SpecsSource] 选源模块缺失，使用官方 CDN。请迁移完整脚本包。'
    source 'https://cdn.cocoapods.org/'
  end
rescue LoadError, SyntaxError, StandardError => error
  warn "[SpecsSource] 选源模块异常，使用官方 CDN：#{error.message}"
  source 'https://cdn.cocoapods.org/'
end

install! 'cocoapods',
  :deterministic_uuids => false,
  :disable_input_output_paths => true,
  :warn_for_unused_master_specs_repo => false

use_frameworks! :linkage => :static
inhibit_all_warnings!

deps_path = File.join(__dir__, 'Podfile.deps')
unless File.exist?(deps_path)
  raise "[Podfile] ❌ 找不到 #{deps_path}，请确认 Podfile.deps 存在于工程根目录"
end
instance_eval(File.read(deps_path), deps_path, 1)

# ===== ScriptsByPods: 脚本统一按 同名文件夹/同名脚本 取路径 =====
def scripts_by_pods_script_path(script_name)
  category = case script_name
             when '【MacOS】codegraph_init.command', '【MacOS】codegraph_export_md.command', '【MacOS】🧹恢复Xcode PIF构建会话.command'
               '自动化测试相关脚本'
             else
               'Cocoapods相关脚本'
             end
  File.expand_path(File.join(__dir__, 'Scripts/ScriptsByPods', category, script_name, script_name))
end

def jobs_pod_install_pure_mode?
  %w[
    JOBS_POD_INSTALL_PURE
    JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS
  ].any? do |key|
    %w[1 true yes y on].include?(ENV.fetch(key, '').to_s.strip.downcase)
  end
end

def skip_optional_podfile_enhancement(label)
  return false unless jobs_pod_install_pure_mode?

  Pod::UI.puts "[#{label}] pure mode skip optional enhancement" if defined?(Pod::UI)
  true
end

# CocoaPods 写入工作区后同步恢复 PIF 会话。
def recover_xcode_pif_after_pod_install!
  script_name = '【MacOS】🧹恢复Xcode PIF构建会话.command'
  script_path = scripts_by_pods_script_path(script_name)
  unless File.file?(script_path)
    raise Pod::Informative, "[PIF] 找不到恢复脚本：#{script_path}"
  end

  command = ['/bin/zsh', script_path, '--pod-install-hook', '--project-root', __dir__]
  return if system(*command, chdir: __dir__)

  raise Pod::Informative, "[PIF] 工程已集成，但 PIF 恢复失败，CocoaPods 尚未完成收尾。处理后请重新运行 pod install。\n" \
                          "如需单独恢复和验证 PIF，可运行：#{Shellwords.join(command)}"
end

# 统一执行 pod install 后置脚本；纯净模式和子脚本失败都不阻断安装结果。
def run_pod_install_post_scripts(pif_recovered: false)
  return if skip_optional_podfile_enhancement('PodInstallPostScripts')

  script_name = '【MacOS】📦Pod Install离线保护.command'
  script_path = scripts_by_pods_script_path(script_name)
  unless File.file?(script_path)
    Pod::UI.puts "[PodInstallPostScripts] skip, script not found: #{script_path}" if defined?(Pod::UI)
    return
  end

  arguments = [script_path, '--post-integrate', '--project-root', __dir__]
  if %w[1 true yes y on].include?(ENV.fetch('JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY', '').strip.downcase)
    arguments << '--check-only'
  end
  succeeded = system(
    {
      'JOBS_POD_INSTALL_HOOK' => '1',
      'JOBS_POD_INSTALL_INTERACTION' => JobsPodInstallOfflineGuard.interaction_mode,
      'JOBS_POD_INSTALL_PIF_RECOVERED' => pif_recovered ? '1' : nil
    },
    '/bin/zsh',
    *arguments,
    chdir: __dir__
  )
  return if succeeded

  Pod::UI.puts '[PodInstallPostScripts] ⚠️ 存在失败项；pod install 主流程已完成' if defined?(Pod::UI)
rescue => e
  Pod::UI.puts "[PodInstallPostScripts] ⚠️ 后置脚本异常，已跳过：#{e.message}" if defined?(Pod::UI)
end

def configure_podfile_text_reference(file_ref, name, path)
  file_ref.name = name
  file_ref.path = path
  file_ref.source_tree = 'SOURCE_ROOT'
  file_ref.include_in_index = '1'
  file_ref.explicit_file_type = 'text.script.ruby'
  file_ref.last_known_file_type = 'text'
  file_ref.xc_language_specification_identifier = 'xcode.lang.ruby'
  file_ref.tab_width = '2'
  file_ref.indent_width = '2'
end

# 集成完成后从磁盘重开，避免复用 CocoaPods 的顺序 UUID 分配器。
def patch_pods_project_podfile_references(installer)
  project_path = installer.pods_project.path
  project_file = File.join(project_path, 'project.pbxproj')
  backup_path = "#{project_file}.repair-backup-#{SecureRandom.hex(8)}"
  FileUtils.cp(project_file, backup_path)

  pods_project = Xcodeproj::Project.open(project_path)
  root_uuid = pods_project.root_object.uuid
  root_group = pods_project.main_group
  wanted_files = {
    'Podfile' => '../Podfile',
    'Podfile.deps' => '../Podfile.deps'
  }

  wanted_files.each_with_index do |(name, path), index|
    expected_path = File.expand_path(path, project_path.dirname)
    raise "#{name} 文件不存在" unless File.file?(expected_path)

    existing_refs = pods_project.files.select do |ref|
      ref.path == path || ref.name == name
    end
    raise "#{name} 存在重复引用" if existing_refs.length > 1

    file_ref = existing_refs.first
    if file_ref && !root_group.files.include?(file_ref)
      raise "#{name} 引用不在 Pods 根组"
    end
    file_ref ||= root_group.new_file(path)
    configure_podfile_text_reference(file_ref, name, path)
    root_group.children.delete(file_ref)
    root_group.children.insert(index, file_ref)
  end

  pods_project.save
  reopened = Xcodeproj::Project.open(project_path)
  unless reopened.root_object.isa == 'PBXProject' && reopened.root_object.uuid == root_uuid
    raise 'Pods 工程根对象核验失败'
  end

  build_phase_refs = reopened.targets.flat_map(&:build_phases).flat_map do |phase|
    phase.respond_to?(:files_references) ? phase.files_references : []
  end
  wanted_files.each_with_index do |(name, path), index|
    refs = reopened.files.select { |ref| ref.path == path || ref.name == name }
    file_ref = refs.first
    reference_valid = refs.length == 1 &&
      reopened.main_group.children[index] == file_ref &&
      file_ref.explicit_file_type == 'text.script.ruby' &&
      file_ref.real_path.to_s == File.expand_path(path, project_path.dirname) &&
      !build_phase_refs.include?(file_ref)
    raise "#{name} 展示引用核验失败" unless reference_valid
  end
rescue StandardError => error
  begin
    FileUtils.cp(backup_path, project_file) if backup_path && File.file?(backup_path)
  rescue StandardError => restore_error
    warn "[PodfileRefs] Pods 工程恢复失败：#{restore_error.message}"
  end
  warn "[PodfileRefs] Xcode 展示引用维护失败，已跳过：#{error.message}"
ensure
  FileUtils.rm_f(backup_path) if backup_path
end

def strip_ijk_media_framework_ldflags(ldflags)
  ldflags
    .gsub(/-framework\s+"IJKMediaFramework"/, '')
    .gsub(/-framework\s+IJKMediaFramework/, '')
    .gsub(/\s+/, ' ')
    .strip
end

def patch_zfplayer_ijkplayer_for_simulator
  ijk_files = [
    File.join(__dir__, 'Pods', 'ZFPlayer', 'ZFPlayer', 'Classes', 'ijkplayer', 'ZFIJKPlayerManager.h'),
    File.join(__dir__, 'Pods', 'ZFPlayer', 'ZFPlayer', 'Classes', 'ijkplayer', 'ZFIJKPlayerManager.m')
  ]

  ijk_files.each do |path|
    next unless File.exist?(path)

    text = File.read(path)
    new_text = text

    if path.end_with?('.h') && !new_text.include?('#import <TargetConditionals.h>')
      new_text = new_text.sub('#import <Foundation/Foundation.h>', "#import <Foundation/Foundation.h>\n#import <TargetConditionals.h>")
    end

    if path.end_with?('.m') && !new_text.include?('#import <TargetConditionals.h>')
      new_text = new_text.sub('#import "ZFIJKPlayerManager.h"', "#import \"ZFIJKPlayerManager.h\"\n#import <TargetConditionals.h>")
    end

    new_text = new_text.gsub(
      '#if __has_include(<IJKMediaFramework/IJKMediaFramework.h>)',
      '#if !TARGET_OS_SIMULATOR && __has_include(<IJKMediaFramework/IJKMediaFramework.h>)'
    )

    next if new_text == text

    FileUtils.chmod('u+w', path) rescue nil
    File.write(path, new_text)
  end
end

def patch_zfplayer_netinet6_private_header
  zfplayer_root = File.join(__dir__, 'Pods', 'ZFPlayer', 'ZFPlayer')
  return unless Dir.exist?(zfplayer_root)

  changed_count = 0
  Dir.glob(File.join(zfplayer_root, '**', '*.{h,m,mm,c}')).each do |path|
    next unless File.file?(path)

    text = File.read(path)
    new_text = text.gsub(/^\s*#\s*import\s+<netinet6\/in6\.h>\s*\n/, '')
    next if new_text == text

    FileUtils.chmod('u+w', path) rescue nil
    File.write(path, new_text)
    changed_count += 1
  end

  Pod::UI.puts "[ZFPlayer] removed netinet6/in6.h imports from #{changed_count} files" if defined?(Pod::UI) && changed_count.positive?
end

def patch_reactiveobjc_metamacros_header(installer)
  reactive_root = File.join(__dir__, 'Pods', 'ReactiveObjC', 'ReactiveObjC')
  reactive_extobjc_metamacros = File.join(reactive_root, 'extobjc', 'RACmetamacros.h')
  reactive_root_metamacros = File.join(reactive_root, 'RACmetamacros.h')
  return unless File.exist?(reactive_extobjc_metamacros)

  FileUtils.chmod(0644, reactive_root_metamacros) rescue nil
  FileUtils.chmod(0755, reactive_root) rescue nil
  FileUtils.cp(reactive_extobjc_metamacros, reactive_root_metamacros)
  FileUtils.chmod(0644, reactive_root_metamacros) rescue nil

  %w[
    RACTuple.h
    RACKVOChannel.h
    NSObject+RACPropertySubscribing.h
  ].each do |filename|
    path = File.join(reactive_root, filename)
    next unless File.exist?(path)

    text = File.read(path)
    new_text = text
      .gsub('#import "extobjc/RACmetamacros.h"', '#import "RACmetamacros.h"')
      .gsub('#import <ReactiveObjC/extobjc/RACmetamacros.h>', '#import <ReactiveObjC/RACmetamacros.h>')
    next if new_text == text

    FileUtils.chmod('u+w', path) rescue nil
    File.write(path, new_text)
  end

  configure_reactiveobjc_header_copy_phase(installer)

end

# CocoaPods 生成配置修正，不改写任何供应商源码。
def configure_reactiveobjc_header_copy_phase(installer)
  reactive_objc_target = installer.pods_project.targets.find { |target| target.name == 'ReactiveObjC' }
  return unless reactive_objc_target&.headers_build_phase

  # 上游将宏头保留在 extobjc，源码使用扁平名称；不依赖先前构建的头映射或供应商补丁副本。
  extobjc_headers = '"$(PODS_TARGET_SRCROOT)/ReactiveObjC/extobjc"'
  reactive_objc_target.build_configurations.each do |configuration|
    paths = Array(configuration.build_settings['HEADER_SEARCH_PATHS'])
    configuration.build_settings['HEADER_SEARCH_PATHS'] = (['$(inherited)'] + paths + [extobjc_headers]).uniq
  end

  racmetamacros_build_files = reactive_objc_target.headers_build_phase.files.select do |build_file|
    file_ref = build_file.file_ref
    file_ref && File.basename(file_ref.path.to_s) == 'RACmetamacros.h'
  end
  return unless racmetamacros_build_files.size > 1

  # 已有兼容副本只调整生成的复制阶段；内容不同则拒绝静默选择。
  source_paths = racmetamacros_build_files.map { |file| file.file_ref.real_path.to_s }
  unless source_paths.all? { |path| File.file?(path) } && source_paths.map { |path| File.binread(path) }.uniq.size == 1
    raise 'ReactiveObjC RACmetamacros.h 输出冲突且内容不同，请核对实际依赖，不能自动覆盖'
  end

  keep_build_file = racmetamacros_build_files.find do |build_file|
    build_file.file_ref&.path.to_s.include?('/extobjc/')
  end || racmetamacros_build_files.first

  racmetamacros_build_files.each do |build_file|
    next if build_file == keep_build_file

    reactive_objc_target.headers_build_phase.remove_build_file(build_file)
  end
end

def patch_cocoapods_realpath_on_error_scripts
  target_support_dir = File.join(__dir__, 'Pods', 'Target Support Files')
  return unless Dir.exist?(target_support_dir)

  Dir.glob(File.join(target_support_dir, '**', '*.sh')).each do |script_path|
    text = File.read(script_path)
    new_text = text.gsub(
      'echo "$(realpath -mq "${0}"):$1: error: Unexpected failure"',
      'echo "$(realpath -q "${0}"):$1: error: Unexpected failure"'
    )
    next if new_text == text

    FileUtils.chmod('u+w', script_path) rescue nil
    File.write(script_path, new_text)
  end
end

def patch_xcframework_shell_script_invocations(installer)
  installer.pods_project.targets.each do |target|
    target.shell_script_build_phases.each do |phase|
      next unless phase.name.to_s.include?('Copy XCFrameworks')

      script = phase.shell_script.to_s
      new_script = script.gsub(
        /"(\$\{PODS_ROOT\}\/Target Support Files\/[^"]+-xcframeworks\.sh)"/,
        '/bin/sh "\1"'
      )
      phase.shell_script = new_script if new_script != script
    end
  end
end

def jobs_config_xcconfig_path(installer)
  installer.aggregate_targets.each do |aggregate_target|
    project = aggregate_target.user_project
    project_dir = File.dirname(project.path.to_s)
    file_ref = project.files.find { |ref| File.basename(ref.path.to_s) == 'JobsConfig.xcconfig' }
    next unless file_ref

    candidate = File.expand_path(file_ref.path.to_s, project_dir)
    return candidate if File.exist?(candidate)
  end

  candidates = Dir.glob(File.join(__dir__, '*', '其他', 'JobsConfig.xcconfig')) +
    Dir.glob(File.join(__dir__, '*', 'JobsConfig.xcconfig'))
  candidates.find { |path| File.file?(path) }
end

def aggregate_target_xcconfig?(xcconfig_path, aggregate_target_names)
  basename = File.basename(xcconfig_path)
  aggregate_target_names.any? { |name| basename.start_with?("#{name}.") }
end

def include_jobs_config_xcconfig(text, xcconfig_path, jobs_config_path)
  return text unless jobs_config_path && File.exist?(jobs_config_path)

  relative_path = Pathname
    .new(jobs_config_path)
    .relative_path_from(Pathname.new(File.dirname(xcconfig_path)))
    .to_s
  include_line = "#include \"#{relative_path}\""
  lines = text.lines.reject { |line| line.strip.match?(%r{\A#include\s+"[^"]*JobsConfig\.xcconfig"\z}) }
  (lines + ["\n", include_line + "\n"]).join
end

pre_install do |installer|
  # FMDB 独立链接系统 SQLite，宿主中的 WCDB 使用随附 SQLCipher。
  installer.pod_targets.select { |target| target.root_spec.name == 'FMDB' }.each do |target|
    target.define_singleton_method(:build_type) { Pod::BuildType.dynamic_framework }
  end
end

post_install do |installer|
  installer.aggregate_targets.select { |target| target.label == 'Pods-JobsOCBaseConfigDemo' }.each do |target|
    target.xcconfigs.each do |configuration, config|
      next unless config.other_linker_flags.fetch(:libraries).delete?('sqlite3')

      config.save_as(target.xcconfig_path(configuration))
    end
  end

  ijk_framework_binary = File.join(
    __dir__,
    'Pods',
    'IJKMediaFramework',
    'IJKMediaFramework',
    'Classes',
    'IJKMediaFramework.framework',
    'IJKMediaFramework'
  )
  needs_ijk_simulator_arch_workaround = File.exist?(ijk_framework_binary)
  simulator_excluded_archs = ''
  xcconfig_excluded_archs_line = "EXCLUDED_ARCHS[sdk=iphonesimulator*] = #{simulator_excluded_archs}"
  aggregate_target_names = installer.aggregate_targets.map { |aggregate_target| aggregate_target.name.to_s }
  jobs_config_path = jobs_config_xcconfig_path(installer)

  installer.aggregate_targets.each do |agg|
    user_project = agg.user_project
    JobsStabilityIntegrated.inherit_test_search_context(user_project)
    user_project.native_targets.each do |t|
      t.build_configurations.each do |config|
        config.build_settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'NO'
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.6'
        config.build_settings.delete('EXCLUDED_ARCHS[sdk=iphonesimulator*]')
      end
    end
    user_project.save
  end

  pods_project = installer.pods_project
  pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '16.6'
      config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'] = simulator_excluded_archs
      config.build_settings['EXCLUDED_ARCHS[sdk=iphonesimulator*]'.to_s] = simulator_excluded_archs

      if %w[ZFPlayer AFNetworking].include?(target.name)
        # 两个旧实现的 IPv6 头引用依赖文本包含顺序；只调整实现编译，保留公开 modulemap。
        config.build_settings['CLANG_ENABLE_MODULES'] = 'NO'
      end

      xcconfig_path = config.base_configuration_reference&.real_path
      next unless xcconfig_path && File.exist?(xcconfig_path)

      text = File.read(xcconfig_path)
      new_text = text.gsub(/^EXCLUDED_ARCHS\[sdk=iphonesimulator\*\]\s*=.*$/, xcconfig_excluded_archs_line)
      if aggregate_target_xcconfig?(xcconfig_path, aggregate_target_names)
        new_text = include_jobs_config_xcconfig(new_text, xcconfig_path, jobs_config_path)
      end

      if needs_ijk_simulator_arch_workaround
        match = new_text.match(/^OTHER_LDFLAGS\s*=\s*(.+)$/)
        if match
          all_ldflags = match[1].strip
          simulator_ldflags = strip_ijk_media_framework_ldflags(all_ldflags)
          simulator_ldflags = '$(inherited)' if simulator_ldflags.empty?

          new_text = new_text.gsub(/^OTHER_LDFLAGS\[sdk=iphoneos\*\]\s*=.*\n?/, '')
          new_text = new_text.gsub(/^OTHER_LDFLAGS\[sdk=iphonesimulator\*\]\s*=.*\n?/, '')
          new_text = new_text.sub(
            /^OTHER_LDFLAGS\s*=.*$/,
            "OTHER_LDFLAGS = #{simulator_ldflags}\nOTHER_LDFLAGS[sdk=iphoneos*] = #{all_ldflags}\nOTHER_LDFLAGS[sdk=iphonesimulator*] = #{simulator_ldflags}"
          )
        end
      end

      File.write(xcconfig_path, new_text) if new_text != text
    end
  end

  unless ENV['JOBS_POD_INSTALL_SKIP_VENDOR_PATCHES'] == '1'
    patch_zfplayer_ijkplayer_for_simulator if needs_ijk_simulator_arch_workaround
    patch_zfplayer_netinet6_private_header
    patch_reactiveobjc_metamacros_header(installer)
  end
  configure_reactiveobjc_header_copy_phase(installer)
  patch_cocoapods_realpath_on_error_scripts
  patch_xcframework_shell_script_invocations(installer)

  pods_project.save

end

# 宿主声明由主工程负责；第三方同名裸资源复制后恢复 Jobs 自有声明。
def protect_jobs_host_privacy_manifest
  script_path = File.join(__dir__, 'Pods', 'Target Support Files', 'Pods-JobsOCBaseConfigDemo', 'Pods-JobsOCBaseConfigDemo-resources.sh')
  return unless File.file?(script_path)
  manifest_relative_path = 'JobsOCBaseConfigDemo/启动配置/PrivacyInfo.xcprivacy'
  manifest_path = File.join(__dir__, manifest_relative_path)
  raise "宿主隐私声明不存在: #{manifest_path}" unless File.file?(manifest_path)
  text = File.read(script_path).sub(/\n# JOBS_HOST_PRIVACY_BEGIN\n.*?# JOBS_HOST_PRIVACY_END\n?/m, '')
  text += <<~SCRIPT

    # JOBS_HOST_PRIVACY_BEGIN
    jobs_host_privacy_source="${PODS_ROOT}/../#{manifest_relative_path}"
    if [ ! -f "$jobs_host_privacy_source" ]; then
      echo "error: Jobs host PrivacyInfo.xcprivacy is missing: $jobs_host_privacy_source"
      exit 1
    fi
    /bin/cp -f "$jobs_host_privacy_source" "${TARGET_BUILD_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}/PrivacyInfo.xcprivacy"
    if [[ "${ACTION}" == "install" ]] && [[ "${SKIP_INSTALL}" == "NO" ]]; then
      /bin/cp -f "$jobs_host_privacy_source" "${INSTALL_DIR}/${UNLOCALIZED_RESOURCES_FOLDER_PATH}/PrivacyInfo.xcprivacy"
    fi
    # JOBS_HOST_PRIVACY_END
  SCRIPT
  File.write(script_path, text) if text != File.read(script_path)
end

# 将项目选定的 AI Skills 安装留在已完成 CocoaPods 集成的工程内。
def jobs_install_project_ai_skills
  skip_keys = %w[JOBS_SKIP_AI_SKILLS JOBS_POD_INSTALL_PURE JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS]
  return if skip_keys.any? { |key| %w[1 true yes y on].include?(ENV.fetch(key, '').strip.downcase) }

  script_path = File.join(__dir__, 'Scripts', 'ScriptsByAI.command', 'ScriptsByAI.command')
  unless File.file?(script_path)
    warn "[ScriptsByAI] 安装入口不存在：#{script_path}"
    return
  end

  unless system('/bin/zsh', script_path, '--yes', chdir: __dir__)
    warn '[ScriptsByAI] 项目 Skills 安装失败，CocoaPods 集成结果已保留。'
  end
rescue SystemCallError => error
  warn "[ScriptsByAI] 无法启动安装入口：#{error.message}"
end

# post_integrate 在锁文件落盘前执行，成功退出时再按最终版本生成官网数据。
def jobs_schedule_dependency_sync
  return unless File.basename($PROGRAM_NAME) == 'pod'
  return unless %w[install update].include?(ARGV.find { |arg| !arg.start_with?('-') })
  return unless JobsPodInstallOfflineGuard.interaction_mode == 'interactive'

  at_exit do
    failure = $!
    next unless failure.nil? || (failure.is_a?(SystemExit) && failure.success?)

    begin
      unless File.file?(File.join(__dir__, 'Podfile.lock'))
        warn '[PodGraph] 未写入 Podfile.lock，保留上次依赖数据。'
        next
      end
      # 共用当前 Ruby 进程，精简模式也不启动外部工具或网络请求。
      generator = File.join(__dir__, 'Scripts/ScriptsByPods', 'Cocoapods相关脚本',
                            '【MacOS】🔍查询Xcode工程依赖关系.command', 'generate_graph.rb', 'generate_graph.rb')
      unless File.file?(generator) && !File.symlink?(generator)
        warn '[PodGraph] 生成器缺失或不是普通文件，保留上次依赖数据。'
        next
      end
      require generator
      unless ::PodGraph.run(['--root', __dir__]).zero?
        warn '[PodGraph] 官网依赖数据未同步，请检查 Podspec 和锁文件。'
      end
    rescue LoadError, SyntaxError, StandardError => error
      warn "[PodGraph] 官网数据更新失败，保留安装结果：#{error.message}"
    end
  end
end

post_integrate do |installer|
  protect_jobs_host_privacy_manifest
  patch_pods_project_podfile_references(installer)
  recover_xcode_pif_after_pod_install! unless installer.update
  run_pod_install_post_scripts(pif_recovered: !installer.update)
  jobs_install_project_ai_skills unless installer.update
  jobs_schedule_dependency_sync
end
