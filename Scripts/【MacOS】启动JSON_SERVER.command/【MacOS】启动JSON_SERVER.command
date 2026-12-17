#!/bin/sh
# 脚本自述：
# - 脚本名称：【MacOS】启动JSON_SERVER.command
# - 核心用途：启动JSON_SERVER。
# - 影响范围：本机开发工具或用户环境配置；本机应用、模拟器或终端窗口。
# - 运行提示：先阅读自述并按回车确认，按 Ctrl+C 取消。
# 仅渲染自述：标题红色加粗，编号正文蓝色常规字重；非彩色终端输出纯文本。
# >>> Jobs Homebrew regional downloads >>>
# 仅在已决定下载时查出口。响应只取地区码，不记录 IP。
jobs_brew_region() {
  local region="" trace=""
  trace="$(/usr/bin/curl -q -fsS --proto '=https' --connect-timeout 2 --max-time 3 --max-filesize 4096 \
    https://www.cloudflare.com/cdn-cgi/trace 2>/dev/null)" || trace=""
  region="$(printf '%s\n' "$trace" | LC_ALL=C /usr/bin/awk '/^loc=/{n++; if ($0 ~ /^loc=[A-Z][A-Z]$/) code=substr($0,5)} END{if (n==1) print code}')"
  case "$region" in XX|T1|'') printf '%s\n' unknown ;; *) printf '%s\n' "$region" ;; esac
}

# 保留用户环境和 brew.env 中的源、认证、代理与空值，不转发凭据。
jobs_brew_pinned() {
  local prefix="$1" cfg base="${XDG_CONFIG_HOME:-${HOMEBREW_XDG_CONFIG_HOME:-}}"
  local keys='HOMEBREW_(API_DOMAIN|BOTTLE_DOMAIN|ARTIFACT_DOMAIN(_NO_FALLBACK)?|BREW_GIT_REMOTE|CORE_GIT_REMOTE|NO_INSTALL_FROM_API|CURLRC|CURL_PATH|CURL_SPEED_(TIME|LIMIT)|DOCKER_REGISTRY_(BASIC_AUTH_)?TOKEN|GITHUB_PACKAGES_AUTH)'
  [ -z "${HOMEBREW_API_DOMAIN+x}\
${HOMEBREW_BOTTLE_DOMAIN+x}\
${HOMEBREW_ARTIFACT_DOMAIN+x}\
${HOMEBREW_ARTIFACT_DOMAIN_NO_FALLBACK+x}\
${HOMEBREW_CURLRC+x}\
${HOMEBREW_CURL_PATH+x}\
${HOMEBREW_DOCKER_REGISTRY_TOKEN+x}\
${HOMEBREW_DOCKER_REGISTRY_BASIC_AUTH_TOKEN+x}\
${HOMEBREW_GITHUB_PACKAGES_AUTH+x}\
${HOMEBREW_BREW_GIT_REMOTE+x}\
${HOMEBREW_CORE_GIT_REMOTE+x}\
${HOMEBREW_NO_INSTALL_FROM_API+x}\
${HOMEBREW_CURL_SPEED_TIME+x}\
${HOMEBREW_CURL_SPEED_LIMIT+x}" ] || return 0
  if [ -n "$base" ]; then base="$base/homebrew"; else base="$HOME/.homebrew"; fi
  for cfg in /etc/homebrew/brew.env "$prefix/etc/homebrew/brew.env" "$base/brew.env"; do
    [ -e "$cfg" ] || continue
    [ -r "$cfg" ] || return 0
    /usr/bin/grep -Eiq "^[[:space:]]*(export[[:space:]]+)?($keys|(http|https|all|no)_proxy)[[:space:]]*(=|$)" "$cfg" && return 0
  done
  return 1
}

