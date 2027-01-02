#!/bin/zsh
# ================================== iOS IPA 打包助手 ==================================
# 目标：
# • 自动定位“主 iOS 工程”（避开 Flutter Runner 壳工程、避开 .xcodeproj 包内 workspace）
# • 自动识别主 Scheme（优先用“与工程同名”的 Scheme），否则提供 fzf 选择
# • 强制真机：xcodebuild -destination generic/platform=iOS
# • 通过 Build Settings 精确定位 .app，然后打包为 .ipa 输出到桌面
# • 失败时自动 open 日志（保留传统）
# =====================================================================================

# >>> Jobs terminal style protection v1 >>>
# 临时保护当前终端配色，业务进程自行管理原有退出清理。
jobs_terminal_style_run() {
    # 无法可靠保存原色时，沿用脚本已有的纯文本约定。
    jobs_terminal_style_plain() {
        PLAIN_OUTPUT=1
        NO_COLOR=1
        FORCE_COLOR=0
        CLICOLOR=0
        ANSI_COLORS_DISABLED=1
        npm_config_color=false
        export PLAIN_OUTPUT NO_COLOR FORCE_COLOR CLICOLOR ANSI_COLORS_DISABLED npm_config_color
        if "$@"; then
            jobs_style_exit_status=0
        else
            jobs_style_exit_status=$?
        fi
        exit "$jobs_style_exit_status"
    }
    if [ ! -t 0 ] || [ ! -t 1 ] || [ -z "${TERM:-}" ] ||
       [ "${TERM:-}" = dumb ] || [ "${NO_COLOR+x}" = x ] ||
       [ "${PLAIN_OUTPUT:-0}" = 1 ] || [ "${IS_SOURCETREE_RUNTIME:-0}" = 1 ] ||
       env | LC_ALL=C grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
        if "$@"; then
            jobs_style_exit_status=0
        else
            jobs_style_exit_status=$?
        fi
        exit "$jobs_style_exit_status"
    fi
    if [ -n "${TMUX:-}${STY:-}" ]; then
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_tty=$(tty 2>/dev/null) || jobs_terminal_style_plain "$@"
    if ! ps -o pgid= -o tpgid= -p "$$" 2>/dev/null |
         LC_ALL=C awk 'NF == 2 && $1 == $2 && $1 > 0 { foreground = 1 } END { exit !foreground }'; then
        jobs_terminal_style_plain "$@"
    fi
    case ${JOBS_TERMINAL_STYLE_OWNER:-} in
        ''|*[!0-9]*) ;;
        *)
            if [ "${JOBS_TERMINAL_STYLE_TTY:-}" = "$jobs_style_tty" ] &&
               kill -0 "$JOBS_TERMINAL_STYLE_OWNER" 2>/dev/null; then
                if "$@"; then
                    jobs_style_exit_status=0
                else
                    jobs_style_exit_status=$?
                fi
                exit "$jobs_style_exit_status"
            fi
            ;;
    esac
    jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_terminal_style_plain "$@"
    jobs_style_saved=''
    jobs_style_saved_rows=''
    jobs_style_applied_rows=''
    jobs_style_changed=0
    jobs_style_applied_complete=0
    jobs_style_query_active=0
    jobs_style_recovery=''
    jobs_style_exit_status=0
    jobs_style_esc=$(printf '\033')
    jobs_style_bel=$(printf '\007')
    # 只接受本次请求对应的 RGB 响应；非协议输入使本次探测失败。
    jobs_terminal_style_query() {
        jobs_style_query_key=$1
        printf '\033]%s;?\007' "$jobs_style_query_key" > /dev/tty || return 1
        jobs_style_reply=''
        for jobs_style_attempt in 1 2 3; do
            jobs_style_piece=$(dd bs=256 count=1 2>/dev/null < /dev/tty)
            jobs_style_reply=$jobs_style_reply$jobs_style_piece
            case $jobs_style_reply in
                *"$jobs_style_bel"|*"$jobs_style_esc\\") break ;;
                '') ;;
                "$jobs_style_esc"*) ;;
                *) break ;;
            esac
        done
        case $jobs_style_reply in
            "$jobs_style_esc]$jobs_style_query_key;rgb:"*"$jobs_style_bel")
                jobs_style_rgb=${jobs_style_reply#"$jobs_style_esc]$jobs_style_query_key;rgb:"}
                jobs_style_rgb=${jobs_style_rgb%"$jobs_style_bel"}
                ;;
            "$jobs_style_esc]$jobs_style_query_key;rgb:"*"$jobs_style_esc\\")
                jobs_style_rgb=${jobs_style_reply#"$jobs_style_esc]$jobs_style_query_key;rgb:"}
                jobs_style_rgb=${jobs_style_rgb%"$jobs_style_esc\\"}
                ;;
            *) return 1 ;;
        esac
        jobs_style_normalized=$(printf '%s\n' "$jobs_style_rgb" | LC_ALL=C awk -F/ '
            NF != 3 { exit 1 }
            {
                for (i = 1; i <= 3; i++) {
                    h = tolower($i)
                    if (length(h) < 1 || length(h) > 4 || h ~ /[^0-9a-f]/) exit 1
                    n = 0
                    for (j = 1; j <= length(h); j++) n = n * 16 + index("0123456789abcdef", substr(h, j, 1)) - 1
                    value[i] = int(n * 65535 / (16 ^ length(h) - 1) + 0.5)
                }
                printf "%d/%d/%d", value[1], value[2], value[3]
            }
        ') || return 1
        [ -n "$jobs_style_normalized" ]
    }
    # 查询可用不代表终端允许改色，按目标值核对实际生效结果。
    jobs_terminal_style_accepts_target() {
        jobs_style_requested_hex=''
        case $1 in
            10|12) jobs_style_requested_hex=ffffff ;;
            11) jobs_style_requested_hex=000000 ;;
            '4;'*)
                jobs_style_requested_index=0
                for jobs_style_requested_color in 000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff; do
                    if [ "4;$jobs_style_requested_index" = "$1" ]; then
                        jobs_style_requested_hex=$jobs_style_requested_color
                        break
                    fi
                    jobs_style_requested_index=$((jobs_style_requested_index + 1))
                done
                ;;
        esac
        [ -n "$jobs_style_requested_hex" ] || return 1
        printf '%s|%s\n' "$jobs_style_normalized" "$jobs_style_requested_hex" | LC_ALL=C awk -F'|' '
            function hexbyte(h) {
                return (index("0123456789abcdef", substr(h, 1, 1)) - 1) * 16 + index("0123456789abcdef", substr(h, 2, 1)) - 1
            }
            {
                if (split($1, actual, "/") != 3 || length($2) != 6) exit 1
                for (i = 1; i <= 3; i++) {
                    difference = actual[i] - hexbyte(substr($2, i * 2 - 1, 2)) * 257
                    if (difference < -255 || difference > 255) exit 1
                }
            }
        '
    }
    # 检测到后续改色时只恢复仍由本次保护持有的项，保留独立恢复入口。
    jobs_terminal_style_cleanup() {
        jobs_style_result=$1
        trap '' HUP INT TERM
        if [ "$jobs_style_query_active" = 1 ]; then
            stty "$jobs_style_stty" 2>/dev/null < /dev/tty || :
            jobs_style_query_active=0
        fi
        if [ "$jobs_style_changed" = 1 ]; then
            jobs_style_cleanup_ok=0
            jobs_style_conflicts=''
            jobs_style_restore_safe=''
            if [ "$jobs_style_applied_complete" = 1 ]; then
                jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_style_stty=''
                if [ -n "$jobs_style_stty" ] && stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
                    jobs_style_query_active=1
                    jobs_style_cleanup_ok=1
                    while IFS='|' read -r jobs_style_key jobs_style_expected jobs_style_original; do
                        [ -n "$jobs_style_key" ] || continue
                        if ! jobs_terminal_style_query "$jobs_style_key"; then
                            jobs_style_cleanup_ok=0
                            break
                        fi
                        if [ "$jobs_style_normalized" = "$jobs_style_expected" ]; then
                            jobs_style_restore_safe=$jobs_style_restore_safe$jobs_style_original
                        else
                            jobs_style_conflicts="$jobs_style_conflicts $jobs_style_key"
                        fi
                    done <<JOBS_STYLE_APPLIED
$jobs_style_applied_rows
JOBS_STYLE_APPLIED
                    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || jobs_style_cleanup_ok=0
                    jobs_style_query_active=0
                fi
            fi
            if [ "$jobs_style_cleanup_ok" = 1 ] && printf '%s\033[0m' "$jobs_style_restore_safe" > /dev/tty; then
                if [ -z "$jobs_style_conflicts" ]; then
                    rm -f "$jobs_style_recovery"
                    rmdir "${jobs_style_recovery%/*}" 2>/dev/null || :
                else
                    printf '检测到运行期间的配色变更，已保留这些项：%s\n' "$jobs_style_conflicts" >&2
                    printf '确认要覆盖后续改色时才使用恢复入口：sh "%s"\n' "$jobs_style_recovery" >&2
                    [ "$jobs_style_result" -ne 0 ] || jobs_style_result=1
                fi
            else
                printf '终端配色未能安全自动恢复；确认覆盖当前配色后可运行：sh "%s"\n' "$jobs_style_recovery" >&2
                [ "$jobs_style_result" -ne 0 ] || jobs_style_result=1
            fi
        fi
        if [ "${2:-}" = continue ]; then
            jobs_style_cleanup_status=$jobs_style_result
            return 0
        fi
        exit "$jobs_style_result"
    }
    trap 'jobs_terminal_style_cleanup "$jobs_style_exit_status"' 0
    trap 'jobs_style_exit_status=129; exit 129' HUP
    trap 'jobs_style_exit_status=130; exit 130' INT
    trap 'jobs_style_exit_status=143; exit 143' TERM
    if ! stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_query_active=1
    jobs_style_probe_ok=1
    for jobs_style_key in 10 11 12 '4;0' '4;1' '4;2' '4;3' '4;4' '4;5' '4;6' '4;7' '4;8' '4;9' '4;10' '4;11' '4;12' '4;13' '4;14' '4;15'; do
        if ! jobs_terminal_style_query "$jobs_style_key"; then
            jobs_style_probe_ok=0
            break
        fi
        jobs_style_saved=$jobs_style_saved$jobs_style_reply
        jobs_style_saved_rows="$jobs_style_saved_rows$jobs_style_key|$jobs_style_reply
