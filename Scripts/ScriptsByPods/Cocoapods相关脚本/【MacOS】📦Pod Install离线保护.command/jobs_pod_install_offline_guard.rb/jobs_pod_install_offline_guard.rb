# frozen_string_literal: true

# 保存本次安装或更新的交互策略。前置阶段不启动外部进程。
module JobsPodInstallOfflineGuard
  POST_SCRIPTS_CHECK_ONLY_ENV = 'JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY'
  TRUTHY_VALUES = %w[1 true yes y on].freeze

  module_function

  # 保留独立的安装识别，供本地 Swift Package 清单生成条件使用。
  def pod_install_command?
    File.basename($PROGRAM_NAME) == 'pod' && ARGV.find { |argument| !argument.start_with?('-') } == 'install'
  end

  def interaction_mode
    mode = ENV.fetch('JOBS_POD_INSTALL_INTERACTION', 'interactive').strip.downcase
    return mode if mode == 'skip'
    return 'check-only' if TRUTHY_VALUES.include?(ENV.fetch(POST_SCRIPTS_CHECK_ONLY_ENV, '').strip.downcase)

    mode
  end

  def guard!(_project_root)
    ENV.delete('JOBS_POD_CHECKED_BREW')
    nil
  end
end