# 只采信完整的首段与文件类型。探测样本不写入 Homebrew 缓存。
jobs_brew_sample() {
  local url="$1" family="$2" sample="$3" stats magic
  shift 3
  case "$url" in
    https://ghcr.io/v2/homebrew/core/*) set -- -H 'Authorization: Bearer QQ==' ;;
    *) set -- ;;
  esac
  stats="$(/usr/bin/curl -q -fsSL --proto '=https' --proto-redir '=https' "--$family" "$@" \
    --connect-timeout 2 --max-time 4 --range 0-65535 --max-filesize 65536 \
    -D "$sample.headers" -o "$sample" -w '%{http_code} %{size_download} %{speed_download}' "$url" 2>/dev/null)" || return 1
  case "$stats" in '206 65536 '*) ;; *) return 1 ;; esac
  LC_ALL=C /usr/bin/grep -Eiq '^content-range:[[:space:]]*bytes 0-65535/[0-9]+[[:space:]]*$' "$sample.headers" || return 1
  magic="$(/usr/bin/od -An -tx1 -N2 "$sample" | /usr/bin/tr -d '[:space:]')"
  case "$url/$magic" in *.json/7b*|*.json/5b*|*.tar.gz/1f8b|*/blobs/sha256:*/1f8b) ;; *) return 1 ;; esac
  stats="${stats##* }"
  printf '%s\n' "${stats%%.*}"
}

# 从当前 brew 解析的实际包名和摘要构造等价探测。未识别时仅验证 API。
jobs_brew_object() {
  local binary="$1" action="$2" item="" filename="" tag="" blob="" cached
  local cache="${HOMEBREW_CACHE:-$HOME/Library/Caches/Homebrew}"
  shift 2
  for cached in "$cache"/api/internal/packages.*.jws.json; do
    [ -f "$cached" ] || continue
    cached="${cached##*/}"
    case "$cached" in *[!a-zA-Z0-9._-]*) continue ;; esac
    mirror_path="api/internal/$cached"
    direct="https://formulae.brew.sh/$mirror_path"
    break
  done
  case "$action" in install|upgrade|reinstall|fetch) ;; *) return 0 ;; esac
  for item in "$@"; do
    case "$item" in --cask|--build-from-source|-s) return 0 ;; -*) item=""; continue ;; *) break ;; esac
  done
  if [ -z "$item" ] && [ "$action" = upgrade ]; then
    item="$("$binary" outdated --formula --quiet 2>/dev/null | /usr/bin/sed -n '1p')" || return 0
  fi
  item="${item#homebrew/core/}"
  case "$item" in ''|-*|*[!a-zA-Z0-9_.@-]*) return 0 ;; esac
  filename="$("$binary" --cache --formula "$item" 2>/dev/null)" || return 0
  filename="${filename##*/}"
  case "$filename" in *[!a-zA-Z0-9_.@-]*) return 0 ;; *--"$item"--*.bottle*.tar.gz) ;; *) return 0 ;; esac
  filename="${filename#*--}"
  tag="${filename%.bottle*}"
  tag="${tag##*.}"
  [ -x /usr/bin/jq ] || return 0
  blob="$("$binary" info --formula --json=v2 "$item" 2>/dev/null | /usr/bin/jq -er --arg tag "$tag" --arg name "$item" '
    .formulae[0] | select(.tap=="homebrew/core" and .name==$name) | .bottle.stable.files[$tag] |
    select(.sha256 | test("^[a-f0-9]{64}$")) | select(.url==("https://ghcr.io/v2/homebrew/core/"+($name | gsub("@";"/"))+"/blobs/sha256:"+ .sha256)) | .url' 2>/dev/null)" || return 0
  direct="$blob"
  mirror_path="${item//@/%40}-${filename#*--}"
}