"
    done
    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=0
    if [ "$jobs_style_probe_ok" != 1 ]; then
        printf '%s\n' '终端不支持完整配色保存，或启动时收到其它输入；保留原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_recovery_dir=$(umask 077; mktemp -d "${TMPDIR:-/tmp}/jobs-terminal-style.XXXXXX") || jobs_terminal_style_plain "$@"
    jobs_style_recovery=$jobs_style_recovery_dir/restore.sh
    if ! (umask 077; {
        printf '#!/bin/sh\n'
        printf '[ -t 0 ] && [ "$(tty)" = '\''%s'\'' ] || { printf '\''请在原终端运行恢复入口。\\n'\'' >&2; exit 1; }\n' "$jobs_style_tty"
        /bin/cat <<'JOBS_STYLE_RESTORE_PROMPT'
if [ -t 2 ] && [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "$TERM" != dumb ] && [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] && ! /usr/bin/env | LC_ALL=C /usr/bin/grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
  printf '\033[1;31m%s\033[0m' '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2
else
  printf '%s' '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2
fi
JOBS_STYLE_RESTORE_PROMPT
        printf 'IFS= read -r jobs_restore_choice\n[ "$jobs_restore_choice" = YES ] || exit 1\n'
        printf 'printf '\''%%s\\033[0m'\'' '\''%s'\'' > /dev/tty\n' "$jobs_style_saved"
    } > "$jobs_style_recovery"); then
        printf '%s\n' '无法保存终端配色恢复入口；保留原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    printf '正在准备本次终端临时配色；强退后恢复入口：sh "%s"\n' "$jobs_style_recovery" >&2
    jobs_style_changed=1
    printf '\033]10;#ffffff\007\033]11;#000000\007\033]12;#ffffff\007' > /dev/tty
    jobs_style_index=0
    for jobs_style_color in 000000 ff5f56 5fd787 ffd75f 5fafff d787ff 5fd7ff eeeeee 9e9e9e ff8787 87ffaf ffff87 87bfff ffafff afffff ffffff; do
        printf '\033]4;%s;#%s\007' "$jobs_style_index" "$jobs_style_color" > /dev/tty
        jobs_style_index=$((jobs_style_index + 1))
    done
    printf '\033[0m' > /dev/tty
    jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || { jobs_style_exit_status=1; exit 1; }
    stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=1
    jobs_style_probe_ok=1
    jobs_style_targets_ok=1
    while IFS='|' read -r jobs_style_key jobs_style_original; do
        [ -n "$jobs_style_key" ] || continue
        if ! jobs_terminal_style_query "$jobs_style_key"; then
            jobs_style_probe_ok=0
            break
        fi
        jobs_style_applied_rows="$jobs_style_applied_rows$jobs_style_key|$jobs_style_normalized|$jobs_style_original
