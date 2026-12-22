#!/usr/bin/env zsh
# shell: zsh
# 脚本自述：
# - 脚本名称：ScriptsByAI
# - 核心用途：从 JobsSkills 拉取当前工程的 Codex Skills。
# - 影响范围：当前工程的 Skills、锁文件与本次日志。
# - 运行提示：独立运行按回车确认，自动化入口传入 --yes。

typeset -r skills_source=JobsKits/JobsSkills
typeset -r script_dir="${0:A:h}"
typeset -r project_root="${script_dir:h:h}"
typeset -a skill_names=(jobs-github-actions jobs-git-repository jobs-markdown-docs jobs-macos-shell)
typeset log_file='' sync_lock_descriptor=''
typeset -i use_color=0 unattended=0

detect_display() {
  if [[ -t 1 && -n "${TERM:-}" && "$TERM" != dumb && -z "${NO_COLOR+x}" ]]; then
    use_color=1
  fi
}

jobs_intro_text() {
  if [[ -t 1 && -n "${TERM:-}" && "$TERM" != dumb && -z "${NO_COLOR+x}" &&
        "${PLAIN_OUTPUT:-0}" != 1 && "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]]; then
    printf '\033[0;32m%s\033[0m\n' "$@"
  else
    printf '%s\n' "$@"
  fi
}
show_intro() {
  jobs_intro_text 'ScriptsByAI · 安装或更新项目 Codex Skills' "工程：$project_root" "来源：https://github.com/$skills_source" '结束后显示临时日志路径。'
}

log_status() {
  local symbol="$1" color="$2" message="$3"
  if (( use_color )); then
    printf '\033[1;%sm%s %s\033[0m\n' "$color" "$symbol" "$message" >&2
  else
    printf '%s %s\n' "$symbol" "$message" >&2
  fi
  if [[ -n "$log_file" ]]; then
    printf '%s %s\n' "$symbol" "$message" >> "$log_file"
  fi
}

fail() {
  log_status '✖' 31 "$1"
  exit "${2:-1}"
}

read_options() {
  case "${1:-}" in
    -h|--help)
      printf '%s\n' '用法：ScriptsByAI [--yes]' '  --yes  供 CocoaPods 或其他自动化调用。'
      exit 0
      ;;
    --yes) unattended=1 ;;
    '') ;;
    *) fail "无法识别的参数：$1" 2 ;;
  esac
  (( $# <= 1 )) || fail '用法：ScriptsByAI [--yes]' 2
}

load_skill_profile() {
  setopt LOCAL_OPTIONS EXTENDED_GLOB
  local name
  [[ -r "$script_dir/Skills.list" ]] || fail '缺少工程 Skills.list。'
  while IFS= read -r name || [[ -n "$name" ]]; do
    [[ -z "$name" || "$name" == \#* ]] && continue
    [[ "$name" == jobs-[a-z0-9-]## ]] || fail "Skills.list 中的名称无效：$name"
    (( ${skill_names[(Ie)$name]} == 0 )) || fail "Skills.list 中的名称重复：$name"
    skill_names+=("$name")
  done < "$script_dir/Skills.list"
}

confirm_sync() {
  jobs_intro_text "本次同步：${(j:、:)skill_names}"
  (( unattended )) && return 0
  [[ -t 0 && -t 1 ]] || fail '自动化运行请显式传入 --yes。' 2
  local intro_input
  while true; do
    if [[ -t 0 && -t 2 && -n "${TERM:-}" && "$TERM" != dumb && -z "${NO_COLOR+x}" &&
          "${PLAIN_OUTPUT:-0}" != 1 && "${JOBS_PLAIN_OUTPUT:-0}" != 1 && "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]] &&
       ! /usr/bin/env | LC_ALL=C /usr/bin/grep -iE '^(SOURCETREE|SOURCE_TREE)' >/dev/null; then
      printf '\033[1;31m%s\033[0m' '按回车继续，Ctrl+C 取消。' >&2
    else
      printf '%s' '按回车继续，Ctrl+C 取消。' >&2
    fi
    IFS= read -r intro_input || exit 130
    [[ -z "$intro_input" ]] && break
  done
}

initialize_runtime() {
  local log_dir="${TMPDIR:-/tmp}"
  cd -- "$project_root" || fail '无法进入工程根目录。'
  log_file="$(umask 077; mktemp "${log_dir%/}/jobs-ai-skills.XXXXXXXX")" || fail '无法建立临时日志。'
}

# 仅解析公网出口地区，不输出或保存 IP。
jobs_download_region() {
  local trace code=0
  JOBS_ROUTE_REGION="${JOBS_DOWNLOAD_REGION:-}"
  if [ -z "$JOBS_ROUTE_REGION" ]; then
    trace="$(curl -q -fsS --proto '=https' --connect-timeout 2 --max-time 3 --max-filesize 4096 \
      https://www.cloudflare.com/cdn-cgi/trace 2>/dev/null)" || code=$?
    [ "$code" -lt 128 ] || return "$code"
    if [ "$code" -eq 0 ]; then
      JOBS_ROUTE_REGION="$(printf '%s\n' "$trace" | LC_ALL=C awk '/^loc=/{n++; if ($0 ~ /^loc=[A-Z][A-Z]$/) c=substr($0,5)} END{if (n==1) print c}')"
    fi
  fi
  case "$JOBS_ROUTE_REGION" in
    CN|cn) JOBS_ROUTE_REGION=CN ;;
    XX|T1|'') JOBS_ROUTE_REGION=unknown ;;
    [A-Z][A-Z]|overseas|OVERSEAS) JOBS_ROUTE_REGION=overseas ;;
    *) JOBS_ROUTE_REGION=unknown ;;
  esac
}
# 只查询公网出口地区。包索引做小流量传输探测，失败不重放安装命令。
jobs_package_source() {
  local official="$1" mirror="$2" probe="$3" region
  local origin rate best=0 code
  JOBS_PACKAGE_SOURCE=''
  command -v curl >/dev/null 2>&1 || return 0
  jobs_download_region || return $?
  region="$JOBS_ROUTE_REGION"
  case "$region" in CN) set -- "$mirror" "$official" ;; *) set -- "$official" ;; esac
  for origin in "$@"; do
    code=0
    rate="$( { curl -q -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 2 --max-time 4 \
      --max-filesize 1048576 --speed-limit 32768 --speed-time 3 \
      --write-out '\n%{http_code} %{size_download} %{speed_download} %{time_starttransfer}\n' \
      "$origin/$probe" 2>/dev/null || printf '\nFAILED %s\n' "$?"; } | LC_ALL=C awk '
        /"name"[[:space:]]*:/ || /<a [^>]*href=.*(whl|tar\.gz)/ || /^v[0-9]+\.[0-9]+\.[0-9]+/ {valid=1}
        END{if ($1=="FAILED") exit $2; if (valid && $1==200 && $2>0 && $3>0) print int(($2<16384 && $4<1) ? 65536 : $3)}')" || code=$?
    [ "$code" -lt 128 ] || return "$code"
    [ "$code" -eq 0 ] || continue
    case "$rate" in ''|*[!0-9]*) continue ;; esac
    if [ "$rate" -gt "$best" ]; then best="$rate"; JOBS_PACKAGE_SOURCE="$origin"; fi
    if [ "$rate" -ge 32768 ]; then break; fi
  done
  if [ -n "$JOBS_PACKAGE_SOURCE" ] && [ -t 2 ] && [ -z "${NO_COLOR+x}" ] && [ "${TERM:-dumb}" != dumb ] &&
     [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
     ! env | LC_ALL=C grep -iE '^(SOURCETREE|SOURCE_TREE)' >/dev/null; then
    printf '下载出口 %s · \033[34;4m%s\033[0m\n' "$region" "$JOBS_PACKAGE_SOURCE" >&2
  else
    printf '下载出口 %s · %s\n' "$region" "${JOBS_PACKAGE_SOURCE:-未取得有效样本，沿用原配置}" >&2
  fi
}
# 显式源、认证和离线设置留给包管理器处理。当前进程只传递已验证的公开源。
jobs_npm_source() {
  local package="$1" npm_cli="${2:-npm}" settings
  JOBS_PACKAGE_SOURCE=''
  [ -z "${npm_config_registry+x}${NPM_CONFIG_REGISTRY+x}${YARN_NPM_REGISTRY_SERVER+x}${COREPACK_NPM_REGISTRY+x}${NPM_TOKEN+x}${NODE_AUTH_TOKEN+x}" ] || return 0
  [ ! -f .yarnrc.yml ] && [ ! -f .yarnrc ] || return 0
  settings="$("$npm_cli" config list 2>/dev/null)" || return 0
  if printf '%s\n' "$settings" | LC_ALL=C grep -Ei '^[^;]*(registry|_auth|token|offline|proxy)[[:space:]]*=' >/dev/null; then return 0; fi
  jobs_package_source https://registry.npmjs.org https://registry.npmmirror.com "$package/latest"
}

check_dependencies() {
  local version result git_version
  version="$(node -p 'process.versions.node' 2>> "$log_file")" ||
    fail 'Node.js 无法运行，请安装 Node.js 22.20 或较新版本。'
  if [[ "$version" != <->.<->.<-> ]] ||
     (( ${version%%.*} < 22 )) ||
     { [[ "$version" == 22.* ]] && (( ${${version#*.}%%.*} < 20 )); }; then
    fail "Node.js $version 版本过低，当前 skills CLI 需要 22.20 或较新版本。"
  fi
  log_status '✔' 32 "Node.js $version"

  version="$(command npx --version 2>> "$log_file")"
  result=$?
  (( result == 0 )) && [[ "$version" == <->.<->.<->* ]] ||
    fail 'npx 无法执行版本检查，请修复当前 PATH 中的 npm/npx。' "$(( result ? result : 1 ))"
  log_status '✔' 32 "npx $version"

  jobs_npm_source skills npm || return $?
  [[ -z "$JOBS_PACKAGE_SOURCE" ]] || export npm_config_registry="$JOBS_PACKAGE_SOURCE/"
  version="$(command npx --yes skills@latest --version 2>> "$log_file")"
  result=$?
  if (( result != 0 )) || [[ "$version" != <->.<->.<->* ]]; then
    fail 'skills CLI 无法启动，请检查日志中的 npm 下载或运行错误。' "$(( result ? result : 1 ))"
  fi
  log_status '✔' 32 "skills CLI $version"

  git_version="$(git --version 2>> "$log_file")" || fail 'Git 无法运行，请检查 PATH。'
  log_status '✔' 32 "$git_version"
}

lock_project() {
  local name target lock_path="$project_root/.agents/.jobs-skills-sync.lock"
  for target in .agents .agents/skills skills-lock.json; do
    [[ ! -L "$target" ]] || fail "检测到符号链接，无法保证写入仅发生在项目内：$target"
  done
  for name in "${skill_names[@]}"; do
    [[ ! -L ".agents/skills/$name" ]] || fail "检测到项目 Skill 符号链接：$name"
  done
  [[ ! -L "$lock_path" ]] || fail '项目同步锁不能是符号链接。'
  mkdir -p -- .agents || fail '无法创建项目 .agents 目录。'
  zmodload zsh/system || fail '无法加载 zsh/system 项目锁。'
  (umask 077; : >> "$lock_path") || fail '无法创建项目同步锁。'
  zsystem flock -t 0 -f sync_lock_descriptor "$lock_path" ||
    fail '当前工程已有 Skills 同步任务，请等它完成后重试。'
}

# 克隆进度可能持续数分钟没有换行。实时折叠 CLI 动画，外层 Pod 终端负责最终展示。
stream_skills_output() {
  local renderer="$project_root/Scripts/ScriptsByPods/jobs_pod_output.rb/jobs_pod_output.rb"
  if [[ -f "$renderer" && -x /usr/bin/ruby ]]; then
    /usr/bin/ruby "$renderer" --log "$log_file"
  else
    setopt localoptions pipefail
    sed -E $'s/\033\\[[0-9;?]*[ -/]*[@-~]//g' | tee -a "$log_file"
  fi
}

sync_skills() {
  local -a args=(add "$skills_source" --project --agent codex --yes --no-gitignore)
  local -a stage_codes
  local name
  for name in "${skill_names[@]}"; do
    args+=(--skill "$name")
  done

  log_status "➤" 34 "正在从 GitHub 同步 ${#skill_names} 项 Skills。首次运行可能需要几分钟。"
  # 使用显式清单，首次安装与重复同步走同一个入口。
  NO_COLOR=1 TERM=dumb command npx --yes skills@latest "${args[@]}" 2>&1 |
    stream_skills_output
  stage_codes=("${pipestatus[@]}")
  (( stage_codes[1] == 0 )) || fail 'skills CLI 安装或更新失败。' "${stage_codes[1]}"
  (( stage_codes[2] == 0 )) || fail '无法完整写入同步日志。'
}

verify_install() {
  node - "$skills_source" "${skill_names[@]}" <<'NODE' >> "$log_file" 2>&1
const fs = require('node:fs');
const [source, ...names] = process.argv.slice(2);
const { skills } = JSON.parse(fs.readFileSync('skills-lock.json', 'utf8'));
const sourceCommit = skills?.[names[0]]?.commit;
for (const name of names) {
  const entry = skills?.[name];
  if (entry?.source !== source || entry.sourceType !== 'github' ||
      !/^[0-9a-f]{40}$/i.test(entry.commit ?? '') ||
      !fs.existsSync(`.agents/skills/${name}/SKILL.md`)) {
    throw new Error(`缺少 GitHub 来源、锁定提交或 SKILL.md：${name}`);
  }
  if (entry.commit !== sourceCommit) {
    throw new Error(`${name} 的提交与本批同步的其他 Skills 不一致：${entry.commit}`);
  }
  console.log(`${name} ${entry.commit}`);
}
NODE
  (( $? == 0 )) || fail '安装结果核验失败，请检查日志。'
  log_status '✔' 32 "已核对 ${#skill_names} 项项目级 Codex Skills。"
}

TRAPEXIT() {
  local result=$?
  if (( ZSH_SUBSHELL == 0 )) && [[ -n "$log_file" ]]; then
    jobs_visible_result="$result"
    if [ -t 2 ] && [ -z "${NO_COLOR+x}" ] && [ "${TERM:-dumb}" != dumb ] &&
       [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
       ! env | LC_ALL=C /usr/bin/grep -iqE '^(SOURCETREE|SOURCE_TREE)'; then
      case "$jobs_visible_result" in
        0) jobs_visible_result="$(printf '\033[1;32m0\033[0m')" ;;
        *) jobs_visible_result="$(printf '\033[1;31m%s\033[0m' "$jobs_visible_result")" ;;
      esac
    fi
    printf '退出码：%s；日志：%s\n' "${jobs_visible_result}" "$log_file" >&2
  fi
  return "$result"
}

main() {
  detect_display                  # 判断是否启用终端行样式。
  show_intro                      # 展示同步来源与工程范围。
  read_options "$@"               # 识别独立或自动化入口。
  load_skill_profile              # 合并公共 Skills 与工程清单。
  confirm_sync                    # 确认后才检查工具或写入。
  initialize_runtime              # 固定项目目录并准备私有日志。
  check_dependencies              # 依次验证 Node.js、npx、skills 和 Git。
  lock_project                    # 串行化同一项目的安装写入。
  sync_skills                     # 从 GitHub 获取清单指定的最新内容。
  verify_install                  # 核对入口文件和锁定提交。
}

main "$@"