# 同一组 IPv4/IPv6 并行试取。仅明确大陆出口时探测境内镜像，重试也遵守地区限制。
jobs_brew_routes() (
  [ -z "${ZSH_VERSION:-}" ] || setopt LOCAL_OPTIONS NO_NOMATCH
  local IFS=" " url=""
  local binary="$1" prefix region group groups root family work speed best=0 pid pids="" n=0
  local mirror_path=api/formula.jws.json direct=https://formulae.brew.sh/api/formula.jws.json
  local tuna=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles ustc=https://mirrors.ustc.edu.cn/homebrew-bottles
  export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ANALYTICS=1 HOMEBREW_API_AUTO_UPDATE_SECS=86400
  prefix="$("$binary" --prefix 2>/dev/null)" || return 1
  case "$prefix" in /*) ;; *) return 1 ;; esac
  if jobs_brew_pinned "$prefix"; then printf '%s\n' pinned; return 0; fi
  for url in "$@"; do
    case "$url" in
      "$binary"|homebrew/core/*|homebrew/cask/*) ;;
      */*|--dry-run|--help) printf '%s\n' pinned; return 0 ;;
    esac
  done
  region="${JOBS_DOWNLOAD_REGION:-$(jobs_brew_region)}"
  groups=direct
  case "$region" in
    CN|cn)
      groups="mirror direct"
      [ -z "${JOBS_BREW_AVOID:-}" ] && [ "${JOBS_BREW_RETRY_ROUND:-1}" = 1 ] || groups=all ;;
  esac
  jobs_brew_object "$@" || return 1
  work="$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/jobs-brew-probe.XXXXXXXX")" || return 1
  trap '/bin/rm -f -- "$work"/probe*; /bin/rmdir "$work" 2>/dev/null || :' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM
  printf 'Homebrew 出口 %s，探测 %s\n' "$region" "$mirror_path" >&2
  : > "$work/probe0.ok" || return 1
  for group in $(printf '%s\n' "$groups"); do
    pids=""
    for root in official "$tuna" "$ustc"; do
      case "$group/$root" in direct/https:*|mirror/official) continue ;; esac
      [ "$groups" = direct ] || [ "$root" != "${JOBS_BREW_AVOID:-}" ] || continue
      url="$root/$mirror_path"
      [ "$root" != official ] || url="$direct"
      for family in ipv4 ipv6; do
        n=$((n+1))
        (
          speed="$(jobs_brew_sample "$url" "$family" "$work/probe$n")" || exit 0
          case "$speed" in ''|*[!0-9]*|0) exit 0 ;; esac
          printf '%s %s %s\n' "$speed" "$root" "$family" > "$work/probe$n.ok"
        ) &
        pids="$pids $!"
      done
    done
    for pid in $(printf '%s\n' "$pids"); do wait "$pid" || :; done
    best="$(/usr/bin/awk '($1>m){m=$1} END{printf "%.0f",m+0}' "$work"/probe*.ok 2>/dev/null)" || best=0
    [ "$best" -lt 131072 ] || break
    [ "$group" != mirror ] || printf 'Homebrew 首选线路不可用或低于 128 KiB/s，检测备用源。\n' >&2
  done
  [ "$best" -gt 0 ] || return 1
  LC_ALL=C /usr/bin/sort -nr "$work"/probe*.ok
)
# 下载配置仅在这次调用有效。原执行器留在当前 Shell，保留停止标记和安装归属。
jobs_brew_via_route() {
  local jobs_routes="" jobs_family="" jobs_source="" jobs_bps="" jobs_rc="" jobs_result=0
  local jobs_round="${JOBS_BREW_RETRY_ROUND:-1}" jobs_limit=32768 jobs_seconds=25
  local -a jobs_invocation
  jobs_invocation=("$@")
  while [ "$#" -gt 0 ]; do
    case "${1##*/}" in brew) break ;; esac
    shift
  done
  case "${2:-}" in
    update|upgrade|install|fetch|reinstall)
      jobs_routes="$(jobs_brew_routes "$@")" || {
        jobs_result=$?
        case "$jobs_result" in 129|130|143) return "$jobs_result" ;; esac
        printf '%s\n' 'Homebrew 未取得有效样本，沿用原下载配置。' >&2
      }
      ;;
  esac
  if [ -z "$jobs_routes" ] || [ "$jobs_routes" = pinned ]; then
    "${jobs_invocation[@]}"
    return $?
  fi
  case "$jobs_round" in ''|*[!0-9]*) jobs_round=1 ;; esac
  if [ "$jobs_round" -ge 3 ] && [ "$((jobs_round%3))" -eq 0 ]; then
    printf '%s\n' 'Homebrew 本轮使用原下载路径和默认速度限制。' >&2
    "${jobs_invocation[@]}"
    return $?
  fi
  if [ "$jobs_round" -gt 1 ]; then
    jobs_limit=8192
    jobs_seconds=45
    case "$jobs_routes" in *$'\n'*) jobs_routes="${jobs_routes#*$'\n'}" ;; esac
  fi
  IFS=' ' read -r jobs_bps jobs_source jobs_family <<< "${jobs_routes%%$'\n'*}"
  case "$jobs_source" in
    https://mirrors.*)
      local -x HOMEBREW_API_DOMAIN="$jobs_source/api"
      case " $* " in *' --cask '*|*' update '*) ;; *) local -x HOMEBREW_BOTTLE_DOMAIN="$jobs_source" ;; esac
      ;;
  esac
  printf 'Homebrew %s → %s (%s, %s KiB/s)\n' "$2" "$jobs_source" "$jobs_family" "$((jobs_bps/1024))" >&2
  jobs_rc="$(/usr/bin/mktemp "${TMPDIR:-/tmp}/jobs-brew-curl.XXXXXXXX")" || return 1
  if ! printf '%s\n' "--$jobs_family" '--connect-timeout 10' "--speed-time $jobs_seconds" "--speed-limit $jobs_limit" > "$jobs_rc"; then
    /bin/rm -f -- "$jobs_rc"
    return 1
  fi
  local -x HOMEBREW_CURLRC="$jobs_rc"
  "${jobs_invocation[@]}" || jobs_result=$?
  /bin/rm -f -- "$jobs_rc"
  return "$jobs_result"
}
# 镜像安装器只在与独立官方内容逐字节一致后交给原安装路径。
jobs_brew_installer() (
  local download_status=0 dir official=https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh region
  dir="$(/usr/bin/mktemp -d "${TMPDIR:-/tmp}/jobs-installer.XXXXXXXX")" || return 1
  trap '/bin/rm -f -- "$dir/main" "$dir/mirror"; /bin/rmdir "$dir" 2>/dev/null || :' EXIT
  trap 'exit 130' INT
  trap 'exit 143' TERM
  region="${JOBS_DOWNLOAD_REGION:-$(jobs_brew_region)}"
  set -- -q -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 5 --max-time 15 --speed-limit 8192 --speed-time 6
  [ "$region" != cn ] || region=CN
  if [ "$region" != CN ]; then
    /usr/bin/curl "$@" "$official" -o "$dir/main" || {
      download_status=$?
      case "$download_status" in 129|130|143) return "$download_status" ;; esac
      /bin/rm -f -- "$dir/main"
    }
    if [ "$download_status" -eq 0 ] && [ ! -s "$dir/main" ]; then
      printf '%s\n' 'Homebrew 官方安装器响应为空，内容校验失败，未执行安装。' >&2
      return 65
    fi
  fi
  if [ ! -s "$dir/main" ]; then
    if [ "$region" = CN ]; then
      /usr/bin/curl "$@" https://mirrors.ustc.edu.cn/misc/brew-install.sh -o "$dir/mirror" || {
        download_status=$?
        case "$download_status" in 129|130|143) return "$download_status" ;; esac
        /bin/rm -f -- "$dir/mirror"
      }
    fi
    /usr/bin/curl "$@" -H 'Accept: application/vnd.github.raw+json' 'https://api.github.com/repos/Homebrew/install/contents/install.sh?ref=HEAD' -o "$dir/main" || {
      download_status=$?
      case "$download_status" in 129|130|143) return "$download_status" ;; esac
      /usr/bin/curl "$@" "$official" -o "$dir/main" || return $?
    }
    if [ -s "$dir/mirror" ] && /usr/bin/cmp -s "$dir/main" "$dir/mirror"; then
      /bin/mv "$dir/mirror" "$dir/main" || return 1
      printf '%s\n' 'Homebrew 中科大安装器已通过官方内容核对。' >&2
    fi
  fi
  if [ "$(/usr/bin/head -1 "$dir/main")" != '#!/bin/bash' ] || ! /bin/bash -n "$dir/main"; then
    printf '%s\n' 'Homebrew 官方安装器内容校验失败，未执行安装。' >&2
    return 65
  fi
  /bin/cat "$dir/main"
)
jobs_brew_launch_installer() {
  local installer_text
  installer_text="$(jobs_brew_installer)" || return $?
  "$@" /bin/bash -c "$installer_text"
}
# <<< Jobs Homebrew regional downloads <<<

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

        /bin/cat <<'JOBS_RESTORE_PROMPT'