"
        if ! jobs_terminal_style_accepts_target "$jobs_style_key"; then
            jobs_style_targets_ok=0
        fi
    done <<JOBS_STYLE_ORIGINAL
$jobs_style_saved_rows
JOBS_STYLE_ORIGINAL
    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_exit_status=1; exit 1; }
    jobs_style_query_active=0
    if [ "$jobs_style_probe_ok" != 1 ]; then
        printf '%s\n' '无法核实本次临时配色，已停止启动业务。' >&2
        jobs_style_exit_status=1
        exit 1
    fi
    jobs_style_applied_complete=1
    if [ "$jobs_style_targets_ok" != 1 ]; then
        jobs_terminal_style_cleanup 0 continue
        jobs_style_changed=0
        if [ "$jobs_style_cleanup_status" != 0 ]; then
            jobs_style_exit_status=1
            exit 1
        fi
        trap 'jobs_style_exit_status=129; exit 129' HUP
        trap 'jobs_style_exit_status=130; exit 130' INT
        trap 'jobs_style_exit_status=143; exit 143' TERM
        printf '%s\n' '终端未接受本次配色，已恢复原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    printf '%s\n' '本次终端已临时使用黑底白字。' >&2
    JOBS_TERMINAL_STYLE_TTY=$jobs_style_tty
    JOBS_TERMINAL_STYLE_OWNER=$$
    export JOBS_TERMINAL_STYLE_TTY JOBS_TERMINAL_STYLE_OWNER
    if "$@"; then
        jobs_style_exit_status=0
    else
        jobs_style_exit_status=$?
    fi
    exit "$jobs_style_exit_status"
}
# 仅监督直接执行的入口；被 source 时不切换配色、不重新执行业务。
jobs_terminal_style_bootstrap() {
    jobs_style_bootstrap_script=$1
    shift
    if [ -n "${ZSH_VERSION:-}" ]; then
        case ${ZSH_EVAL_CONTEXT:-} in
            *:file|*:file:*) return 0 ;;
        esac
    elif [ -n "${BASH_VERSION:-}" ] && [ "${BASH_SOURCE:-$jobs_style_bootstrap_script}" != "$jobs_style_bootstrap_script" ]; then
        return 0
    fi
    if [ "${JOBS_TERMINAL_STYLE_REEXEC:-}" = "$jobs_style_bootstrap_script" ]; then
        unset JOBS_TERMINAL_STYLE_REEXEC
        return 0
    fi
    if [ ! -t 0 ] || [ ! -t 1 ] || [ -z "${TERM:-}" ] ||
       [ "${TERM:-}" = dumb ] || [ "${NO_COLOR+x}" = x ] ||
       [ "${PLAIN_OUTPUT:-0}" = 1 ] || [ "${IS_SOURCETREE_RUNTIME:-0}" = 1 ] ||
       [ -n "${TMUX:-}${STY:-}" ] ||
       env | LC_ALL=C grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
        return 0
    fi
    # Apple 终端支持 ANSI 文字颜色，跳过可能失答并吞掉按键的调色板查询。
    [ "${TERM_PROGRAM:-}" = Apple_Terminal ] && return 0
    case ${JOBS_TERMINAL_STYLE_OWNER:-} in
        ''|*[!0-9]*) ;;
        *)
            if kill -0 "$JOBS_TERMINAL_STYLE_OWNER" 2>/dev/null &&
               [ "${JOBS_TERMINAL_STYLE_TTY:-}" = "$(tty 2>/dev/null)" ]; then
                return 0
            fi
            ;;
    esac
    JOBS_TERMINAL_STYLE_REEXEC=$jobs_style_bootstrap_script
    export JOBS_TERMINAL_STYLE_REEXEC
    jobs_terminal_style_run /bin/zsh "$jobs_style_bootstrap_script" "$@"
    jobs_style_bootstrap_result=$?
    exit "$jobs_style_bootstrap_result"
}
jobs_terminal_style_bootstrap "$0" "$@"
# <<< Jobs terminal style protection v1 <<<