if [ -t 2 ] && [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "$TERM" != dumb ] && [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] && ! /usr/bin/env | LC_ALL=C /usr/bin/grep -qiE '^(SOURCETREE|SOURCE_TREE)'; then
  printf '\033[1;31m%s\033[0m' '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2
else
  printf '%s' '本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：' >&2
fi
JOBS_RESTORE_PROMPT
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
    jobs_terminal_style_run /bin/sh "$jobs_style_bootstrap_script" "$@"
    jobs_style_bootstrap_result=$?
    exit "$jobs_style_bootstrap_result"
}
jobs_terminal_style_bootstrap "$0" "$@"
# <<< Jobs terminal style protection v1 <<<

# JOBS_INPUT_CHOICE_STYLE_BEGIN
# 判断当前终端是否允许 ANSI 提示；所有交互仍从原输入通道读取。
jobs_prompt_color_ready() {
  [ -z "${NO_COLOR+x}" ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
    [ "${PLAIN_OUTPUT:-0}" != 1 ] && [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ] &&
    ! /usr/bin/env | LC_ALL=C /usr/bin/grep -qiE '^(SOURCETREE|SOURCE_TREE)'
}
# 为显式提示保留原换行，在每行末尾立即复位。
jobs_prompt_filter() {
  local jobs_prompt_mode="$1"
  { /bin/cat; printf '\001'; } | /usr/bin/awk -v mode="$jobs_prompt_mode" '
    BEGIN { esc = sprintf("%c", 27); first = 1 }
    function render(line) {
      if (mode == "original") return line
      gsub(esc "\\[[0-9;]*m", "", line)
      if (mode == "red" && line != "") return esc "[1;31m" line esc "[0m"
      return line
    }
    {
      if (!first) printf "%s\n", render(pending)
      pending = $0
      first = 0
    }
    END {
      if (!first) {
        sub(sprintf("%c", 1) "$", "", pending)
        printf "%s", render(pending)
      }
    }
  '
}
# 内联 read 由 stderr 显示；Xcode 子脚本的提示可直接投递到终端。
jobs_prompt_render() {
  if [ -t 0 ] && jobs_prompt_color_ready; then
    if [ -t 2 ]; then
      printf '\033[1;31m%s\033[0m' "$1"
      return
    fi
    if [ "${JOBS_XCODE_POD_PROMPT_TTY:-0}" = 1 ] && [ -p /dev/fd/2 ] &&
       { printf '\033[1;31m%s\033[0m' "$1" >/dev/tty; } 2>/dev/null; then
      return
    fi
  fi
  printf '%s' "$1"
}
# 仅包装显式询问，不把普通日志或自述送入提示着色。
jobs_prompt_output() {
  if [ -t 0 ] && jobs_prompt_color_ready; then
    if [ -t 1 ]; then
      "$@" | jobs_prompt_filter red
      return $?
    fi
    if [ "${JOBS_XCODE_POD_PROMPT_TTY:-0}" = 1 ] && [ -p /dev/fd/1 ]; then
      if { "$@" | jobs_prompt_filter red >/dev/tty; } 2>/dev/null; then
        return
      fi
    fi
  fi
  "$@" | jobs_prompt_filter plain
}
# 磁盘日志始终纯文本；普通终端日志保留原样式。
jobs_prompt_tee() {
  local jobs_prompt_log="$1" jobs_prompt_line="" jobs_prompt_newline=0 jobs_prompt_mode=plain
  if [ -t 1 ] && jobs_prompt_color_ready; then jobs_prompt_mode=original; fi
  while :; do
    jobs_prompt_line=""
    if IFS= read -r jobs_prompt_line; then jobs_prompt_newline=1; else jobs_prompt_newline=0; [ -n "$jobs_prompt_line" ] || break; fi
    if [ "$jobs_prompt_newline" = 1 ]; then
      printf '%s\n' "$jobs_prompt_line" | jobs_prompt_filter plain >> "$jobs_prompt_log" || return $?
      printf '%s\n' "$jobs_prompt_line" | jobs_prompt_filter "$jobs_prompt_mode" || return $?
    else
      printf '%s' "$jobs_prompt_line" | jobs_prompt_filter plain >> "$jobs_prompt_log" || return $?
      printf '%s' "$jobs_prompt_line" | jobs_prompt_filter "$jobs_prompt_mode" || return $?
    fi
  done
}
# JOBS_INPUT_CHOICE_STYLE_END

jobs_intro_style() {
  local intro_color=0
  if [ -t 1 ] && [ -n "${TERM:-}" ] && [ "${TERM:-}" != dumb ] &&
     [ -z "${NO_COLOR+x}" ] && [ "${PLAIN_OUTPUT:-0}" != 1 ] &&
     [ "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]; then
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
      printf "%s%s%s\n", esc (title ? "[1;31m" : "[0;34m"), $0, esc "[0m"
    }
  '
}
# 打印固定自述，确认后才进入原有脚本流程。
show_script_intro_and_wait() {
  printf '%s\n' '【MacOS】启动JSON_SERVER.command' | jobs_intro_style title
  printf '%s\n' '1、核心用途：启动JSON_SERVER。' | jobs_intro_style body
  printf '%s\n' '2、影响范围：本机开发工具或用户环境配置；本机应用、模拟器或终端窗口。' | jobs_intro_style body
  printf '%s\n' '3、运行策略：确认后执行原有流程；后续危险操作的确认保持原样。' | jobs_intro_style body
  printf '%s\n' '4、取消方式：按 Ctrl+C 终止；确认前不执行真实业务。' | jobs_intro_style body
  if [ ! -t 0 ]; then
    printf '%s\n' '当前没有可交互输入，请在终端中重新运行。' >&2
    exit 1
  fi
  jobs_prompt_output printf '%s' '已了解脚本用途与影响，按回车继续；按 Ctrl+C 取消：'
  IFS= read -r jobs_intro_answer || exit 1
}
# 确认后执行原有业务，保留原来的参数、交互和退出策略。
jobs_run_original_script() {

# json-server 主要用于模拟 REST API，它期望处理的是对象数组而不是字符串数组
# 因此，如果你提供的是字符串数组，它会尝试将这些字符串转换为对象，并添加 id 属性，这就导致了错误
# 为了使 json-server 正常工作，你需要将字符串数组转换为对象数组。每个对象至少应该有一个唯一的属性
# 如果确实需要处理字符串数组，可以考虑将这些字符串包装在对象中

# 不能被json-server正确读取的json格式
#{
#  "data": ["a1", "a2", "a3"]
#}

# 可以被json-server正确读取的json格式
#{
#  "data": [
#    {"id": "a1"},
#    {"id": "a2"},
#    {"id": "a3"}
#  ]
#}

# 统一的输出打印函数
print_message() {
    message=$1
    echo "\033[31m$message\033[0m"  # 红色输出
}

# 获取当前工程 JSON 资源目录
get_current_directory() {
    current_directory=$(CDPATH='' cd "$(dirname -- "$0")/../../JobsOCBaseConfigDemo/其他/Resources/Json文件" && pwd -P) || exit 1
    print_message "当前路径为: $current_directory"
    cd "$current_directory"
}

# 检查并安装/更新 Homebrew
check_and_update_brew() {
    if ! command -v brew &> /dev/null
    then
        print_message "Homebrew没有安装，正在安装到最新版本"
        jobs_brew_launch_installer || return $?
    else
        print_message "Homebrew 已被安装，正在检查更新..."
        jobs_brew_via_route brew update
        # 有更新才更新
        outdated_packages=$(brew outdated)
        if [ -n "$outdated_packages" ]; then
            print_message "升级 Homebrew packages..."
            jobs_brew_via_route brew upgrade
        else
            print_message "Homebrew packages 已经全部升级到最新版本"
        fi
    fi
}

# 检查并安装/更新 npm
install_npm_homebrew() {
    print_message "正在通过 Homebrew 安装 npm..."
    jobs_brew_via_route brew install npm
}

install_npm_official() {
    print_message "正在打开 npm 官网以进行安装..."
    open https://nodejs.org/en/
}

check_and_install_npm() {
    while ! command -v npm &> /dev/null
    do
        print_message "npm 没有找到，请选择安装方式："
        jobs_prompt_output echo "1. 通过 Homebrew 安装"
        jobs_prompt_output echo "2. 通过官网安装（将打开浏览器）"
        read -p "$(jobs_prompt_render '选择 (1 或 2): ')" choice

        case $choice in
            1)
                install_npm_homebrew
                ;;
            2)
                install_npm_official
                ;;
            *)
                print_message "无效选择，请重新选择。"
                ;;
        esac

        if command -v npm &> /dev/null; then
            print_message "npm 安装成功。"
            break
        else
            print_message "npm 尚未安装，请再次选择安装方式。"
        fi
    done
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
  if [ -n "$JOBS_PACKAGE_SOURCE" ] && [ -t 2 ] && jobs_prompt_color_ready; then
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
jobs_npm_run() (
  local package="$1" npm_cli="${2:-npm}"
  shift
  case "$npm_cli" in sudo|*pnpm|*corepack|*npx) npm_cli=npm ;; esac
  jobs_npm_source "$package" "$npm_cli" || return $?
  if [ -n "$JOBS_PACKAGE_SOURCE" ]; then
    if [ "$1" = sudo ]; then "$@" --registry="$JOBS_PACKAGE_SOURCE/"; return $?; fi
    export npm_config_registry="$JOBS_PACKAGE_SOURCE/"
    case "$1" in *corepack) export COREPACK_NPM_REGISTRY="$JOBS_PACKAGE_SOURCE" ;; esac
  fi
  "$@"
)