# 仅渲染自述：标题与正文使用绿色；非彩色终端输出纯文本。
jobs_intro_style() {
  local intro_color=0
  if [ -t 1 ] && jobs_prompt_color_ready; then
    intro_color=1
  fi
  /usr/bin/awk -v color="$intro_color" -v role="${1:-body}" '
    BEGIN { esc = sprintf("%c", 27) }
    {
      gsub(esc "\\[[0-9;]*m", "")
      gsub(/\\(033|e|x1[bB])\[[0-9;]*m/, "")
      if (!color || $0 ~ /^[[:space:]]*$/) { print; next }
      numbered = ($0 ~ /^[[:space:]➤ℹ🔹✔⚠]*([0-9]+[、.)）]|[0-9]+️⃣|[-•])/)
      heading = ($0 ~ /^[[:space:]]*#{1,6}[[:space:]]/ || $0 ~ /[：:][[:space:]]*$/ || $0 ~ /^[[:space:]]*[=━─-]{3}/)
      title = (!numbered && (role == "title" || heading))
      if (role == "auto" && !seen && !numbered) title = 1
      if ($0 !~ /^[[:space:]]*[=━─-]+[[:space:]]*$/) seen = 1
      printf "%s%s%s\n", esc (title ? "[1;32m" : "[0;32m"), $0, esc "[0m"
    }
  '
}
set -euo pipefail

# ================================== 默认配置 ==================================
CONFIG="Release"                 # Debug / Release
OUT_DIR="${HOME}/Desktop"        # 输出目录
PROJECT_PATH=""                  # 指定 .xcodeproj 或 .xcworkspace（可空）
SCHEME=""                        # 选择的 scheme（可空：自动识别）
CONFIRM="0"                      # --confirm 开启交互确认
DERIVED_DATA="${HOME}/Library/Developer/Xcode/DerivedData/JobsIpaBuild"
LOG_FILE="/tmp/$(basename "$0").log"
ALLOW_UPDATES="0"                # --allow-updates 传 -allowProvisioningUpdates

# ================================== 语义化输出（不污染变量） ==================================
_color_echo() { local c="$1"; shift; printf "\033[%sm%s\033[0m\n" "$c" "$*"; }
info_echo()   { _color_echo "34" "ℹ️  $*"; }
success_echo(){ _color_echo "32" "✅ $*"; }
warn_echo()   { _color_echo "33" "⚠️  $*"; }
error_echo()  { _color_echo "31" "❌ $*"; }
debug_echo()  { _color_echo "35" "🐛 $*"; }
log()         { printf "%s %s\n" "$(date '+%F %T')" "$*" >> "$LOG_FILE"; }

# ================================== 基础工具 ==================================
have_cmd() { command -v "$1" >/dev/null 2>&1; }

open_log_and_exit() {
  local msg="$1"
  error_echo "$msg（看日志）：$LOG_FILE"
  log "ERR $msg（看日志）：$LOG_FILE"
  open "$LOG_FILE" >/dev/null 2>&1 || true
  exit 1
}

trap_err() {
  local exit_code="$?"
  log "TRAP_ERR exit_code=$exit_code line=$1 cmd=$2"
  open "$LOG_FILE" >/dev/null 2>&1 || true
  exit "$exit_code"
}
trap 'trap_err $LINENO "$BASH_COMMAND"' ERR

# ================================== 自述 ==================================
show_intro() {
  printf '%s\n' 'iOS IPA 打包 · 选择 Scheme，构建真机 App 并导出 IPA，默认保存到桌面。' \
    '会重建脚本指定的 DerivedData，失败时打开日志。--confirm 可在构建前复核参数。' | jobs_intro_style auto
}

usage() {
  cat <<EOF
用法:
  $(basename "$0") [--config Debug|Release] [--out 输出目录] [--project 工程路径] [--scheme Scheme] [--confirm] [--allow-updates]

参数:
  --config          构建配置，默认 Release
  --out             .ipa 输出目录，默认 \$HOME/Desktop
  --project         指定 .xcodeproj 或 .xcworkspace 的完整路径（可不填：自动定位）
  --scheme          指定 Scheme（可不填：自动识别/选择）
  --confirm         运行前交互确认
  --allow-updates   传 -allowProvisioningUpdates（需要时再开，避免污染机器签名状态）

示例:
  $(basename "$0") --config Release --out ~/Desktop
  $(basename "$0") --project ./MyApp.xcworkspace --confirm
EOF
}

# ================================== 参数解析 ==================================
parse_args() {
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --config) CONFIG="${2:-}"; shift 2;;
      --out) OUT_DIR="${2:-}"; shift 2;;
      --project) PROJECT_PATH="${2:-}"; shift 2;;
      --scheme) SCHEME="${2:-}"; shift 2;;
      --confirm) CONFIRM="1"; shift 1;;
      --allow-updates) ALLOW_UPDATES="1"; shift 1;;
      -h|--help) usage; exit 0;;
      *) error_echo "未知参数：$1"; usage; exit 1;;
    esac
  done
}

# ================================== 定位脚本目录（双击 .command 也稳定） ==================================
resolve_script_dir() {
  local src="$0"
  if [[ "$src" != /* ]]; then
    src="$(pwd)/$src"
  fi
  if [[ -L "$src" ]]; then
    local link
    link="$(readlink "$src")"
    [[ "$link" != /* ]] && link="$(dirname "$src")/$link"
    src="$link"
  fi
  local dir
  dir="$(cd "$(dirname "$src")" && pwd)"
  echo "$dir"
}

# ================================== 自动定位主工程（优先脚本目录） ==================================
is_flutter_shell_project() {
  local p="$1"
  case "$p" in
    *"/ios/Runner."*|*"/macos/Runner."*|*"/my_flutter/ios/Runner."*|*"/Flutter/"* ) return 0;;
    *) return 1;;
  esac
}

is_inside_xcodeproj_bundle_workspace() {
  local p="$1"
  [[ "$p" == *".xcodeproj/project.xcworkspace" ]]
}

pick_project_in_dir() {
  local base_dir="$1"
  setopt local_options null_glob
  local host="$base_dir/项目入口/JobsOCBaseConfigDemo入口/JobsOCBaseConfigDemo"
  if [[ -d "$base_dir/项目入口" ]]; then
    if [[ -d "$host.xcworkspace" ]]; then
      print -r -- "$host.xcworkspace"
    elif [[ -d "$host.xcodeproj" ]]; then
      print -r -- "$host.xcodeproj"
    fi
    return 0
  fi

  local candidates=()
  local p

  for p in "$base_dir"/*.xcworkspace "$base_dir"/*/*.xcworkspace; do
    [[ -e "$p" ]] || continue
    is_inside_xcodeproj_bundle_workspace "$p" && continue
    is_flutter_shell_project "$p" && continue
    candidates+=("$p")
  done

  if [[ ${#candidates[@]} -eq 0 ]]; then
    for p in "$base_dir"/*.xcodeproj "$base_dir"/*/*.xcodeproj; do
      [[ -e "$p" ]] || continue
      is_flutter_shell_project "$p" && continue
      candidates+=("$p")
    done
  fi

  if [[ ${#candidates[@]} -eq 0 ]]; then
    echo ""
    return 0
  fi

  local folder_name="${base_dir:t}"
  for p in "${candidates[@]}"; do
    if [[ "${p:t:r}" == "$folder_name" ]]; then
      echo "$p"
      return 0
    fi
  done

  echo "${candidates[1]}"
}

ensure_project_path() {
  local script_dir="$1"

  if [[ -n "$PROJECT_PATH" ]]; then
    if [[ "$PROJECT_PATH" != /* ]]; then
      PROJECT_PATH="$script_dir/$PROJECT_PATH"
    fi
    [[ -e "$PROJECT_PATH" ]] || open_log_and_exit "指定工程不存在：$PROJECT_PATH"
    return 0
  fi

  local candidate="$script_dir"
  while [[ "$candidate" != / ]]; do
    PROJECT_PATH="$(pick_project_in_dir "$candidate")"
    [[ -z "$PROJECT_PATH" ]] || break
    [[ ! -e "$candidate/.git" ]] || break
    candidate="${candidate:h}"
  done
  [[ -n "$PROJECT_PATH" ]] || open_log_and_exit "未在脚本目录及仓库祖先目录找到工程（.xcworkspace / .xcodeproj）"
}

project_kind_flag() {
  if [[ "$PROJECT_PATH" == *.xcworkspace ]]; then
    echo "-workspace"
  else
    echo "-project"
  fi
}

project_display_name() {
  echo "${PROJECT_PATH:t:r}"
}

# ================================== 读取 Schemes（兼容 macOS awk；不使用 mapfile） ==================================
xcodebuild_list_raw() {
  local flag
  flag="$(project_kind_flag)"
  local cmd=(/usr/bin/xcodebuild -list "$flag" "$PROJECT_PATH")
  log "XCODEBUILD_LIST_CMD=${(j: :)cmd}"
  "${cmd[@]}" 2>&1
}

parse_schemes_from_list_output() {
  awk '
    BEGIN { ins=0 }
    /^\s*Schemes:\s*$/ { ins=1; next }
    ins==1 && /^[[:space:]]*$/ { ins=0; next }
    ins==1 {
      gsub(/^[[:space:]]+/, "", $0)
      if (length($0) > 0) print $0
    }
  '
}

filter_schemes() {
  grep -vE '^(Pods-|Pods$|.*-Tests$|.*Tests$|.*UITests$|Flutter Assemble$|Flutter$|FlutterPluginRegistrant$)' || true
}

list_schemes() {
  local out
  out="$(xcodebuild_list_raw)" || {
    log "XCODEBUILD_LIST_EXIT=$?"
    log "XCODEBUILD_LIST_OUTPUT_BEGIN"
    log "$out"
    log "XCODEBUILD_LIST_OUTPUT_END"
    open_log_and_exit "xcodebuild -list 失败"
  }

  log "XCODEBUILD_LIST_OUTPUT_BEGIN"
  log "$out"
  log "XCODEBUILD_LIST_OUTPUT_END"

  local schemes
  schemes="$(printf "%s\n" "$out" | parse_schemes_from_list_output | filter_schemes)"
  if [[ -z "$schemes" ]]; then
    open_log_and_exit "未找到可用 Schemes（工程可能未共享 Scheme，或被过滤规则误伤）"
  fi
  printf "%s\n" "$schemes"
}

# ================================== 自动挑选主 Scheme + fzf 兜底 ==================================
auto_pick_main_scheme() {
  local project_name="$1"
  local schemes_text="$2"

  if printf "%s\n" "$schemes_text" | grep -Fxq "$project_name"; then
    echo "$project_name"
    return 0
  fi

  local s
  s="$(printf "%s\n" "$schemes_text" | grep -E "($project_name|App|Main|Release)" | head -n 1)"
  if [[ -n "$s" ]]; then
    echo "$s"
    return 0
  fi

  echo "$(printf "%s\n" "$schemes_text" | head -n 1)"
}

pick_scheme() {
  local schemes_text
  schemes_text="$(list_schemes)"

  local project_name
  project_name="$(project_display_name)"

  if [[ -n "$SCHEME" ]]; then
    if printf "%s\n" "$schemes_text" | grep -Fxq "$SCHEME"; then
      echo "$SCHEME"
      return 0
    fi
    warn_echo "指定 Scheme 不在列表中：$SCHEME（将自动挑选/选择）"
    log "WARN 指定 Scheme 不在列表中：$SCHEME"
  fi

  local auto
  auto="$(auto_pick_main_scheme "$project_name" "$schemes_text")"

  if have_cmd fzf; then
    local chosen
    chosen="$(printf "%s\n" "$schemes_text" | fzf --prompt="选择 Scheme > " --height=40% --reverse --cycle --query="$auto" --select-1 --exit-0)" || true
    [[ -n "$chosen" ]] || chosen="$auto"
    echo "$chosen"
    return 0
  fi

  echo "$auto"
}

# ================================== 真机构建 + 定位 .app ==================================
xcodebuild_show_build_settings() {
  local flag
  flag="$(project_kind_flag)"
  local scheme="$1"

  local cmd=(/usr/bin/xcodebuild
    "$flag" "$PROJECT_PATH"
    -scheme "$scheme"
    -configuration "$CONFIG"
    -sdk iphoneos
    -destination "generic/platform=iOS"
    -derivedDataPath "$DERIVED_DATA"
    -showBuildSettings
  )
  log "XCODEBUILD_SHOWBUILDSETTINGS_CMD=${(j: :)cmd}"
  "${cmd[@]}" 2>&1
}

parse_build_setting_value() {
  local key="$1"
  awk -v k="$key" '
    $0 ~ "^[[:space:]]*"k"[[:space:]]*=" {
      sub("^[[:space:]]*"k"[[:space:]]*=[[:space:]]*", "", $0)
      print $0
      exit
    }
  '
}

locate_app_path() {
  local scheme="$1"
  local out
  out="$(xcodebuild_show_build_settings "$scheme")" || {
    log "XCODEBUILD_SHOWBUILDSETTINGS_EXIT=$?"
    log "XCODEBUILD_SHOWBUILDSETTINGS_OUTPUT_BEGIN"
    log "$out"
    log "XCODEBUILD_SHOWBUILDSETTINGS_OUTPUT_END"
    open_log_and_exit "xcodebuild -showBuildSettings 失败"
  }

  log "XCODEBUILD_SHOWBUILDSETTINGS_OUTPUT_BEGIN"
  log "$out"
  log "XCODEBUILD_SHOWBUILDSETTINGS_OUTPUT_END"

  local target_build_dir full_product_name
  target_build_dir="$(printf "%s\n" "$out" | parse_build_setting_value "TARGET_BUILD_DIR")"
  full_product_name="$(printf "%s\n" "$out" | parse_build_setting_value "FULL_PRODUCT_NAME")"

  if [[ -z "$target_build_dir" || -z "$full_product_name" ]]; then
    return 1
  fi

  local app_path="$target_build_dir/$full_product_name"
  if [[ -d "$app_path" ]]; then
    echo "$app_path"
    return 0
  fi
  return 1
}

xcodebuild_build() {
  local scheme="$1"
  local flag
  flag="$(project_kind_flag)"

  local cmd=(/usr/bin/xcodebuild
    "$flag" "$PROJECT_PATH"
    -scheme "$scheme"
    -configuration "$CONFIG"
    -sdk iphoneos
    -destination "generic/platform=iOS"
    -derivedDataPath "$DERIVED_DATA"
    build
  )
  if [[ "$ALLOW_UPDATES" == "1" ]]; then
    cmd+=(-allowProvisioningUpdates)
  fi

  log "XCODEBUILD_BUILD_CMD=${(j: :)cmd}"
  "${cmd[@]}"
}

fallback_find_app_in_deriveddata() {
  local app
  app="$(/usr/bin/find "$DERIVED_DATA" -type d -name "*.app" -path "*-iphoneos/*" -print 2>/dev/null | /usr/bin/xargs -I{} stat -f "%m %N" "{}" 2>/dev/null | sort -nr | head -n 1 | cut -d' ' -f2-)"
  [[ -n "$app" && -d "$app" ]] && echo "$app" || echo ""
}

ensure_app_path() {
  local scheme="$1"

  local app_path=""
  app_path="$(locate_app_path "$scheme" || true)"

  if [[ -n "$app_path" ]]; then
    success_echo "定位 .app：$app_path"
    log "OK 定位 .app：$app_path"
    echo "$app_path"
    return 0
  fi

  info_echo "未能从 Build Settings 定位 .app，开始编译后回退匹配"
  log "INFO 未能从 Build Settings 定位 .app，开始编译后回退匹配"

  xcodebuild_build "$scheme" 2>&1 | tee -a "$LOG_FILE"
  app_path="$(locate_app_path "$scheme" || true)"
  if [[ -z "$app_path" ]]; then
    app_path="$(fallback_find_app_in_deriveddata)"
  fi
  [[ -n "$app_path" ]] || open_log_and_exit "未能定位 .app（请确认真机构建成功，且 scheme 是主 iOS App）"
  success_echo "定位 .app：$app_path"
  log "OK 定位 .app：$app_path"
  echo "$app_path"
}

# ================================== 打包 .ipa ==================================
make_ipa() {
  local app_path="$1"
  local app_name="${app_path:t:r}"
  local stamp
  stamp="$(date '+%Y%m%d_%H%M%S')"
  local ipa_path="${OUT_DIR}/${app_name}_${CONFIG}_${stamp}.ipa"

  local tmp_dir
  tmp_dir="$(mktemp -d "/tmp/${app_name}.ipa.XXXXXX")"
  mkdir -p "$tmp_dir/Payload"
  /bin/cp -R "$app_path" "$tmp_dir/Payload/"

  (cd "$tmp_dir" && /usr/bin/zip -qry "$ipa_path" "Payload") || {
    rm -rf "$tmp_dir" || true
    open_log_and_exit "打包 .ipa 失败"
  }
  rm -rf "$tmp_dir" || true

  success_echo "已生成：$ipa_path"
  log "OK 已生成：$ipa_path"
}

# JOBS_INPUT_CHOICE_STYLE_BEGIN
# 提示配色只用于交互终端，按实际输出流判断是否显示。
jobs_prompt_color_ready() {
  [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
    [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
    ! /usr/bin/env | LC_ALL=C /usr/bin/grep -qiE '^(SOURCETREE|SOURCE_TREE)'
}
# 整行着色并保留原换行；纯文本日志会移除显示用的 SGR。
jobs_prompt_format() {
  /usr/bin/awk -v color="$1" -v log_line="${2:-0}" '
    function render(value) {
      gsub(esc "\\[[0-9;]*m", "", value)
      if (color && length(value)) return esc "[1;31m" value esc "[0m"
      return value
    }
    BEGIN { esc = sprintf("%c", 27) }
    NR > 1 { printf "%s\n", render(pending) }
    { pending = $0 }
    END {
      if (NR) {
        if (!log_line) sub(sprintf("%c", 1) "$", "", pending)
        printf "%s", render(pending)
      }
    }
  '
}
# Xcode 的 CocoaPods 子进程将输出交给 tee，提示直接发往同一终端。
jobs_prompt_can_use_pod_tty() {
  [ "${JOBS_XCODE_POD_PROMPT_TTY:-0}" = 1 ] && [ -t 0 ] && jobs_prompt_color_ready
}
# 还原源提示的末尾换行，并让管道中的子进程继承调用方认定的 TTY 能力。
jobs_prompt_filter() {
  local jobs_prompt_color=0
  if [ "${jobs_prompt_input_tty:-0}" = 1 ] && jobs_prompt_color_ready; then
    if [ -t 1 ]; then
      jobs_prompt_color=1
    elif [ "${jobs_prompt_pod_tty:-0}" = 1 ] && [ -p /dev/fd/1 ] && (
      exec 3>/dev/tty || exit 1
      { /bin/cat; printf '\001'; } | jobs_prompt_format 1 >&3
    ) 2>/dev/null; then
      return 0
    fi
  fi
  { /bin/cat; printf '\001'; } | jobs_prompt_format "$jobs_prompt_color"
}
# 包装提示命令，保留原输出流、参数与退出码。
jobs_prompt_output() {
  local jobs_prompt_status=0 jobs_prompt_stderr=0 jobs_prompt_arg="" jobs_prompt_previous=""
  local jobs_prompt_pod_tty=0 jobs_prompt_input_tty=0
  if [ -t 0 ]; then jobs_prompt_input_tty=1; fi
  if jobs_prompt_can_use_pod_tty; then jobs_prompt_pod_tty=1; fi
  if [ "${1:-}" = print ]; then
    for jobs_prompt_arg in "$@"; do
      case "$jobs_prompt_arg" in -?*u2*|-u2) jobs_prompt_stderr=1 ;; esac
      if [ "$jobs_prompt_previous" = -u ] && [ "$jobs_prompt_arg" = 2 ]; then jobs_prompt_stderr=1; fi
      jobs_prompt_previous="$jobs_prompt_arg"
      [ "$jobs_prompt_arg" != -- ] || break
    done
  fi
  if [ -n "${ZSH_VERSION:-}" ]; then
    if [ "$jobs_prompt_stderr" = 1 ]; then
      "$@" 2>&1 | jobs_prompt_filter >&2
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    else
      "$@" | jobs_prompt_filter
      jobs_prompt_status=$(( ${pipestatus[1]} != 0 ? ${pipestatus[1]} : ${pipestatus[2]} ))
    fi
  elif [ -n "${BASH_VERSION:-}" ]; then
    "$@" | jobs_prompt_filter
    jobs_prompt_status=$(( ${PIPESTATUS[0]} != 0 ? ${PIPESTATUS[0]} : ${PIPESTATUS[1]} ))
  else
    "$@" | jobs_prompt_filter
    jobs_prompt_status=$?
  fi
  return "$jobs_prompt_status"
}
# JOBS_INPUT_CHOICE_STYLE_END

# ================================== 交互确认 ==================================
confirm_or_exit() {
  [[ "$CONFIRM" == "1" ]] || return 0
  echo
  warn_echo "确认开始打包？"
  echo "  工程：$PROJECT_PATH"
  echo "  Scheme：$SCHEME"
  echo "  配置：$CONFIG"
  echo "  输出：$OUT_DIR"
  jobs_prompt_output printf '%s' "继续 (y/N)："
  read -r ans
  [[ "$ans" == "y" || "$ans" == "Y" ]] || { warn_echo "已取消"; exit 0; }
}

# ================================== 主流程 ==================================
main() {
  : > "$LOG_FILE"
  show_intro
  parse_args "$@"
  if [[ -t 0 ]]; then
    local intro_input
    while true; do
      jobs_prompt_output printf '%s' '按回车继续，Ctrl+C 取消。'
      IFS= read -r intro_input || exit 130
      [[ -z "$intro_input" ]] && break
    done
  fi

  mkdir -p "$OUT_DIR" || open_log_and_exit "创建输出目录失败：$OUT_DIR"
  rm -rf "$DERIVED_DATA" >/dev/null 2>&1 || true
  mkdir -p "$DERIVED_DATA" || open_log_and_exit "创建 DerivedData 失败：$DERIVED_DATA"

  local script_dir
  script_dir="$(resolve_script_dir)"
  info_echo "📂 工作目录：$script_dir"
  log "INFO 📂 工作目录：$script_dir"
  log "LOG_FILE=$LOG_FILE"
  log "CONFIG=$CONFIG"
  log "OUT_DIR=$OUT_DIR"
  log "SCRIPT_DIR=$script_dir"
  debug_echo "DERIVED_DATA=$DERIVED_DATA"
  log "INFO 🐛 DERIVED_DATA=$DERIVED_DATA"

  ensure_project_path "$script_dir"
  success_echo "发现工程：${PROJECT_PATH:t}"
  log "OK 发现工程：${PROJECT_PATH:t}"

  SCHEME="$(pick_scheme)"
  success_echo "选择 scheme：$SCHEME"
  log "OK 选择 scheme：$SCHEME"

  confirm_or_exit

  info_echo "开始构建并定位 .app：$SCHEME ($CONFIG)"
  log "INFO 开始构建并定位 .app：$SCHEME ($CONFIG)"

  local app_path
  app_path="$(ensure_app_path "$SCHEME")"

  make_ipa "$app_path"
}

main "$@"