# 检查并安装/更新 json-server
check_and_update_json_server() {
    if ! npm list -g json-server &> /dev/null
    then
        print_message "json-server 没找到，正在安装到最新版本..."
        jobs_npm_run json-server npm install -g json-server
    else
        latest_version=$(jobs_npm_run json-server npm show json-server version)
        current_version=$(npm list -g json-server --depth=0 | grep json-server | awk -F@ '{print $2}')
        if [ "$latest_version" != "$current_version" ]; then
            print_message "正在更新 json-server 版本，从 $current_version 到 $latest_version"
            jobs_npm_run json-server npm install -g json-server@latest
        else
            print_message "json-server 已经成功升级"
        fi
    fi
}

# 检查并安装/更新 fzf
check_and_update_fzf() {
    if ! command -v fzf &> /dev/null
    then
        print_message "fzf没有安装，正在安装到最新版本"
        jobs_brew_via_route brew install fzf
    else
        print_message "fzf 已被安装，正在检查更新..."
        jobs_brew_via_route brew update fzf
        # 有更新才更新
        outdated_packages=$(brew outdated fzf)
        if [ -n "$outdated_packages" ]; then
            print_message "升级 fzf..."
            jobs_brew_via_route brew upgrade fzf
        else
            print_message "fzf 已经是最新版本"
        fi
    fi
}

# 列出当前目录下的所有后缀名为 json 的文件，并让用户选择
select_json_file() {
    json_files=($(ls *.json 2> /dev/null))
    if [ ${#json_files[@]} -eq 0 ]; then
        print_message "在此文件夹里面，并没有找到后缀名为json的文件."
        exit 1
    fi

    selected_file=$(printf "%s\n" "${json_files[@]}" | fzf --height 10 --reverse --border)
    if [ -n "$selected_file" ]; then
        print_message "您的选择是: $selected_file"
        json-server --watch "$selected_file"
    else
        print_message "未选择任何文件"
    fi
}

# 主函数，调用其他函数
main() {
    get_current_directory

    # 提示用户是否进行更新流程
    read -r -p "$(jobs_prompt_render "是否进行更新流程？按任意键继续，按回车键跳过: ")" response
    if [ -n "$response" ];then
        check_and_update_brew
        check_and_install_npm
        check_and_update_json_server
        check_and_update_fzf
    else
        print_message "跳过更新流程"
    fi

    select_json_file
    print_message "关闭这个窗口，服务器结束"
    open http://localhost:3000/
}

# 调用主函数
main
}
# 编排自述确认与原有业务。
main() {
  show_script_intro_and_wait # 展示用途与影响，并等待回车确认。
  jobs_run_original_script "$@" # 继续执行原有脚本流程。
}
main "$@"
