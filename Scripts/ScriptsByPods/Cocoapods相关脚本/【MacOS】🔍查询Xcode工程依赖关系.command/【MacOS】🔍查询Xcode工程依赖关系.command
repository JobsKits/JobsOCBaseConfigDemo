#!/bin/zsh
# shell: zsh
# 脚本自述：生成 Podspec 依赖报告和交互图，终端确认后才覆盖报告；非离线模式自动补齐 dot，升级另行选择。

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
    function withExitColor(value, result, at, size, code, prefix, style) {
      result = ""
      while (match(value, /(退出码|退出状态码|[Ee]xit [Cc]ode|命令返回)[[:space:]:=：为]*-?[0-9]+/)) {
        at = RSTART; size = RLENGTH; code = substr(value, at, size)
        match(code, /-?[0-9]+$/); code = substr(code, RSTART)
        prefix = substr(value, 1, at + size - length(code) - 1)
        style = ""
        if (match(prefix, esc "\\[[0-9;:]*m")) style = substr(prefix, RSTART, RLENGTH)
        result = result prefix esc (code + 0 == 0 ? "[1;32m" : "[1;31m") code esc "[0m" style
        value = substr(value, at + size)
      }
      return result value
    }
    function render(value) {
      if (color == 2) return withExitColor(value)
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
# read 的命令替换中 stdout 是管道，按真正显示提示的 stderr 判断。
jobs_prompt_render() {
  if [ -t 0 ] && jobs_prompt_color_ready; then
    if [ -t 2 ]; then
      printf '\033[1;31m%s\033[0m' "$1"
      return
    fi
    if [ -p /dev/fd/2 ] && jobs_prompt_can_use_pod_tty && { printf '\033[1;31m%s\033[0m' "$1" > /dev/tty; } 2>/dev/null; then
      return
    fi
  fi
  printf '%s' "$1"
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
# 普通日志写入纯文本，终端保留原有级别配色。
jobs_prompt_tee() {
  local jobs_prompt_log="$1" jobs_prompt_line="" jobs_prompt_suffix=""
  local jobs_prompt_log_line=""
  while :; do
    jobs_prompt_line=""
    if IFS= read -r jobs_prompt_line; then
      jobs_prompt_suffix='\n'
    else
      [ -n "$jobs_prompt_line" ] || break
      jobs_prompt_suffix=''
    fi
    jobs_prompt_log_line="$(printf '%s' "$jobs_prompt_line" | jobs_prompt_format 0 1)" || return $?
    printf '%s%b' "$jobs_prompt_log_line" "$jobs_prompt_suffix" >> "$jobs_prompt_log" || return $?
    if [ -t 1 ] && jobs_prompt_color_ready; then
      { printf '%s%b' "$jobs_prompt_line" "$jobs_prompt_suffix"; printf '\001'; } | jobs_prompt_format 2 || return $?
    else
      printf '%s%b' "$jobs_prompt_log_line" "$jobs_prompt_suffix" || return $?
    fi
  done
}
# JOBS_INPUT_CHOICE_STYLE_END

# 动作切页前清空刚到达的按键，避免左键后排队的回车确认上一页。
config_return_widget() {
  local config_discarded
  local -F config_drain_until=$(( EPOCHREALTIME + 0.5 ))
  while (( EPOCHREALTIME < config_drain_until )); do
    sysread -i "$config_tty_fd" -s 256 -t 0.08 config_discarded || break
  done
  BUFFER=''
  CURSOR=0
  [[ "$config_back_mode" != --stay ]] || return 0
  config_back=1
  zle accept-line
}
# Ctrl+D 结束读取，避免当作空回车。
config_eof_widget() {
  config_eof=1
  zle accept-line
}
# 保留终端行编辑和粘贴；返回码 10 只表示实际返回一页。
read_config_line() {
  local config_back=0 config_eof=0 config_line='' config_status=0
  local config_tty_fd config_modifier config_back_mode="${1:-}" KEYTIMEOUT=50
  REPLY=''
  zmodload zsh/system zsh/datetime || return 1
  exec {config_tty_fd}<> /dev/tty || return 1
  bindkey -N jobs-config emacs
  zle -N jobs-config-return config_return_widget
  for config_modifier in $'\e[D' $'\eOD' $'\e[1D'; do
    bindkey -M jobs-config "$config_modifier" jobs-config-return
  done
  for config_modifier in {2..16}; do
    bindkey -M jobs-config $'\e[1;'"${config_modifier}D" jobs-config-return
  done
  zle -N jobs-config-eof config_eof_widget
  bindkey -M jobs-config '^D' jobs-config-eof
  vared -M jobs-config config_line || config_status=$?
  bindkey -D jobs-config
  zle -D jobs-config-return jobs-config-eof
  exec {config_tty_fd}>&-
  (( config_status == 0 && config_eof == 0 )) || return 1
  (( config_back == 0 )) || return 10
  REPLY="$config_line"
}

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
# ✅ 日志输出函数
SCRIPT_BASENAME=$(basename "$0" | sed 's/\.[^.]*$//')   # 当前脚本名（去掉扩展名）
LOG_FILE="${TMPDIR:-/tmp}/${SCRIPT_BASENAME}.log"
LOG_READY=0

# 确认前只显示说明，确认后才同步写日志。
log() {
  if (( LOG_READY == 1 )); then
    print -- "$1" | jobs_prompt_tee "$LOG_FILE"
  else
    print -- "$1" | jobs_prompt_tee /dev/null
  fi
}
color_echo()     { log "\033[1;32m$1\033[0m"; }         # ✅ 正常绿色输出
info_echo()      { log "\033[1;34mℹ $1\033[0m"; }       # ℹ 信息
success_echo()   { log "\033[1;32m✔ $1\033[0m"; }       # ✔ 成功
warn_echo()      { log "\033[1;33m⚠ $1\033[0m"; }       # ⚠ 警告
warm_echo()      { log "\033[1;33m$1\033[0m"; }         # 🟡 温馨提示（无图标）
note_echo()      { log "\033[1;35m➤ $1\033[0m"; }       # ➤ 说明
error_echo()     { log "\033[1;31m✖ $1\033[0m"; }       # ✖ 错误
err_echo()       { log "\033[1;31m$1\033[0m"; }         # 🔴 错误纯文本
debug_echo()     { log "\033[1;35m🐞 $1\033[0m"; }      # 🐞 调试
highlight_echo() { log "\033[1;36m🔹 $1\033[0m"; }      # 🔹 高亮
gray_echo()      { log "\033[0;90m$1\033[0m"; }         # ⚫ 次要信息
bold_echo()      { log "\033[1m$1\033[0m"; }            # 📝 加粗
underline_echo() { log "\033[4m$1\033[0m"; }            # 🔗 下划线

# ✅ 判断环境变量是否表达启用状态
is_truthy() {
  case "${1:-}" in
    1|true|TRUE|yes|YES|on|ON) return 0 ;;
    *) return 1 ;;
  esac
}

# ✅ 自述信息
print_banner() {
  highlight_echo "═════════════════════════════════════════════════════════════════════" | jobs_intro_style title
  highlight_echo "🔍 Podspec 依赖分析器 - 查询 Xcode / CocoaPods 工程依赖关系" | jobs_intro_style title
  highlight_echo "═════════════════════════════════════════════════════════════════════" | jobs_intro_style title
}

# ✅ 打印脚本说明
# wait：显示自述后等待用户回车
# skip 仅供明确只读展示，自动识别目录不代表执行授权。
print_readme() {
  local wait_mode="${1:-wait}"

  color_echo "从包含 Podfile 的工程扫描 podspec，生成 Markdown 报告和交互式 HTML 依赖图。" | jobs_intro_style body
  warm_echo "新报告会覆盖工程内的 PodspecDependencyReport。日志：$LOG_FILE" | jobs_intro_style body
  if is_truthy "${JOBS_POD_INSTALL_OFFLINE:-}" || [[ "$wait_mode" == skip ]]; then
    color_echo "仅复用本机 dot，不安装、修复或升级工具。" | jobs_intro_style body
  else
    color_echo "需要时通过 Homebrew 安装或修复 Graphviz。Homebrew 安装和可选升级另行询问。" | jobs_intro_style body
    color_echo "下载可能复用已设代理并改变流量出口，仅限本次子进程，退出即恢复。" | jobs_intro_style body
  fi
  if [[ "$wait_mode" == "wait" ]]; then
    while true; do
      jobs_prompt_render '按回车继续，Ctrl+C 取消。' >&2
      read_config_line --stay || exit 130
      [[ -z "$REPLY" ]] && break
    done
  else
    note_echo "只读模式：不生成报告，不安装或更新工具。" | jobs_intro_style body
  fi
}

# ✅ 处理终端拖入路径
normalize_drag_path() {
  RAW_FOR_RUBY="$1" /usr/bin/ruby <<'RUBY'
require 'shellwords'

s = ENV.fetch('RAW_FOR_RUBY', '').strip

begin
  parts = Shellwords.split(s)
  s = parts.join(' ') unless parts.empty?
rescue ArgumentError
  s = s.gsub(/\\(.)/, '\1')
  if (s.start_with?('"') && s.end_with?('"')) || (s.start_with?("'") && s.end_with?("'"))
    s = s[1...-1]
  end
end

puts File.expand_path(s)
RUBY
}

# ✅ 解析真实路径：支持普通目录、普通 symlink、Finder「替身」
resolve_real_path() {
  local input_path="$1"
  local real_path=""
  local alias_resolved=""

  real_path="$(REAL_PATH_FOR_RUBY="$input_path" /usr/bin/ruby <<'RUBY'
path = ENV.fetch('REAL_PATH_FOR_RUBY', '').strip
begin
  puts File.realpath(path)
rescue
  puts File.expand_path(path)
end
RUBY
)"

  if [[ -d "$real_path" ]]; then
    echo "$real_path"
    return 0
  fi

  alias_resolved="$(/usr/bin/osascript - "$input_path" <<'APPLESCRIPT' 2>/dev/null || true
on run argv
  set inputPath to item 1 of argv

  tell application "Finder"
    try
      set aliasFile to (POSIX file inputPath) as alias
      set originalItem to original item of aliasFile
      return POSIX path of (originalItem as alias)
    on error
      return ""
    end try
  end tell
end run
APPLESCRIPT
)"

  alias_resolved="$(printf "%s" "$alias_resolved" | sed '/^[[:space:]]*$/d' | tail -n 1)"

  if [[ -n "${alias_resolved//[[:space:]]/}" ]]; then
    REAL_PATH_FOR_RUBY="$alias_resolved" /usr/bin/ruby <<'RUBY'
path = ENV.fetch('REAL_PATH_FOR_RUBY', '').strip
begin
  puts File.realpath(path)
rescue
  puts File.expand_path(path)
end
RUBY
    return 0
  fi

  echo "$real_path"
}

# ✅ 判断目录是否可用：必须是目录，并且当前目录下直接包含 Podfile
is_valid_project_dir() {
  local dir="$1"
  [[ -d "$dir" && -f "$dir/Podfile" ]]
}

# ✅ 获取脚本所在目录
get_script_dir() {
  local script_path="${0:A}"
  dirname "$script_path"
}

# ✅ 最高优先级：自动检测脚本所在目录，以及脚本所在目录的上一层目录
detect_target_dir_from_script_location() {
  local script_dir=""
  local parent_dir=""

  SELECTED_TARGET_DIR=""

  if [[ -n "${JOBS_PROJECT_ROOT:-}" ]] && is_valid_project_dir "${JOBS_PROJECT_ROOT}"; then
    SELECTED_TARGET_DIR="$(cd "${JOBS_PROJECT_ROOT}" && pwd)"
    success_echo "已使用 Podfile 传入的工程目录：$SELECTED_TARGET_DIR"
    return 0
  fi

  if is_truthy "${JOBS_POD_INSTALL_HOOK:-}" && is_valid_project_dir "${PWD}"; then
    SELECTED_TARGET_DIR="$(pwd)"
    success_echo "已使用 pod install 当前工程目录：$SELECTED_TARGET_DIR"
    return 0
  fi

  script_dir="$(get_script_dir)"
  parent_dir="$(dirname "$script_dir")"

  info_echo "优先检测脚本所在目录是否包含 Podfile：$script_dir"
  if is_valid_project_dir "$script_dir"; then
    SELECTED_TARGET_DIR="$script_dir"
    success_echo "已自动识别工程目录：$SELECTED_TARGET_DIR"
    return 0
  fi

  info_echo "继续检测脚本所在目录的上一层是否包含 Podfile：$parent_dir"
  if is_valid_project_dir "$parent_dir"; then
    SELECTED_TARGET_DIR="$parent_dir"
    success_echo "已自动识别工程目录：$SELECTED_TARGET_DIR"
    return 0
  fi

  local ancestor="$parent_dir"
  while [[ "$ancestor" != / ]]; do
    if is_valid_project_dir "$ancestor"; then
      SELECTED_TARGET_DIR="$ancestor"
      success_echo "已自动识别工程目录：$SELECTED_TARGET_DIR"
      return 0
    fi
    [[ ! -e "$ancestor/.git" ]] || break
    ancestor="${ancestor:h}"
  done
  warn_echo "脚本所在目录及仓库祖先目录均未发现 Podfile，需要手动拖入包含 Podfile 的目录。"
  return 1
}

# ✅ 手动拖入目录
prompt_target_dir() {
  local raw_path=""
  local input_path=""
  local target_dir=""

  SELECTED_TARGET_DIR=""

  while true; do
    warm_echo ""
    jobs_prompt_output bold_echo "拖入含 Podfile 的工程文件夹后按 Enter；← 返回上一页配置："
    local input_result=0
    read_config_line || input_result=$?
    (( input_result != 10 )) || return 10
    if (( input_result != 0 )); then
      print -r -- "输入结束，已取消。"
      exit 0
    fi
    raw_path="$REPLY"

    if [[ -z "${raw_path//[[:space:]]/}" ]]; then
      warn_echo "输入为空，请重新拖入文件夹。"
      continue
    fi

    input_path="$(normalize_drag_path "$raw_path")"
    target_dir="$(resolve_real_path "$input_path")"

    if is_valid_project_dir "$target_dir"; then
      SELECTED_TARGET_DIR="$target_dir"
      success_echo "已识别有效工程目录：$SELECTED_TARGET_DIR"
      return 0
    fi

    if [[ -d "$target_dir" ]]; then
      error_echo "目录存在，但当前目录下没有 Podfile：$target_dir"
    else
      error_echo "不是有效文件夹：$target_dir"
    fi
  done
}

# ✅ 获取当前 CPU 架构
get_cpu_arch() {
  /usr/bin/uname -m
}

# ✅ 根据架构推导 Homebrew 默认安装路径
get_brew_bin_by_arch() {
  local arch="$1"

  if [[ "$arch" == "arm64" ]]; then
    echo "/opt/homebrew/bin/brew"
  else
    echo "/usr/local/bin/brew"
  fi
}

# ✅ 根据当前 shell 推导 profile 文件
get_shell_profile_file() {
  local shell_path="${SHELL##*/}"

  case "$shell_path" in
    zsh)  echo "$HOME/.zprofile" ;;
    bash) echo "$HOME/.bash_profile" ;;
    *)    echo "$HOME/.profile" ;;
  esac
}

# 兼容既有调用，仅激活当前脚本环境，不写入任何 Shell profile。
inject_shellenv_block() {
  local shellenv="${2:-}"
  if [[ -z "$shellenv" ]]; then
    error_echo "缺少 Homebrew 当前进程环境。"
    return 1
  fi
  eval "$shellenv" || return 1
  rehash
  success_echo "Homebrew 环境仅在当前进程生效，未修改 Shell profile。"
}
# 普通安装和更新由终端逐项选择，输入结束立即取消后续写入。
report_ask_to_run() {
  if [[ ! -t 0 || "${JOBS_POD_INSTALL_INTERACTION:-interactive}" != interactive ]]; then
    note_echo "当前没有可交互授权，已停止本次报告任务。"
    exit 0
  fi
  jobs_prompt_output print -r -- "$1（直接回车跳过；任意非空输入后回车执行）："
  if ! read_config_line --stay; then
    note_echo "输入结束，已取消本次报告任务。"
    exit 0
  fi
  [[ -n "$REPLY" ]]
}
# 保留业务命令与日志写入的真实退出码。
report_run_logged() {
  local -a results
  "$@" 2>&1 | /usr/bin/tee -a "$LOG_FILE"
  results=( "${pipestatus[@]}" )
  if (( results[1] != 0 )); then
    return "${results[1]}"
  fi
  return "${results[2]}"
}
# >>> Jobs Homebrew network >>>
# Homebrew 网络预检与单次执行；由宿主在用户确认维护后调用，不写持久网络配置。
typeset -g JOBS_BREW_NETWORK_READY=0
typeset -g JOBS_BREW_NETWORK_STATUS=1
typeset -g JOBS_BREW_NETWORK_PROXY=""
typeset -g JOBS_BREW_NETWORK_NO_PROXY=""
typeset -g JOBS_BREW_NETWORK_SYSTEM_EXCEPTIONS=""
typeset -g JOBS_BREW_NETWORK_GIT_REPOSITORY=""
typeset -ga JOBS_BREW_NETWORK_PROBE_URLS=()
typeset -ga JOBS_BREW_NETWORK_PROBE_GIT_URLS=()
typeset -ga JOBS_BREW_NETWORK_GIT_SOURCE_URLS=()
# 提取无凭据的 HTTP 站点根地址；SSH、本地及未知协议不套用 HTTP 选路。
jobs_brew_probe_url_root() {
  local value="$1" scheme="" authority=""
  case "$value" in
    http://*|https://*) ;;
    *) return 1 ;;
  esac
  [[ "$value" != *[[:space:][:cntrl:]]* ]] || return 1
  scheme="${value%%://*}"
  authority="${${value#*://}%%/*}"
  authority="${authority##*@}"
  [[ -n "$authority" && "$authority" != *[\?\#]* ]] || return 1
  print -r -- "${scheme}://${authority}/"
}
# 使用调用方传入的实际来源；未传入时读取本机 Brew origin 与 API 配置。
jobs_brew_collect_probe_urls() {
  local origin="${HOMEBREW_BREW_GIT_REMOTE:-}" repository="" value="" root="" source_index=0
  local -a sources=() kinds=()
  JOBS_BREW_NETWORK_PROBE_URLS=()
  JOBS_BREW_NETWORK_PROBE_GIT_URLS=()
  JOBS_BREW_NETWORK_GIT_SOURCE_URLS=()
  if [[ -n "${JOBS_HOMEBREW_BIN:-}" ]]; then
    repository="$("$JOBS_HOMEBREW_BIN" --repository 2>/dev/null)"
    [[ -n "$repository" && -d "$repository" ]] && JOBS_BREW_NETWORK_GIT_REPOSITORY="$repository"
  fi
  if (( ${+parameters[JOBS_BREW_NETWORK_SOURCE_URLS]} )); then
    sources=("${JOBS_BREW_NETWORK_SOURCE_URLS[@]}")
    if (( ${+parameters[JOBS_BREW_NETWORK_SOURCE_KINDS]} )); then
      kinds=("${JOBS_BREW_NETWORK_SOURCE_KINDS[@]}")
    else
      kinds=(git)
    fi
  else
    if [[ -z "$origin" && -n "${JOBS_HOMEBREW_BIN:-}" ]]; then
      if [[ -n "$repository" && -d "$repository" ]]; then
        origin="$(/usr/bin/git -C "$repository" remote get-url origin 2>/dev/null)"
      fi
    fi
    sources=("${origin:-https://github.com/Homebrew/brew.git}")
    kinds=(git)
    if [[ "${HOMEBREW_NO_INSTALL_FROM_API:-0}" != 1 ]]; then
      sources+=("${HOMEBREW_API_DOMAIN:-https://formulae.brew.sh/api}")
      kinds+=(http)
    fi
  fi
  for value in "${sources[@]}"; do
    source_index=$((source_index + 1))
    root="$(jobs_brew_probe_url_root "$value")" || continue
    JOBS_BREW_NETWORK_PROBE_URLS+=("$root")
    if [[ "${kinds[$source_index]:-http}" == git ]]; then
      JOBS_BREW_NETWORK_PROBE_GIT_URLS+=("$value")
      JOBS_BREW_NETWORK_GIT_SOURCE_URLS+=("$value")
    else
      JOBS_BREW_NETWORK_PROBE_GIT_URLS+=("")
    fi
  done
}
# 任何显式代理变量（包括空字符串）均由调用方决定，不用系统代理覆盖。
jobs_brew_proxy_environment_is_explicit() {
  local variable=""
  for variable in http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY; do
    (( ${+parameters[$variable]} )) && return 0
  done
  return 1
}
# 在实际 Brew 仓库读取生效代理，避免受调用目录的无关仓库配置影响。
jobs_brew_git_proxy_value() {
  /usr/bin/git -C "${JOBS_BREW_NETWORK_GIT_REPOSITORY:-/}" config --get-urlmatch http.proxy "$1"
}
# 保留实际目标上已经生效的 Git 代理，包含显式配置的空代理。
jobs_brew_git_proxy_is_explicit() {
  local target=""
  for target in "${JOBS_BREW_NETWORK_GIT_SOURCE_URLS[@]}"; do
    jobs_brew_git_proxy_value "$target" >/dev/null 2>&1 && return 0
  done
  return 1
}
# 仅读取已经启用的系统代理；此函数单独保留，便于隔离测试替换。
jobs_brew_system_proxy_snapshot() {
  /usr/sbin/scutil --proxy
}
# 解析根层手工代理开关，不执行 PAC、不扫描端口、不推测代理地址。
jobs_brew_system_proxy_rows() {
  /usr/bin/awk '
    {
      if (depth<=1 && $1 ~ /^(HTTPSEnable|HTTPSProxy|HTTPSPort|HTTPEnable|HTTPProxy|HTTPPort|SOCKSEnable|SOCKSProxy|SOCKSPort)$/) {
        key=$1; value=$0; sub(/^[^:]*:[[:space:]]*/, "", value); sub(/[[:space:]]*$/, "", value); values[key]=value
      }
      depth+=gsub(/\{/, "{")-gsub(/\}/, "}")
    }
    END {
      split("HTTPS HTTP SOCKS", kinds, " ")
      for (i=1;i<=3;i++) {
        kind=kinds[i]
        if (values[kind "Enable"]=="1") printf "%s\t%s\t%s\n", kind, values[kind "Proxy"], values[kind "Port"]
      }
    }'
}
# 按完整系统通配规则逐项检查本次来源，无法精确判断的 IPv6 CIDR 保守旁路。
jobs_brew_sources_match_bypass_rule() {
  emulate -L zsh
  local rule="${1:l}" target="" authority="" host=""
  for target in "${JOBS_BREW_NETWORK_PROBE_URLS[@]}"; do
    authority="${${target#*://}%%/*}"
    if [[ "$authority" == \[* ]]; then
      host="${${authority%%\]*}#\[}"
    else
      host="${authority%%:*}"
    fi
    host="${host:l}"
    if [[ "$rule" == '<local>' ]]; then
      [[ "$host" != *[.:]* ]] && return 0
    elif [[ "$rule" == *:*/* && "$host" == *:* ]]; then
      return 0
    elif [[ "$host" == ${~rule} ]]; then
      return 0
    fi
  done
  return 1
}
# 合并可表达的系统旁路；复杂规则只对本次来源检查，不冒充全系统等价重放。
jobs_brew_collect_system_bypass() {
  local snapshot="$1" rows="" rule="" normalized="" combined="${no_proxy:-}" complex_checked=0
  [[ -z "${NO_PROXY:-}" ]] || combined="${combined:+${combined},}${NO_PROXY}"
  if print -r -- "$snapshot" | /usr/bin/grep -Eq '^[[:space:]]*ExcludeSimpleHostnames[[:space:]]*:[[:space:]]*1[[:space:]]*$'; then
    if jobs_brew_sources_match_bypass_rule '<local>'; then
      jobs_brew_note "本次来源命中系统简单主机旁路；保留当前链路，不自动注入代理。"
      return 1
    fi
    complex_checked=1
  fi
  rows="$(print -r -- "$snapshot" | /usr/bin/awk '
    /ExceptionsList[[:space:]]*:[[:space:]]*<array>/ { inside=1; next }
    inside && /^[[:space:]]*}/ { inside=0 }
    inside && /^[[:space:]]*[0-9]+[[:space:]]*:/ {
      sub(/^[^:]*:[[:space:]]*/, ""); count=split($0,rules,",")
      for (i=1;i<=count;i++) { gsub(/^[[:space:]]+|[[:space:]]+$/,"",rules[i]); print rules[i] }
    }
  ')"
  JOBS_BREW_NETWORK_SYSTEM_EXCEPTIONS="$rows"
  while IFS= read -r rule; do
    [[ -n "$rule" ]] || continue
    normalized="$rule"
    [[ "$normalized" == \*.* ]] && normalized="${normalized#\*}"
    if [[ "$normalized" =~ '^[0-9]{1,3}(\.[0-9]{1,3}){0,2}\.\*$' ]]; then
      normalized="$(print -r -- "${normalized%.\*}" | /usr/bin/awk -F . '
        {
          for (i=1;i<=NF;i++) if ($i>255) exit 1
          printf "%d.%d.%d.%d/%d",$1,$2,$3,0,NF*8
        }')" || normalized=""
    fi
    if [[ "$normalized" =~ '^([0-9]{1,3}\.){0,3}[0-9]{1,3}/[0-9]{1,2}$' ]]; then
      normalized="$(print -r -- "$normalized" | /usr/bin/awk -F / '
        {
          if ($2>32) exit 1
          count=split($1,octets,".")
          for (i=1;i<=count;i++) if (octets[i]>255) exit 1
          printf "%d.%d.%d.%d/%d",octets[1],octets[2],octets[3],octets[4],$2
        }')" || normalized=""
    fi
    if [[ "$normalized" == */* && ! "$normalized" =~ '^([0-9]{1,3}\.){3}[0-9]{1,3}/[0-9]{1,2}$' ]]; then
      normalized=""
    fi
    if [[ -z "$normalized" || ( "$normalized" != '*' && ! "$normalized" =~ '^([A-Za-z0-9._:/-]+|\[[0-9A-Fa-f:]+\])$' ) ]]; then
      if jobs_brew_sources_match_bypass_rule "$rule"; then
        jobs_brew_note "本次来源命中不能忠实转换的系统旁路规则；保留当前链路，不自动注入代理。"
        return 1
      fi
      complex_checked=1
      continue
    fi
    combined="${combined:+${combined},}${normalized}"
  done <<< "$rows"
  if (( complex_checked == 1 )); then
    jobs_brew_note "系统复杂旁路已按本次来源检查；后续下载地址不在预检保证内，未将其改写为其它匹配规则。"
  fi
  JOBS_BREW_NETWORK_NO_PROXY="$combined"
  return 0
}
# 仅以短 HEAD 请求检查连接与 TLS；不携带 Git 凭据，不代表安装一定成功。
jobs_brew_probe_route() {
  local proxy="$1" target="$2" code="" result=0 git_proxy="" git_source="${3:-}" source_index=0
  local connect_timeout="${JOBS_BREW_NETWORK_CONNECT_TIMEOUT:-2}"
  local probe_timeout="${JOBS_BREW_NETWORK_PROBE_TIMEOUT:-4}"
  local -a command=(/usr/bin/curl --disable --silent --head --output /dev/null --write-out '%{http_code}' --proto '=http,https')
  [[ "$connect_timeout" =~ '^[0-9]{1,2}$' ]] && (( 10#$connect_timeout >= 1 && 10#$connect_timeout <= 30 )) || connect_timeout=2
  [[ "$probe_timeout" =~ '^[0-9]{1,2}$' ]] && (( 10#$probe_timeout >= 1 && 10#$probe_timeout <= 60 )) || probe_timeout=4
  command+=(--connect-timeout "$connect_timeout" --max-time "$probe_timeout")
  if [[ -n "$proxy" ]]; then
    code="$(no_proxy="$JOBS_BREW_NETWORK_NO_PROXY" NO_PROXY="$JOBS_BREW_NETWORK_NO_PROXY" "${command[@]}" --proxy "$proxy" "$target" 2>/dev/null)" || result=$?
  else
    if (( $# < 3 )); then
      source_index=${JOBS_BREW_NETWORK_PROBE_URLS[(Ie)$target]}
      if (( source_index > 0 )); then
        git_source="${JOBS_BREW_NETWORK_PROBE_GIT_URLS[$source_index]:-}"
      else
        git_source="$target"
      fi
    fi
    if [[ -n "$git_source" ]] && git_proxy="$(jobs_brew_git_proxy_value "$git_source" 2>/dev/null)"; then
      command+=(--proxy "$git_proxy")
    fi
    code="$("${command[@]}" "$target" 2>/dev/null)" || result=$?
  fi
  case "$result" in 129|130|143) return "$result" ;; esac
  (( result == 0 )) && [[ "$code" =~ '^[1-5][0-9][0-9]$' && "$code" != 407 ]]
}
# 所有本次实际 HTTP 来源都通过才接受候选；每个候选最多探测一次。
jobs_brew_probe_all_sources() {
  local proxy="$1" target="" source_index=0
  for target in "${JOBS_BREW_NETWORK_PROBE_URLS[@]}"; do
    source_index=$((source_index + 1))
    jobs_brew_probe_route "$proxy" "$target" "${JOBS_BREW_NETWORK_PROBE_GIT_URLS[$source_index]:-}" || return $?
  done
  return 0
}
# HEAD 仅用于挑选系统代理，不能用某个官方主机的结果阻断已授权的镜像测速。
jobs_brew_prepare_network() {
  local snapshot="" rows="" kind="" host="" port="" scheme="" proxy=""
  local -a candidates=()
  if [[ "$JOBS_BREW_NETWORK_READY" == 1 ]]; then
    return "$JOBS_BREW_NETWORK_STATUS"
  fi
  JOBS_BREW_NETWORK_READY=1
  JOBS_BREW_NETWORK_STATUS=1
  JOBS_BREW_NETWORK_PROXY=""
  jobs_brew_collect_probe_urls
  if (( ${#JOBS_BREW_NETWORK_PROBE_URLS} == 0 )); then
    jobs_brew_note "本次来源无需 HTTP 预检；保留既有协议与配置，仅执行一次维护命令。"
    JOBS_BREW_NETWORK_STATUS=0
    return 0
  fi
  local probe_source=""
  for probe_source in "${JOBS_BREW_NETWORK_PROBE_URLS[@]}"; do
    jobs_brew_note "系统代理候选的预检来源：${probe_source}（无凭据 HEAD，仅验证连接与 TLS）。"
  done
  if jobs_brew_proxy_environment_is_explicit || jobs_brew_git_proxy_is_explicit; then
    jobs_brew_note "保留显式代理或 Git 代理配置（包含显式空值），通过既有链路检查实际下载源。"
    JOBS_BREW_NETWORK_STATUS=0
    return 0
  fi
  snapshot="$(jobs_brew_system_proxy_snapshot 2>/dev/null)"
  if [[ -n "$snapshot" ]] && jobs_brew_collect_system_bypass "$snapshot"; then
    rows="$(print -r -- "$snapshot" | jobs_brew_system_proxy_rows)"
    while IFS=$'\t' read -r kind host port; do
      [[ -n "$kind" && "$port" =~ '^[0-9]{1,5}$' ]] || continue
      (( 10#$port >= 1 && 10#$port <= 65535 )) || continue
      [[ "$host" =~ '^([A-Za-z0-9_.-]+|[0-9A-Fa-f:]+|\[[0-9A-Fa-f:]+\])$' ]] || continue
      [[ "$host" == *:* && "$host" != \[*\] ]] && host="[$host]"
      scheme=http
      [[ "$kind" == SOCKS ]] && scheme=socks5h
      proxy="${scheme}://${host}:${port}"
      (( ${candidates[(Ie)$proxy]} )) && continue
      candidates+=("$proxy")
      if jobs_brew_probe_all_sources "$proxy"; then
        JOBS_BREW_NETWORK_PROXY="$proxy"
        JOBS_BREW_NETWORK_STATUS=0
        jobs_brew_note "已验证系统 ${kind} 代理；仅本次 Homebrew 及其子进程临时使用，退出即撤回，父环境及系统配置不变。"
        return 0
      else
        JOBS_BREW_NETWORK_STATUS=$?
        case "$JOBS_BREW_NETWORK_STATUS" in 129|130|143) return "$JOBS_BREW_NETWORK_STATUS" ;; esac
      fi
    done <<< "$rows"
  fi
  jobs_brew_note "系统代理未选中，沿用当前网络检查实际下载源，保留旁路与 TLS 校验。"
  JOBS_BREW_NETWORK_STATUS=0
  return 0
}
# 仅在目标子进程注入选定路由；保留原退出码，业务失败不自动重放。
jobs_brew_run_network() {
  jobs_brew_prepare_network || return $?
  (
    if [[ -n "$JOBS_BREW_NETWORK_PROXY" ]]; then
      local count="${GIT_CONFIG_COUNT:-0}" variable=""
      if [[ ! "$count" =~ '^[0-9]{1,6}$' ]]; then
        jobs_brew_note "GIT_CONFIG_COUNT 无效，未覆盖既有 Git 环境；本次未执行维护。"
        return 1
      fi
      count="$((10#$count))"
      for variable in http_proxy https_proxy all_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY; do
        export "$variable=$JOBS_BREW_NETWORK_PROXY"
      done
      export no_proxy="$JOBS_BREW_NETWORK_NO_PROXY" NO_PROXY="$JOBS_BREW_NETWORK_NO_PROXY"
      export "GIT_CONFIG_KEY_${count}=http.proxy" "GIT_CONFIG_VALUE_${count}=$JOBS_BREW_NETWORK_PROXY"
      export GIT_CONFIG_COUNT="$((count + 1))"
    fi
    case "${1:t}/${2:-}" in
      brew/update|brew/install|brew/reinstall|brew/upgrade|brew/fetch) jobs_brew_via_route "$@" ;;
      *) "$@" ;;
    esac
  )
}
# <<< Jobs Homebrew network <<<
# 确认后准备网络，在日志管道外缓存选路，避免子进程丢失准备结果。
report_brew_run_network() {
  jobs_brew_prepare_network || return $?
  report_run_logged jobs_brew_run_network "$@"
}
# 输出安装诊断，避免混入返回的命令路径。
jobs_brew_note() {
  log "ℹ $*" >&2
}
# 验证候选能够执行；共享安装只读不代表未安装。
jobs_brew_candidate_ok() {
  local candidate="$1" prefix
  [[ -n "$candidate" && -x "$candidate" ]] || return 1
  HOMEBREW_NO_AUTO_UPDATE=1 "$candidate" --version >/dev/null 2>&1 || return 1
  prefix="$("$candidate" --prefix 2>/dev/null)" || return 1
  [[ "$prefix" == /* && -d "$prefix" ]]
}
# 发现既有健康安装，不以目录可写性决定是否重新安装。
jobs_brew_find() {
  local candidate
  local -a candidates
  candidates=("${JOBS_HOMEBREW_BIN:-}" "$(command -v brew 2>/dev/null)" /opt/homebrew/bin/brew /usr/local/bin/brew
    "${JOBS_HOMEBREW_INSTALL_PREFIX:-$HOME/.local/homebrew}/bin/brew" "$HOME/.homebrew/bin/brew")
  for candidate in "${candidates[@]}"; do
    if jobs_brew_candidate_ok "$candidate"; then
      print -r -- "$candidate"
      return 0
    fi
  done
  return 1
}
# 计算官方系统目录；实际支持范围和授权交由官方安装器处理。
jobs_brew_system_prefix() {
  case "$(/usr/bin/uname -m)" in
    arm64) print -r -- /opt/homebrew ;;
    *) print -r -- /usr/local ;;
  esac
}
# 缺失时强提示选择安装路径；YES 只表示选择系统目录，不验证密码或权限。
jobs_brew_choose_installation() {
  local answer="" system_prefix="$(jobs_brew_system_prefix)"
  if [[ ! -t 0 || ! -t 2 || "${IS_SOURCETREE_RUNTIME:-0}" == 1 ]]; then
    jobs_brew_note "缺少 Homebrew，需要人工选择安装路径；请在可交互终端重新运行，未执行安装。"
    return 1
  fi
  print -u2 -r -- "⚠ Homebrew 尚未就绪，必须先选择安装路径："
  jobs_prompt_output print -u2 -r -- "1、输入精确大写 YES：选择系统标准目录 $system_prefix（Apple Silicon：/opt/homebrew；Intel：/usr/local）。"
  print -u2 -r -- "   这表示你准备向系统目录安装；官方安装器可能随后要求管理员密码，并自行验证权限。"
  jobs_prompt_output print -r -- "2、其它输入或直接回车：选择用户目录 ${JOBS_HOMEBREW_INSTALL_PREFIX:-$HOME/.local/homebrew}，不使用 sudo；有管理员权限也可选此路径。" >&2
  print -u2 -r -- "本步骤只选择路径，不收集或验证密码；选定路径失败就停止，不自动切换。按 Ctrl+C 取消整个任务。"
  jobs_prompt_output print -u2 -r -- "➤ 安装路径选择（← 返回上一页配置）："
  local input_result=0
  read_config_line || input_result=$?
  (( input_result != 10 )) || return 10
  if (( input_result != 0 )); then
    jobs_brew_note "输入已取消或结束，停止本次报告任务。"
    exit 0
  fi
  answer="$REPLY"
  if [[ "$answer" == YES ]]; then
    typeset -g JOBS_HOMEBREW_INSTALL_MODE=system
    jobs_brew_note "已选择系统安装目录：$system_prefix"
  else
    typeset -g JOBS_HOMEBREW_INSTALL_MODE=user
    jobs_brew_note "已选择用户安装目录：${JOBS_HOMEBREW_INSTALL_PREFIX:-$HOME/.local/homebrew}"
  fi
}
# 将官方系统安装器下载到临时文件后执行，失败不自动改装到用户目录。
jobs_brew_install_system() {
  local JOBS_BREW_NETWORK_READY=0
  local -a JOBS_BREW_NETWORK_SOURCE_URLS=(
    https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh
    "${HOMEBREW_BREW_GIT_REMOTE:-https://github.com/Homebrew/brew.git}"
    "${HOMEBREW_API_DOMAIN:-https://formulae.brew.sh/api}"
  )
  local -a JOBS_BREW_NETWORK_SOURCE_KINDS=(http git http)
  local installer system_prefix="$(jobs_brew_system_prefix)" installer_result=0
  if ! command -v curl >/dev/null 2>&1; then
    jobs_brew_note "缺少 curl，无法获取官方安装器。"
    return 1
  fi
  jobs_brew_prepare_network || return $?
  installer="$(mktemp "${TMPDIR:-/tmp}/jobs-homebrew-install.XXXXXX")" || return 1
  if jobs_brew_run_network jobs_brew_installer > "$installer" || {
    installer_result=$?
    case "$installer_result" in 65|129|130|143) /bin/rm -f -- "$installer"; return "$installer_result" ;; esac
    installer_result=0
    report_brew_run_network curl -q -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 10 --max-time 30 --speed-limit 8192 --speed-time 6 https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$installer"
  }; then
    report_brew_run_network /bin/bash "$installer" || installer_result=$?
  else
    installer_result=1
  fi
  rm -- "$installer"
  if (( installer_result != 0 )); then
    jobs_brew_note "系统目录安装失败（退出码 $installer_result）；停止，不自动切换安装路径。"
    return 1
  fi
  typeset -g JOBS_HOMEBREW_BIN="$system_prefix/bin/brew"
  if ! jobs_brew_candidate_ok "$JOBS_HOMEBREW_BIN"; then
    jobs_brew_note "官方安装器结束后未找到健康 Homebrew：$JOBS_HOMEBREW_BIN"
    return 1
  fi
}
# 克隆官方稳定版本到用户目录；不覆盖非空目录，不调用 sudo。
jobs_brew_install_user() {
  local JOBS_BREW_NETWORK_READY=0
  local -a JOBS_BREW_NETWORK_SOURCE_URLS=(
    https://api.github.com/repos/Homebrew/brew/releases/latest
    https://github.com/Homebrew/brew.git
  )
  local -a JOBS_BREW_NETWORK_SOURCE_KINDS=(http git)
  local prefix="${JOBS_HOMEBREW_INSTALL_PREFIX:-$HOME/.local/homebrew}" stage release_tag git_bin
  [[ "$prefix" == /* && "$prefix" != / && "$prefix" != *[[:space:]:]* ]] || {
    jobs_brew_note "Homebrew 用户前缀须为不含空白或冒号的绝对目录：$prefix"
    return 1
  }
  if [[ -L "$prefix" || ( -e "$prefix" && ! -d "$prefix" ) || ( -d "$prefix" && -n "$(ls -A "$prefix" 2>/dev/null)" ) ]]; then
    jobs_brew_note "用户安装目标非空或不是普通目录，不覆盖：$prefix"
    return 1
  fi
  git_bin="$(command -v git 2>/dev/null)"
  if [[ -z "$git_bin" ]] || ! "$git_bin" --version >/dev/null 2>&1; then
    jobs_brew_note "用户目录安装需要可用 Git；请先准备 Git / Command Line Tools。"
    return 1
  fi
  if ! command -v curl >/dev/null 2>&1; then
    jobs_brew_note "缺少 curl，无法获取官方稳定版本。"
    return 1
  fi
  export HOMEBREW_NO_SUDO=1
  mkdir -p "${prefix:h}" || return 1
  stage="$(mktemp -d "${prefix:h}/.jobs-homebrew.XXXXXX")" || return 1
  if ! report_brew_run_network curl -fsSL --connect-timeout 10 --max-time 60 https://api.github.com/repos/Homebrew/brew/releases/latest -o "$stage/release.json"; then
    rm -r -- "$stage"
    jobs_brew_note "获取官方稳定版本失败，停止安装。"
    return 1
  fi
  release_tag="$(/usr/bin/plutil -extract tag_name raw -o - "$stage/release.json" 2>/dev/null)"
  if [[ ! "$release_tag" =~ '^[0-9]+\.[0-9]+\.[0-9]+$' ]] ||
     ! GIT_TERMINAL_PROMPT=0 report_brew_run_network "$git_bin" -c http.lowSpeedLimit=1 -c http.lowSpeedTime=60 clone --depth 1 --branch "$release_tag" --single-branch https://github.com/Homebrew/brew.git "$stage/brew" ||
     ! "$git_bin" -C "$stage/brew" checkout -b stable ||
     ! "$git_bin" -C "$stage/brew" config remote.origin.fetch '+refs/heads/*:refs/remotes/origin/*' ||
     ! mkdir -p "$stage/brew/Cellar" "$stage/brew/Caskroom" "$stage/brew/etc" "$stage/brew/var"; then
    rm -r -- "$stage"
    jobs_brew_note "Homebrew 用户目录初始化失败，停止安装。"
    return 1
  fi
  # 空目录也只在下载成功后移除，避免提前改动用户的目标目录。
  if [[ -d "$prefix" ]] && ! rmdir -- "$prefix"; then
    rm -r -- "$stage"
    return 1
  fi
  if ! mv "$stage/brew" "$prefix"; then
    rm -r -- "$stage"
    return 1
  fi
  rm -r -- "$stage"
  typeset -g JOBS_HOMEBREW_BIN="$prefix/bin/brew"
  if ! jobs_brew_candidate_ok "$JOBS_HOMEBREW_BIN"; then
    jobs_brew_note "用户目录安装后复检失败：$prefix"
    return 1
  fi
}
# 仅激活当前子进程，不持久化用户 Shell 或其它全局配置。
jobs_brew_activate() {
  local brew_env
  brew_env="$("$JOBS_HOMEBREW_BIN" shellenv)" || return 1
  eval "$brew_env" || return 1
  typeset -g JOBS_HOMEBREW_PREFIX="$("$JOBS_HOMEBREW_BIN" --prefix)"
  [[ "$JOBS_HOMEBREW_PREFIX" == /* && -d "$JOBS_HOMEBREW_PREFIX" ]] || return 1
  export PATH="$JOBS_HOMEBREW_PREFIX/bin:$JOBS_HOMEBREW_PREFIX/sbin:$PATH"
  rehash
  HOMEBREW_NO_AUTO_UPDATE=1 "$JOBS_HOMEBREW_BIN" config >/dev/null || return 1
}
# >>> Jobs Homebrew keg link repair >>>
# 等待可见的 Homebrew 锁持有者退出，实际写入仍由 Homebrew 自身加锁。
jobs_brew_wait_for_keg_repair() {
  local lock_dir="$1/var/homebrew/locks" log_status="$2" owners="" attempt=0 lsof_status=0
  local -a lock_files=()
  [[ -d "$lock_dir" ]] || return 0
  for attempt in {1..10}; do
    # 下载缓存锁不护卫已安装公式，公式、cask 和更新锁才参与等待。
    lock_files=( "$lock_dir/"*.formula.lock(.N) "$lock_dir/"*.cask.lock(.N) "$lock_dir"/update(.N) )
    (( ${#lock_files} > 0 )) || return 0
    lsof_status=0
    owners="$(/usr/sbin/lsof -t -- "${lock_files[@]}" 2>&1)" || lsof_status=$?
    # 只有部分文件被打开时，lsof 仍可能返回 1 并列出 PID。
    if (( lsof_status > 1 )) || [[ -n "$owners" && "${owners//$'\n'/}" != <-> ]]; then
      "$log_status" '⚠ 无法核实 Homebrew 锁持有者，停止定向修复。'
      return 1
    fi
    [[ -n "$owners" ]] || return 0
    (( attempt != 1 )) || "$log_status" 'ℹ 正等待正在运行的 Homebrew 操作释放锁。'
    /bin/sleep 1
  done
  "$log_status" '⚠ Homebrew 仍有操作持锁，本次未执行定向修复。'
  return 1
}
# 只识别指向本公式下一个缺失版本目录的 Homebrew 正式记录。
jobs_brew_missing_keg_target() {
  local link="$1" rack="$2" target=""
  [[ -L "$link" && ! -d "$link" ]] || return 0
  target="$(/usr/bin/readlink "$link")" || return 1
  [[ "$target" == /* ]] || target="${link:h}/$target"
  target="${target:a}"
  [[ ! -L "$rack" && "${target:h}" == "$rack" && ! -e "$target" && ! -L "$target" ]] || return 1
  print -r -- "$target"
}
# 在已确认的维护范围内，使用 Homebrew 重装和核验精确的缺失版本。
jobs_brew_preflight_keg_links() {
  local brew_bin="$1" log_status="$2" run_brew="$3" scope="$4"
  local prefix="" cellar="" dependencies="" link="" formula="" rack=""
  local opt_record="" linked_record="" opt_target="" linked_target="" opt_check="" linked_check=""
  local metadata="" name="" stable="" revision="" package_version="" keg="" existing=""
  local -aU candidates=()
  local -a expected_formulae=() installed_versions=()
  prefix="$("$brew_bin" --prefix)" && cellar="$("$brew_bin" --cellar)" &&
    [[ "$prefix" == /* && -d "$prefix" && "$cellar" == /* && -d "$cellar" ]] || {
      "$log_status" '⚠ 无法确认 Homebrew 的 prefix 与 Cellar，停止维护。'
      return 1
    }
  prefix="${prefix:a}"
  cellar="${cellar:a}"
  for link in "$prefix/opt/"*(@N) "$prefix/var/homebrew/linked/"*(@N); do
    [[ -d "$link" ]] || candidates+=( "${link:t}" )
  done
  (( ${#candidates} > 0 )) || return 0
  if [[ "$scope" != --all ]]; then
    dependencies="$(HOMEBREW_NO_AUTO_UPDATE=1 "$brew_bin" deps --formula "$scope")" || {
      "$log_status" "⚠ 无法核对 $scope 的 Homebrew 公式依赖，停止定向维护。"
      return 1
    }
    expected_formulae=( "$scope" "${(@f)dependencies}" )
  fi
  for formula in "${candidates[@]}"; do
    [[ "$scope" == --all || "${expected_formulae[(Ie)$formula]}" != 0 ]] || continue
    [[ "$formula" =~ '^[a-z0-9][a-z0-9+_.@-]*$' ]] || {
      "$log_status" "⚠ Homebrew 记录名称异常，停止定向修复：${(qq)formula}"
      return 1
    }
    jobs_brew_wait_for_keg_repair "$prefix" "$log_status" || return 1
    rack="$cellar/$formula"
    opt_record="$prefix/opt/$formula"
    linked_record="$prefix/var/homebrew/linked/$formula"
    if ! opt_target="$(jobs_brew_missing_keg_target "$opt_record" "$rack")" ||
       ! linked_target="$(jobs_brew_missing_keg_target "$linked_record" "$rack")" ||
       [[ -n "$linked_target" && "$opt_target" != "$linked_target" ]]; then
      "$log_status" "⚠ $formula 的 Homebrew 记录不一致，保留现场并停止维护。"
      return 1
    fi
    [[ -n "$opt_target" ]] || continue
    if [[ -e "$linked_record" ]]; then
      "$log_status" "⚠ $formula 的公开链接仍指向现有安装，保留该版本并停止定向修复。"
      return 1
    fi
    "$log_status" "⚠ Homebrew 活动版本目录缺失：$opt_record → $opt_target"
    if ! metadata="$(HOMEBREW_NO_AUTO_UPDATE=1 "$brew_bin" info --json=v2 --formula "$formula")" ||
       ! name="$(/usr/bin/plutil -extract formulae.0.name raw -expect string -o - - <<< "$metadata" 2>/dev/null)" ||
       ! stable="$(/usr/bin/plutil -extract formulae.0.versions.stable raw -expect string -o - - <<< "$metadata" 2>/dev/null)" ||
       ! revision="$(/usr/bin/plutil -extract formulae.0.revision raw -expect integer -o - - <<< "$metadata" 2>/dev/null)" ||
       [[ "$name" != "$formula" || -z "$stable" || "$revision" != <-> ]]; then
      "$log_status" "⚠ 无法核对 $formula 的官方稳定版本，保留安装记录。"
      return 1
    fi
    package_version="$stable"
    [[ "$revision" == 0 ]] || package_version="${stable}_$revision"
    if [[ "$opt_target" != "$rack/$package_version" ]]; then
      "$log_status" "⚠ $formula 缺失的是 ${opt_target:t}，Homebrew 当前提供 $package_version，保留安装记录。"
      return 1
    fi
    if ! opt_check="$(jobs_brew_missing_keg_target "$opt_record" "$rack")" ||
       ! linked_check="$(jobs_brew_missing_keg_target "$linked_record" "$rack")" ||
       [[ "$opt_check" != "$opt_target" || "$linked_check" != "$linked_target" || -e "$linked_record" ]]; then
      "$log_status" "⚠ $formula 的安装记录在检查期间已变化，请重新运行维护。"
      return 1
    fi
    installed_versions=()
    for keg in "$rack/"*(/N); do
      [[ ! -L "$keg" && -f "$keg/INSTALL_RECEIPT.json" ]] || continue
      installed_versions+=( "${keg:t}" )
    done
    existing="${(j:, :)installed_versions}"
    "$log_status" "ℹ 来源：当前 Homebrew 的 $formula 公式，定向重装 $package_version 至 $opt_target。现有安装：${existing:-无有效安装记录}。"
    HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_INSTALLED_DEPENDENTS_CHECK=1 \
      "$run_brew" "$brew_bin" reinstall --formula "$formula" || return $?
    if [[ ! -f "$opt_target/INSTALL_RECEIPT.json" || ! -L "$opt_record" || ! -d "$opt_record" ||
          "${opt_record:A}" != "${opt_target:A}" ||
          ( -n "$linked_target" && ( ! -L "$linked_record" || ! -d "$linked_record" ||
                                     "${linked_record:A}" != "${opt_target:A}" ) ) ]]; then
      "$log_status" "⚠ $formula 重装后活动版本或链接未通过核验，停止维护。"
      return 1
    fi
    "$log_status" "✔ Homebrew 活动版本已恢复：$formula $package_version"
  done
}
# <<< Jobs Homebrew keg link repair <<<
# Homebrew 先验证现有安装，缺失时由用户选择安装及系统 / 用户路径。
install_homebrew() {
  local installed_now=0
  info_echo "开始 Homebrew 自检，环境只作用于当前脚本及子进程。"
  if ! JOBS_HOMEBREW_BIN="$(jobs_brew_find)"; then
    while true; do
      if ! report_ask_to_run "未发现健康 Homebrew，是否安装"; then
        note_echo "已跳过 Homebrew 安装，仍可生成 Markdown 和 HTML。"
        return 2
      fi
      note_echo "来源：https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh；用户目录来源：https://github.com/Homebrew/brew.git"
      local choose_result=0
      jobs_brew_choose_installation || choose_result=$?
      (( choose_result != 10 )) || continue
      (( choose_result == 0 )) || return "$choose_result"
      break
    done
    case "$JOBS_HOMEBREW_INSTALL_MODE" in
      system)
        jobs_brew_install_system || return 1
        ;;
      user)
        jobs_brew_install_user || return 1
        ;;
      *)
        error_echo "Homebrew 安装路径选择无效。"
        return 1
        ;;
    esac
    installed_now=1
  fi
  jobs_brew_activate || return 1
  report_run_logged "$JOBS_HOMEBREW_BIN" --version || return 1
  success_echo "Homebrew 可用：$JOBS_HOMEBREW_BIN；未修改 Shell profile。"
  if (( installed_now == 1 )); then
    return 0
  fi
  if ! report_ask_to_run "是否执行 Homebrew update、全局 upgrade、cleanup 和 doctor"; then
    note_echo "已跳过 Homebrew 更新，仅完成可用性检查。"
    return 0
  fi
  report_brew_run_network "$JOBS_HOMEBREW_BIN" update || return $?
  HOMEBREW_NO_AUTO_UPDATE=1 report_brew_run_network "$JOBS_HOMEBREW_BIN" upgrade || return $?
  report_run_logged "$JOBS_HOMEBREW_BIN" cleanup || return 1
  if ! report_run_logged "$JOBS_HOMEBREW_BIN" doctor; then
    warn_echo "Homebrew doctor 有诊断提示，后续仍按 Graphviz 真实可用性判断。"
  fi
  report_run_logged "$JOBS_HOMEBREW_BIN" --version
}
# 用最小图实际加载 Graphviz 渲染插件，并检验输出类型。
report_graphviz_png_ok() {
  local dot_bin="$1" png_file="" result=1
  [[ -f "$dot_bin" && -x "$dot_bin" ]] || return 1
  report_run_logged "$dot_bin" -V || return 1
  png_file="$(/usr/bin/mktemp "${TMPDIR:-/tmp}/jobs-graphviz-health.XXXXXX")" || return 1
  if print -r -- 'digraph { a -> b }' | report_run_logged "$dot_bin" -Tpng -o "$png_file" &&
     [[ "$(/usr/bin/file -b --mime-type "$png_file")" == image/png ]]; then
    result=0
  fi
  /bin/rm -f -- "$png_file"
  return "$result"
}
# 记录通过 PNG 探针的路径，避免生成报告时再次命中故障 shim。
report_find_dot() {
  local candidate="" brew_bin=""
  local -aU candidates
  REPORT_DOT_BIN=""
  candidates=( "${(@f)$(whence -pa dot 2>/dev/null)}" )
  if [[ "${1:-}" == include-opt ]]; then
    brew_bin="${JOBS_HOMEBREW_BIN:-$(whence -p brew 2>/dev/null)}"
    if [[ -n "${JOBS_HOMEBREW_PREFIX:-}" ]]; then
      candidates+=( "$JOBS_HOMEBREW_PREFIX/opt/graphviz/bin/dot" )
    elif [[ "$brew_bin" == /*/bin/brew ]]; then
      candidates+=( "${brew_bin:h:h}/opt/graphviz/bin/dot" )
    fi
  fi
  for candidate in "${candidates[@]}"; do
    if report_graphviz_png_ok "$candidate"; then
      REPORT_DOT_BIN="$candidate"
      return 0
    fi
  done
  return 1
}

# 报告确认已包含补缺。只有可用的 Homebrew Graphviz 才询问升级。
report_prepare_graphviz() {
  local public_dot="$JOBS_HOMEBREW_PREFIX/bin/dot" opt_dot="$JOBS_HOMEBREW_PREFIX/opt/graphviz/bin/dot"
  local operation="" result=0 missing_keg=0
  local -x HOMEBREW_NO_AUTO_UPDATE=1
  if report_find_dot; then
    [[ "$REPORT_DOT_BIN" -ef "$public_dot" ]] || return 0
    "$JOBS_HOMEBREW_BIN" list --versions graphviz >/dev/null 2>&1 || return 0
    if ! report_ask_to_run "是否通过 Homebrew upgrade Graphviz（含相关依赖断链预检与修复）"; then
      note_echo "已跳过 Graphviz upgrade。"
      return 0
    fi
    operation=upgrade
  else
    note_echo "未找到能生成 PNG 的 dot，正在检查并自动补齐 Graphviz。"
  fi

  [[ -L "$JOBS_HOMEBREW_PREFIX/opt/graphviz" && ! -d "$JOBS_HOMEBREW_PREFIX/opt/graphviz" ]] && missing_keg=1
  jobs_brew_preflight_keg_links "$JOBS_HOMEBREW_BIN" log report_brew_run_network graphviz || return $?
  if [[ -z "$operation" ]]; then
    # 依赖修复可能已恢复 dot。仅缺少公开链接时不下载或重装。
    if report_graphviz_png_ok "$public_dot"; then
      REPORT_DOT_BIN="$public_dot"
      return 0
    elif report_graphviz_png_ok "$opt_dot"; then
      operation=link
    elif (( missing_keg )); then
      error_echo "Graphviz 活动版本修复后仍无法渲染 PNG，已停止重复安装。"
      return 1
    elif "$JOBS_HOMEBREW_BIN" list --versions graphviz >/dev/null 2>&1; then
      operation=reinstall
    else
      operation=install
    fi
  fi

  if [[ "$operation" == link ]]; then
    note_echo "使用 Homebrew 恢复 Graphviz 命令链接 $public_dot，保留已有文件。"
    report_run_logged "$JOBS_HOMEBREW_BIN" link --formula graphviz || result=$?
  else
    note_echo "通过 Homebrew 执行 $operation graphviz，安装前缀为 $JOBS_HOMEBREW_PREFIX，下载地址由 Homebrew 解析。"
    HOMEBREW_NO_INSTALL_CLEANUP=1 HOMEBREW_NO_INSTALLED_DEPENDENTS_CHECK=1 \
      report_brew_run_network "$JOBS_HOMEBREW_BIN" "$operation" graphviz || result=$?
  fi
  rehash
  if (( result != 0 )); then
    error_echo "Graphviz $operation 失败（退出码 $result）。"
    return "$result"
  fi
  if ! report_graphviz_png_ok "$public_dot"; then
    error_echo "Graphviz $operation 后未通过 PNG 渲染复检（$public_dot）。"
    return 1
  fi
  REPORT_DOT_BIN="$public_dot"
}

# 离线和维护失败时只复用本地命令，保留维护退出码。
ensure_graphviz() {
  local brew_status=0
  REPORT_DOT_BIN=""
  info_echo "检查 Graphviz..."
  if is_truthy "${JOBS_POD_INSTALL_OFFLINE:-}"; then
    if report_find_dot include-opt; then
      success_echo "离线模式复用本机 Graphviz：$REPORT_DOT_BIN"
    else
      warn_echo "离线模式未发现健康 dot，不安装工具；仍可生成 Markdown 和 HTML。"
    fi
    return 0
  fi
  install_homebrew || brew_status=$?
  if (( brew_status == 2 )) && [[ -z "${JOBS_HOMEBREW_BIN:-}" ]]; then
    warn_echo "已跳过 Homebrew 安装，本次仅复用本机的 dot。"
    report_find_dot include-opt || return 0
    brew_status=0
  elif (( brew_status != 0 )); then
    error_echo "Homebrew 安装或维护未完成（退出码 $brew_status）；本次未继续安装 / 升级 Graphviz。"
  else
    # 只回传已检查的 Homebrew，Graphviz 的维护结果单独处理。
    if [[ "${JOBS_POD_INSTALL_HOOK:-}" == 1 && "${JOBS_POD_BREW_RECEIPT_FD:-}" == 8 && -p /dev/fd/8 &&
          "${JOBS_HOMEBREW_PREFIX:-}/bin/brew" -ef "$JOBS_HOMEBREW_BIN" ]]; then
      print -ru8 -- "$JOBS_HOMEBREW_PREFIX/bin/brew"
    fi
    report_prepare_graphviz || brew_status=$?
  fi
  if (( brew_status != 0 )); then
    if report_find_dot include-opt; then
      success_echo "已有 Graphviz 仍可用，将使用 $REPORT_DOT_BIN 生成 PNG；本次工具维护仍按失败返回。"
    fi
    return "$brew_status"
  fi
  success_echo "Graphviz 可用：$REPORT_DOT_BIN"
}

# 创建固定报告目录，只覆盖生成文件，保留其它用户文件。
prepare_report_dir() {
  local target_dir="$1"
  local report_dir="" generated_name="" generated_path=""
  if ! is_valid_project_dir "$target_dir"; then
    error_echo "目标不是包含 Podfile 的工程目录：$target_dir" >&2
    return 1
  fi
  target_dir="$(cd -P -- "$target_dir" && pwd)" || return 1
  report_dir="$target_dir/PodspecDependencyReport"

  if [[ -L "$report_dir" || ( -e "$report_dir" && ! -d "$report_dir" ) ]]; then
    error_echo "报告目录为符号链接或非目录，拒绝覆盖：$report_dir" >&2
    return 1
  fi
  if [[ -d "$report_dir" ]]; then
    note_echo "将覆盖同名生成报告，保留目录中的其它文件：$report_dir" >&2
  fi
  for generated_name in .generate_podspec_dependency_report.rb PodspecDependencies.md PodspecDependencies_interactive.html \
    PodspecDependencies_all.mmd PodspecDependencies_internal.mmd PodspecDependencies_all.dot \
    PodspecDependencies_internal.dot PodspecDependencies_all.png PodspecDependencies_internal.png; do
    generated_path="$report_dir/$generated_name"
    if [[ -L "$generated_path" || ( -e "$generated_path" && ! -f "$generated_path" ) ]]; then
      error_echo "生成目标为链接或非普通文件，拒绝覆盖：$generated_path" >&2
      return 1
    fi
  done
  mkdir -p "$report_dir" || return 1
  echo "$report_dir"
}

# ✅ 写入 Ruby 解析器
write_generator_script() {
  local generator="$1"

  cat > "$generator" <<'RUBY'
require 'find'
require 'set'
require 'digest'
require 'pathname'
require 'json'

root = File.expand_path(ARGV[0])
out_dir = File.expand_path(ARGV[1])

def strip_comment(line)
  result = +''
  quote = nil
  escaped = false

  line.each_char do |ch|
    if escaped
      result << ch
      escaped = false
      next
    end

    if quote
      if ch == '\\'
        result << ch
        escaped = true
      elsif ch == quote
        quote = nil
        result << ch
      else
        result << ch
      end
    else
      if ch == "'" || ch == '"'
        quote = ch
        result << ch
      elsif ch == '#'
        break
      else
        result << ch
      end
    end
  end

  result
end

def md_escape(value)
  value.to_s.gsub('\\', '\\\\').gsub('|', '\|').gsub("\n", ' ')
end

def md_link_text_escape(value)
  md_escape(value).gsub('[', '\[').gsub(']', '\]')
end

def html_attr_escape(value)
  value.to_s.gsub('&', '&amp;').gsub('"', '&quot;').gsub('<', '&lt;').gsub('>', '&gt;')
end

def html_escape(value)
  value.to_s.gsub('&', '&amp;').gsub('<', '&lt;').gsub('>', '&gt;').gsub('"', '&quot;')
end

def rel_path(path, root)
  Pathname.new(path).relative_path_from(Pathname.new(root)).to_s
rescue
  path
end

def detail_anchor(pod_name)
  pod_owner_name(pod_name)
end

def pod_owner_name(value)
  value.to_s.split('/').first.strip
end

# ✅ Pod 级依赖图只关心 Pod 与 Pod 之间的依赖。
# 同一个 Pod 内部的 subspec 依赖，例如：
#   MJRefreshExtra/Core -> MJRefreshExtra/Support
# 不应被归一化成：
#   MJRefreshExtra -> MJRefreshExtra
# 否则会污染“循环依赖”判断。
def same_pod_internal_dependency?(pod_name, dep_name)
  pod_owner_name(pod_name) == pod_owner_name(dep_name)
end

def normalized_pod_key(value)
  pod_owner_name(value).downcase.gsub(/[^a-z0-9]/, '')
end

def fuzzy_contains_match(name, candidates)
  key = normalized_pod_key(name)
  return nil if key.length < 4

  exact = candidates.find { |candidate| normalized_pod_key(candidate) == key }
  return exact if exact

  matches = candidates.select do |candidate|
    candidate_key = normalized_pod_key(candidate)
    next false if candidate_key.length < 4

    candidate_key.include?(key) || key.include?(candidate_key)
  end

  matches.min_by { |candidate| [(normalized_pod_key(candidate).length - key.length).abs, candidate.to_s.length, candidate.to_s] }
end

# ✅ 判断依赖目标是否为本次扫描到的仓库内 Pod。
# 循环依赖分析必须严谨，不能用包含关系做模糊匹配。
# 例如外部 Pod `MJRefresh` 不能被误判成本地 Pod `MJRefreshExtra`。
def local_pod_target(dep_name, pod_names)
  base = pod_owner_name(dep_name)
  return base if pod_names.include?(base)

  nil
end

def report_pod_name(label, pod_names = nil)
  base = pod_owner_name(label)
  return base unless pod_names

  local_pod_target(base, pod_names) || base
end

def pod_detail_link(label, pod_names, bold: false)
  display_name = report_pod_name(label, pod_names)
  target = local_pod_target(display_name, pod_names)
  escaped = md_link_text_escape(display_name)
  escaped = "**#{escaped}**" if bold

  return escaped unless target

  "[#{escaped}](##{detail_anchor(target)})"
end

def extract_first_source_url(line)
  github_match = line.match(%r{https?://github\.com/[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)?})
  return github_match[0].sub(/\.git\z/, '') if github_match

  generic_match = line.match(%r{https?://[^\s'"<>)，,]+})
  return nil unless generic_match

  generic_match[0].sub(/[。；;，,、]+$/, '')
end

def collect_pod_source_urls(root)
  urls = {}
  podfile_paths = []

  Find.find(root) do |path|
    next unless File.file?(path)
    next if path.include?('/PodspecDependencyReport/')

    basename = File.basename(path)
    next unless basename == 'Podfile' ||
                basename.start_with?('Podfile.') ||
                basename.downcase.end_with?('.podfile')

    podfile_paths << path
  end

  podfile_paths.sort.each do |path|
    File.read(path, mode: 'r:BOM|UTF-8', invalid: :replace, undef: :replace, replace: '').each_line do |line|
      pod_line = line.sub(/\A\s*#\s*/, '')
      next unless pod_line =~ /\bpod\s*\(?\s*['"]([^'"]+)['"]/

      pod_name = pod_owner_name(Regexp.last_match(1).strip)
      source_url = extract_first_source_url(line)
      next if source_url.nil? || source_url.empty?

      urls[pod_name] ||= source_url
    end
  rescue => e
    warn "读取 Podfile 来源注释失败：#{path} #{e.message}"
  end

  [urls, podfile_paths]
end

def find_source_url_for_dependency(dep_name, source_urls)
  base = pod_owner_name(dep_name)

  return [base, source_urls[base]] if source_urls[base]

  matched_key = fuzzy_contains_match(base, source_urls.keys)
  return [matched_key, source_urls[matched_key]] if matched_key && source_urls[matched_key]

  [nil, nil]
end

def dependency_link(dep_name, pod_names, source_urls, bold: false)
  display_name = report_pod_name(dep_name, pod_names)
  target = local_pod_target(display_name, pod_names)
  return pod_detail_link(display_name, pod_names, bold: bold) if target

  escaped = md_link_text_escape(display_name)
  escaped = "**#{escaped}**" if bold

  _source_key, source_url = find_source_url_for_dependency(display_name, source_urls)
  return "[#{escaped}](#{source_url})" if source_url && !source_url.empty?

  escaped
end

def source_owner_name(edge)
  pod_owner_name(edge[:from])
end

def target_owner_name(dep_name, pod_names)
  local_pod_target(dep_name, pod_names) || pod_owner_name(dep_name)
end

def edge_targets_pod?(edge, pod_name, pod_names)
  target = report_pod_name(pod_name, pod_names)
  target_owner_name(edge[:to], pod_names) == target
end

def incoming_edges_for(pod_name, edges, pod_names, exclude_self: true)
  pod_base = pod_owner_name(pod_name)

  edges.select do |edge|
    next false unless edge_targets_pod?(edge, pod_name, pod_names)
    next false if exclude_self && source_owner_name(edge) == pod_base

    true
  end.uniq { |edge| [edge[:from], edge[:declared_in], edge[:to], edge[:line], edge[:file]] }
end

def external_dependency_key(dep_name, source_urls)
  source_key, _source_url = find_source_url_for_dependency(dep_name, source_urls)
  source_key || pod_owner_name(dep_name)
end

def external_dependency_groups(edges, pod_names, source_urls)
  groups = Hash.new { |hash, key| hash[key] = [] }

  edges.each do |edge|
    next if local_pod_target(edge[:to], pod_names)

    groups[external_dependency_key(edge[:to], source_urls)] << edge
  end

  groups
end

def external_dependency_link(name, source_urls)
  display_name = pod_owner_name(name)
  source_url = source_urls[display_name]

  unless source_url
    _source_key, source_url = find_source_url_for_dependency(display_name, source_urls)
  end

  return "[#{md_link_text_escape(display_name)}](#{source_url})" if source_url && !source_url.empty?

  md_escape(display_name)
end

def mermaid_id(label)
  'N' + Digest::MD5.hexdigest(label.to_s)[0, 12]
end

def mermaid_label(label)
  label.to_s.gsub('"', "'")
end

def dot_escape(label)
  label.to_s.gsub('\\', '\\\\').gsub('"', '\"')
end

def make_mermaid(edges, nodes = [])
  lines = ['flowchart LR']
  node_labels = nodes.to_set

  edges.each do |edge|
    node_labels << edge[:from]
    node_labels << edge[:to]
  end

  if edges.empty?
    if node_labels.empty?
      lines << '  EMPTY["未发现依赖关系"]'
    else
      node_labels.to_a.sort.each do |label|
        lines << %(  #{mermaid_id(label)}["#{mermaid_label(label)}"])
      end
    end
  else
    edges.map { |e| [e[:from], e[:to]] }.uniq.sort.each do |from, to|
      lines << %(  #{mermaid_id(from)}["#{mermaid_label(from)}"] --> #{mermaid_id(to)}["#{mermaid_label(to)}"])
    end
  end

  lines.join("\n")
end

def make_dot(edges, nodes = [])
  lines = []
  lines << 'digraph PodspecDependencies {'
  lines << '  rankdir=LR;'
  lines << '  node [shape=box, fontname="Helvetica"];'

  node_labels = nodes.to_set
  edges.each do |edge|
    node_labels << edge[:from]
    node_labels << edge[:to]
  end

  node_labels.to_a.sort.each do |label|
    lines << %(  "#{dot_escape(label)}";)
  end

  edges.map { |e| [e[:from], e[:to]] }.uniq.sort.each do |from, to|
    lines << %(  "#{dot_escape(from)}" -> "#{dot_escape(to)}";)
  end

  lines << '}'
  lines.join("\n")
end

def canonical_cycle_key(cycle)
  nodes = cycle.dup
  nodes.pop if nodes.length > 1 && nodes.first == nodes.last
  return '' if nodes.empty?

  forward = (0...nodes.length).map { |i| nodes.rotate(i) }
  reversed = nodes.reverse
  backward = (0...reversed.length).map { |i| reversed.rotate(i) }
  (forward + backward).map { |candidate| candidate.join("\u0000") }.min
end

def find_internal_cycles(edges)
  graph = Hash.new { |hash, key| hash[key] = Set.new }
  nodes = Set.new

  edges.each do |edge|
    from = edge[:from].to_s
    to = edge[:to].to_s
    next if from.empty? || to.empty? || from == to

    graph[from] << to
    nodes << from
    nodes << to
  end

  cycles = {}

  nodes.to_a.sort.each do |start|
    dfs = lambda do |current, path, seen|
      graph[current].to_a.sort.each do |nxt|
        if nxt == start && path.length > 1
          cycle = path + [start]
          cycles[canonical_cycle_key(cycle)] ||= cycle
        elsif !seen.include?(nxt)
          dfs.call(nxt, path + [nxt], seen + [nxt].to_set)
        end
      end
    end

    dfs.call(start, [start], [start].to_set)
  end

  cycles.values.sort_by { |cycle| [cycle.length, cycle.join(' -> ')] }
end

# ✅ 静态解析兜底：当某些 podspec 在 DSL 执行模式下因为读取缺失文件等原因失败时使用。
def parse_podspec_static(path)
  text = File.read(path, mode: 'r:BOM|UTF-8', invalid: :replace, undef: :replace, replace: '')
  lines = text.lines
  basename = File.basename(path, '.podspec')

  pod_name = nil
  root_vars = Set.new

  lines.each do |line|
    cleaned = strip_comment(line)

    if cleaned =~ /Pod::(?:Specification|Spec)\.new\s+do\s+\|(\w+)\|/
      root_vars << Regexp.last_match(1)
    end

    if pod_name.nil? && cleaned =~ /(?:^|[^\w])(?:\w+\.)?name\s*=\s*['"]([^'"]+)['"]/
      pod_name = Regexp.last_match(1).strip
    end
  end

  pod_name ||= basename
  pod_name = pod_owner_name(pod_name)

  deps = []
  ignored_internal_subspec_deps = []
  depth = 0
  contexts = {}
  stack = []

  lines.each_with_index do |line, index|
    cleaned = strip_comment(line).strip
    next if cleaned.empty?

    if cleaned =~ /(?:^|[^\w])(\w+)\.subspec\s+['"]([^'"]+)['"]\s+do\s+\|(\w+)\|/
      parent_var = Regexp.last_match(1)
      sub_name = Regexp.last_match(2)
      sub_var = Regexp.last_match(3)

      parent_name = contexts[parent_var]&.first || pod_name
      full_name = "#{parent_name}/#{sub_name}"

      contexts[sub_var] = [full_name, depth + 1]
      stack << [sub_var, depth + 1]
    end

    cleaned.scan(/(?:(\w+(?:\.\w+)*)\.)?\bdependency\b\s*\(?\s*['"]([^'"]+)['"]([^#]*)/) do |receiver, dep_name, rest|
      receiver_var = receiver&.split('.')&.first

      declared_in = nil
      declared_in = contexts[receiver_var]&.first if receiver_var
      declared_in ||= contexts[stack.last&.first]&.first if receiver.nil? && stack.any?
      declared_in ||= pod_name

      requirement = rest.to_s.strip
      requirement = requirement.sub(/\A\s*,\s*/, '').strip
      requirement = requirement.sub(/\)\s*\z/, '').strip
      requirement = '' if requirement == ','

      raw_dep_name = dep_name.strip
      dep_owner = pod_owner_name(raw_dep_name)
      declared_owner = pod_owner_name(declared_in)

      next if dep_owner.empty?

      if same_pod_internal_dependency?(pod_name, raw_dep_name)
        ignored_internal_subspec_deps << {
          dep: dep_owner,
          raw_dep: raw_dep_name,
          requirement: requirement,
          line: index + 1,
          declared_in: declared_owner,
          raw_declared_in: declared_in
        }
        next
      end

      deps << {
        dep: dep_owner,
        raw_dep: raw_dep_name,
        requirement: requirement,
        line: index + 1,
        declared_in: declared_owner,
        raw_declared_in: declared_in
      }
    end

    opens = cleaned.scan(/\bdo\b/).length + cleaned.count('{')
    closes = cleaned.scan(/\bend\b/).length + cleaned.count('}')
    depth += opens - closes

    while stack.any? && stack.last[1] > depth
      var, = stack.pop
      contexts.delete(var)
    end
  end

  deps.uniq! { |d| d[:dep] }
  ignored_internal_subspec_deps.uniq! { |d| [d[:raw_declared_in], d[:raw_dep], d[:line]] }

  {
    name: pod_name,
    path: path,
    deps: deps,
    ignored_internal_subspec_deps: ignored_internal_subspec_deps,
    parse_mode: 'static_fallback'
  }
end

# ✅ DSL 执行式解析器：不再只靠正则扫 `xx.dependency 'Pod'` 字面量。
# 这样可以识别下面这类常见写法：
#   deps = ['A', ['B', '~> 1.0']]
#   add_deps = lambda { |ss| deps.each { |dep| ss.dependency dep } }
#   spec.subspec 'Core' { |ss| add_deps.call(ss) }
# JobsByOCPods 这次漏掉上游依赖，根因就是依赖被放进数组 + lambda 里，旧正则扫不到。
class PodspecDependencyFakeValue
  def initialize(value = nil)
    @value = value
    @children = {}
  end

  def method_missing(method_name, *args, &block)
    key = method_name.to_s

    if key.end_with?('=')
      @children[key[0...-1]] = args.first
      return args.first
    end

    child = (@children[key] ||= PodspecDependencyFakeValue.new)
    block.call(child) if block
    child
  end

  def respond_to_missing?(_method_name, _include_private = false)
    true
  end

  def [](key)
    @children[key.to_s] ||= PodspecDependencyFakeValue.new
  end

  def []= (key, value)
    @children[key.to_s] = value
  end

  def to_s
    @value.to_s
  end

  def to_str
    to_s
  end

  def to_a
    []
  end

  def to_h
    {}
  end

  def nil?
    false
  end
end

module Pod
  class Spec
    @last_created = nil

    class << self
      attr_accessor :last_created

      def new(*_args, &block)
        object = allocate
        object.__send__(:initialize, nil, nil)
        self.last_created = object
        block.call(object) if block
        object
      end
    end

    attr_reader :dependencies, :subspecs, :parent

    def initialize(subspec_name = nil, parent = nil)
      @subspec_name = subspec_name
      @parent = parent
      @name_value = nil
      @attributes = {}
      @dependencies = []
      @subspecs = []
    end

    def name=(value)
      @name_value = value.to_s
      @attributes['name'] = @name_value
    end

    def name
      @name_value || @attributes['name'] || PodspecDependencyFakeValue.new
    end

    def full_name
      if @parent
        parent_name = @parent.full_name.to_s
        return @subspec_name.to_s if parent_name.empty?
        "#{parent_name}/#{@subspec_name}"
      else
        @name_value.to_s
      end
    end

    def subspec(name, &block)
      child = self.class.allocate
      child.__send__(:initialize, name.to_s, self)
      @subspecs << child
      block.call(child) if block
      child
    end

    def dependency(name, *requirements)
      location = caller_locations(1, 1).first

      if name.is_a?(Array)
        expanded = name.compact
        raw_name = expanded.shift.to_s.strip
        requirements = expanded + requirements
      else
        raw_name = name.to_s.strip
      end

      return self if raw_name.empty?

      @dependencies << {
        raw_dep: raw_name,
        requirement: normalize_dependency_requirement(requirements),
        line: location&.lineno || 0,
        raw_declared_in: full_name
      }

      self
    end

    def all_dependencies
      @dependencies + @subspecs.flat_map(&:all_dependencies)
    end

    def method_missing(method_name, *args, &block)
      key = method_name.to_s

      if key.end_with?('=')
        @attributes[key[0...-1]] = args.first
        return args.first
      end

      value = (@attributes[key] ||= PodspecDependencyFakeValue.new)
      block.call(value) if block
      value
    end

    def respond_to_missing?(_method_name, _include_private = false)
      true
    end

    private

    def normalize_dependency_requirement(requirements)
      requirements.flatten.compact.map do |item|
        case item
        when Hash
          item.map { |key, value| "#{key}: #{value}" }.join(', ')
        else
          item.to_s
        end
      end.reject(&:empty?).join(', ')
    end
  end

  Specification = Spec unless const_defined?(:Specification)
end

def parse_podspec_dynamic(path)
  Pod::Spec.last_created = nil

  old_pwd = Dir.pwd
  Dir.chdir(File.dirname(path)) do
    load path
  end
ensure
  Dir.chdir(old_pwd) if old_pwd && Dir.pwd != old_pwd
end

def build_report_from_dynamic_spec(path)
  spec = Pod::Spec.last_created
  raise 'Pod::Spec.new 没有返回 spec 对象' unless spec

  basename = File.basename(path, '.podspec')
  pod_name = spec.name.to_s.strip
  pod_name = basename if pod_name.empty?
  pod_name = pod_owner_name(pod_name)

  deps = []
  ignored_internal_subspec_deps = []

  spec.all_dependencies.each do |raw|
    raw_dep_name = raw[:raw_dep].to_s.strip
    dep_owner = pod_owner_name(raw_dep_name)
    next if dep_owner.empty?

    raw_declared_in = raw[:raw_declared_in].to_s.strip
    raw_declared_in = pod_name if raw_declared_in.empty?
    declared_owner = pod_owner_name(raw_declared_in)

    item = {
      dep: dep_owner,
      raw_dep: raw_dep_name,
      requirement: raw[:requirement].to_s,
      line: raw[:line].to_i,
      declared_in: declared_owner,
      raw_declared_in: raw_declared_in
    }

    if same_pod_internal_dependency?(pod_name, raw_dep_name)
      ignored_internal_subspec_deps << item
    else
      deps << item
    end
  end

  deps.uniq! { |d| d[:dep] }
  ignored_internal_subspec_deps.uniq! { |d| [d[:raw_declared_in], d[:raw_dep], d[:line]] }

  {
    name: pod_name,
    path: path,
    deps: deps,
    ignored_internal_subspec_deps: ignored_internal_subspec_deps,
    parse_mode: 'dsl'
  }
end

def parse_podspec(path)
  begin
    parse_podspec_dynamic(path)
    build_report_from_dynamic_spec(path)
  rescue Exception => e
    report = parse_podspec_static(path)
    report[:parse_error] = e.message
    report
  end
end

def make_interactive_html(data_json)
  <<~HTML
  <!doctype html>
  <html lang="zh-CN">
  <head>
    <meta charset="utf-8">
    <title>Podspec 依赖动态图</title>
    <style>
      :root {
        --bg: #f6f7f9;
        --ink: #222;
        --muted: #6b7280;
        --panel: #ffffff;
        --border: #ddd;
        --nav: #111827;
        --blue: #2563eb;
        --blue-soft: rgba(37, 99, 235, .12);
        --green: #059669;
        --orange: #d97706;
        --purple: #7c3aed;
      }

      * { box-sizing: border-box; }

      body {
        margin: 0;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
        background: var(--bg);
        color: var(--ink);
      }

      header { padding: 14px 18px; background: var(--nav); color: white; }
      header h1 { margin: 0 0 8px; font-size: 20px; }
      header .meta { opacity: .8; font-size: 13px; }

      .toolbar {
        display: flex;
        gap: 10px;
        align-items: center;
        flex-wrap: wrap;
        padding: 12px 18px;
        background: white;
        border-bottom: 1px solid var(--border);
      }

      input, select, button { height: 32px; font-size: 14px; }
      input { width: 260px; padding: 0 10px; }
      button { padding: 0 12px; cursor: pointer; }

      .view-switch {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 2px;
        border: 1px solid #d1d5db;
        border-radius: 999px;
        background: #f3f4f6;
      }

      .view-switch button {
        height: 28px;
        border: 0;
        border-radius: 999px;
        background: transparent;
        color: #374151;
        font-weight: 700;
      }

      .view-switch button.active {
        color: white;
        background: #2563eb;
        box-shadow: 0 4px 14px rgba(37, 99, 235, .28);
      }

      .layout { display: grid; grid-template-columns: 1fr 320px; height: calc(100vh - 112px); }

      #stage {
        position: relative;
        overflow: hidden;
        background: linear-gradient(45deg, #fafafa, #f0f3f7);
        cursor: grab;
      }

      #stage:active { cursor: grabbing; }

      #canvas { position: absolute; left: 0; top: 0; transform-origin: 0 0; }
      svg { overflow: visible; }

      .node { cursor: pointer; }
      .node rect { fill: white; stroke: #5b6b84; stroke-width: 1.4; rx: 8; }
      .node text { font-size: 12px; pointer-events: none; }
      .node.focus rect { stroke-width: 3; stroke: #2563eb; filter: drop-shadow(0 0 8px rgba(37, 99, 235, .24)); }
      .edge { stroke: #718096; stroke-width: 1.2; marker-end: url(#arrow); }

      #stage3d {
        position: absolute;
        inset: 0;
        display: none;
        overflow: hidden;
        background:
          radial-gradient(circle at 25% 20%, rgba(37, 99, 235, .24), transparent 28%),
          radial-gradient(circle at 78% 68%, rgba(124, 58, 237, .18), transparent 32%),
          radial-gradient(circle at 50% 50%, rgba(5, 150, 105, .10), transparent 36%),
          #07111f;
      }

      #canvas3d {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
      }

      .three-hint {
        position: absolute;
        left: 14px;
        bottom: 14px;
        max-width: 520px;
        padding: 10px 12px;
        border: 1px solid rgba(148, 163, 184, .28);
        border-radius: 14px;
        color: rgba(226, 232, 240, .86);
        background: rgba(15, 23, 42, .62);
        backdrop-filter: blur(12px);
        font-size: 12px;
        line-height: 1.7;
        pointer-events: none;
      }

      .three-stats {
        position: absolute;
        right: 14px;
        top: 14px;
        padding: 8px 10px;
        border: 1px solid rgba(148, 163, 184, .28);
        border-radius: 999px;
        color: rgba(226, 232, 240, .88);
        background: rgba(15, 23, 42, .62);
        backdrop-filter: blur(12px);
        font-size: 12px;
        pointer-events: none;
      }

      aside { overflow: auto; background: white; border-left: 1px solid var(--border); padding: 14px; }
      aside h2 { font-size: 16px; margin: 0 0 10px; }
      aside h3 { font-size: 14px; margin: 18px 0 8px; }
      aside ul { padding-left: 18px; }
      .muted { color: var(--muted); font-size: 13px; }
      .badge { display: inline-block; padding: 2px 8px; background: #edf2f7; border-radius: 999px; margin-right: 6px; font-size: 12px; }

      .direction-sections > li { margin-bottom: 12px; }

      @media (max-width: 900px) {
        .layout { grid-template-columns: 1fr; height: calc(100vh - 160px); }
        aside { height: 280px; border-left: 0; border-top: 1px solid var(--border); }
        input { width: min(260px, 100%); }
      }
    </style>
  </head>
  <body>
    <header>
      <h1>Podspec 依赖动态图</h1>
      <div class="meta" id="meta"></div>
    </header>

    <div class="toolbar">
      <div class="view-switch" aria-label="视图切换">
        <button id="view2d" class="active" type="button">2D 关系图</button>
        <button id="view3d" type="button">3D 空间图</button>
      </div>
      <input id="search" placeholder="搜索 Pod / 依赖">
      <select id="mode">
        <option value="internal">只看仓库内 Pod 关联</option>
        <option value="all">全部依赖</option>
      </select>
      <select id="depth">
        <option value="1">点击节点后显示 1 层邻居</option>
        <option value="2">点击节点后显示 2 层邻居</option>
        <option value="3">点击节点后显示 3 层邻居</option>
      </select>
      <button id="fit">适配视图</button>
      <button id="reset">重置</button>
    </div>

    <div class="layout">
      <div id="stage">
        <div id="canvas">
          <svg id="svg" width="2000" height="1400">
            <defs>
              <marker id="arrow" markerWidth="10" markerHeight="10" refX="9" refY="3" orient="auto">
                <path d="M0,0 L0,6 L9,3 z" fill="#718096"></path>
              </marker>
            </defs>
            <g id="edges"></g>
            <g id="nodes"></g>
          </svg>
        </div>
        <div id="stage3d">
          <canvas id="canvas3d"></canvas>
          <div class="three-stats" id="threeStats"></div>
          <div class="three-hint">3D 模式：拖动旋转，滚轮缩放，点击节点查看上下游；默认保留原 2D 图，方便你对照查看。</div>
        </div>
      </div>
      <aside id="detail"></aside>
    </div>

    <script>
      const data = #{data_json};
      const state = {
        view: '2d',
        mode: 'internal',
        search: '',
        focus: null,
        depth: 1,
        scale: 1,
        tx: 20,
        ty: 20,
        nodes: [],
        edges: [],
        rotateX: -0.46,
        rotateY: 0.78,
        zoom3d: 1,
        nodes3d: [],
        hit3d: []
      };

      const stage = document.getElementById('stage');
      const canvas = document.getElementById('canvas');
      const svg = document.getElementById('svg');
      const edgesGroup = document.getElementById('edges');
      const nodesGroup = document.getElementById('nodes');
      const stage3d = document.getElementById('stage3d');
      const canvas3d = document.getElementById('canvas3d');
      const ctx3d = canvas3d.getContext('2d');
      const threeStats = document.getElementById('threeStats');
      const view2dButton = document.getElementById('view2d');
      const view3dButton = document.getElementById('view3d');

      document.getElementById('meta').textContent =
        `分析目录：${data.root} ｜ 生成时间：${data.generatedAt} ｜ Pod 数：${data.pods.length}`;

      function allEdges() {
        return state.mode === 'internal' ? data.internalEdges : data.allEdges;
      }

      function localPodNames() {
        return new Set(data.pods.map(p => p.name));
      }

      function nodeNames() {
        const names = new Set(data.pods.map(p => p.name));
        allEdges().forEach(e => {
          names.add(e.from);
          names.add(e.to);
        });
        return [...names].sort();
      }

      function collectVisibleNames() {
        let names = new Set(nodeNames());
        const q = state.search.trim().toLowerCase();

        if (q) {
          names = new Set([...names].filter(n => n.toLowerCase().includes(q)));
          allEdges().forEach(e => {
            if (e.from.toLowerCase().includes(q) || e.to.toLowerCase().includes(q)) {
              names.add(e.from);
              names.add(e.to);
            }
          });
        }

        if (state.focus) {
          const visible = new Set([state.focus]);
          let frontier = new Set([state.focus]);

          for (let i = 0; i < state.depth; i++) {
            const next = new Set();
            allEdges().forEach(e => {
              if (frontier.has(e.from)) {
                next.add(e.to);
                visible.add(e.to);
              }
              if (frontier.has(e.to)) {
                next.add(e.from);
                visible.add(e.from);
              }
            });
            frontier = next;
          }

          names = visible;
        }

        return names;
      }

      function layout(names) {
        const arr = [...names].sort();
        const cols = Math.max(1, Math.ceil(Math.sqrt(arr.length)));
        const w = 210;
        const h = 90;

        return arr.map((name, i) => ({
          name,
          x: (i % cols) * w + 60,
          y: Math.floor(i / cols) * h + 60,
          width: 160,
          height: 38
        }));
      }

      function applyTransform() {
        canvas.style.transform = `translate(${state.tx}px, ${state.ty}px) scale(${state.scale})`;
      }

      function render() {
        updateViewVisibility();

        if (state.view === '3d') {
          render3d();
        } else {
          render2d();
        }

        updateDetail();
      }

      function render2d() {
        const visibleNames = collectVisibleNames();
        state.nodes = layout(visibleNames);
        const nodeMap = new Map(state.nodes.map(n => [n.name, n]));

        state.edges = allEdges().filter(e => nodeMap.has(e.from) && nodeMap.has(e.to));

        edgesGroup.innerHTML = '';
        state.edges.forEach(e => {
          const a = nodeMap.get(e.from);
          const b = nodeMap.get(e.to);
          const line = document.createElementNS('http://www.w3.org/2000/svg', 'line');
          line.setAttribute('class', 'edge');
          line.setAttribute('x1', a.x + a.width);
          line.setAttribute('y1', a.y + a.height / 2);
          line.setAttribute('x2', b.x);
          line.setAttribute('y2', b.y + b.height / 2);
          edgesGroup.appendChild(line);
        });

        nodesGroup.innerHTML = '';
        state.nodes.forEach(n => {
          const g = document.createElementNS('http://www.w3.org/2000/svg', 'g');
          g.setAttribute('class', 'node' + (state.focus === n.name ? ' focus' : ''));
          g.setAttribute('transform', `translate(${n.x}, ${n.y})`);

          const rect = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
          rect.setAttribute('width', n.width);
          rect.setAttribute('height', n.height);

          const text = document.createElementNS('http://www.w3.org/2000/svg', 'text');
          text.setAttribute('x', 10);
          text.setAttribute('y', 24);
          text.textContent = n.name.length > 22 ? n.name.slice(0, 21) + '…' : n.name;

          g.appendChild(rect);
          g.appendChild(text);

          g.addEventListener('click', event => {
            event.stopPropagation();
            state.focus = state.focus === n.name ? null : n.name;
            render();
          });

          nodesGroup.appendChild(g);
        });
      }

      function resize3dCanvas() {
        const rect = stage3d.getBoundingClientRect();
        const dpr = window.devicePixelRatio || 1;
        const width = Math.max(1, Math.floor(rect.width * dpr));
        const height = Math.max(1, Math.floor(rect.height * dpr));

        if (canvas3d.width !== width || canvas3d.height !== height) {
          canvas3d.width = width;
          canvas3d.height = height;
          canvas3d.style.width = `${rect.width}px`;
          canvas3d.style.height = `${rect.height}px`;
        }

        ctx3d.setTransform(dpr, 0, 0, dpr, 0, 0);
        return rect;
      }

      function layout3d(names) {
        const arr = [...names].sort();
        const degrees = new Map();

        allEdges().forEach(edge => {
          degrees.set(edge.from, (degrees.get(edge.from) || 0) + 1);
          degrees.set(edge.to, (degrees.get(edge.to) || 0) + 1);
        });

        const count = Math.max(1, arr.length);
        const radius = Math.min(520, Math.max(190, 90 + Math.sqrt(count) * 42));
        const golden = Math.PI * (3 - Math.sqrt(5));

        return arr.map((name, index) => {
          const y = count === 1 ? 0 : 1 - (index / (count - 1)) * 2;
          const r = Math.sqrt(Math.max(0, 1 - y * y));
          const theta = index * golden;
          const degree = degrees.get(name) || 0;

          return {
            name,
            x: Math.cos(theta) * r * radius,
            y: y * radius * 0.88,
            z: Math.sin(theta) * r * radius,
            weight: degree,
            radius: Math.min(18, 7 + Math.sqrt(degree + 1) * 2.4)
          };
        });
      }

      function rotatePoint(point) {
        const cosY = Math.cos(state.rotateY);
        const sinY = Math.sin(state.rotateY);
        const cosX = Math.cos(state.rotateX);
        const sinX = Math.sin(state.rotateX);

        const x1 = point.x * cosY - point.z * sinY;
        const z1 = point.x * sinY + point.z * cosY;
        const y1 = point.y * cosX - z1 * sinX;
        const z2 = point.y * sinX + z1 * cosX;

        return { x: x1, y: y1, z: z2 };
      }

      function projectPoint(point, rect) {
        const rotated = rotatePoint(point);
        const camera = 820;
        const depth = camera + rotated.z;
        const perspective = camera / Math.max(120, depth);
        const scale = perspective * state.zoom3d;

        return {
          name: point.name,
          x: rect.width / 2 + rotated.x * scale,
          y: rect.height / 2 + rotated.y * scale,
          z: rotated.z,
          radius: point.radius * Math.max(.55, Math.min(1.7, scale)),
          weight: point.weight,
          source: point
        };
      }

      function nodeColor(name, alpha = 1) {
        const localNames = localPodNames();
        const isLocal = localNames.has(name);
        const isFocused = state.focus === name;
        const users = allEdges().filter(edge => edgeTargetsName(edge, name) && sourceOwner(edge) !== name).length;
        const deps = allEdges().filter(edge => edge.from === name).length;

        if (isFocused) return `rgba(250, 204, 21, ${alpha})`;
        if (!isLocal) return `rgba(249, 115, 22, ${alpha})`;
        if (users > deps) return `rgba(59, 130, 246, ${alpha})`;
        if (deps > users) return `rgba(16, 185, 129, ${alpha})`;
        return `rgba(168, 85, 247, ${alpha})`;
      }

      function drawGrid3d(rect) {
        ctx3d.save();
        ctx3d.strokeStyle = 'rgba(148, 163, 184, .12)';
        ctx3d.lineWidth = 1;

        for (let i = -6; i <= 6; i++) {
          const a = projectPoint({ x: -420, y: 220, z: i * 70, name: '' }, rect);
          const b = projectPoint({ x: 420, y: 220, z: i * 70, name: '' }, rect);
          const c = projectPoint({ x: i * 70, y: 220, z: -420, name: '' }, rect);
          const d = projectPoint({ x: i * 70, y: 220, z: 420, name: '' }, rect);

          ctx3d.beginPath();
          ctx3d.moveTo(a.x, a.y);
          ctx3d.lineTo(b.x, b.y);
          ctx3d.stroke();

          ctx3d.beginPath();
          ctx3d.moveTo(c.x, c.y);
          ctx3d.lineTo(d.x, d.y);
          ctx3d.stroke();
        }

        ctx3d.restore();
      }

      function render3d() {
        const rect = resize3dCanvas();
        ctx3d.clearRect(0, 0, rect.width, rect.height);

        const visibleNames = collectVisibleNames();
        state.nodes3d = layout3d(visibleNames);
        const rawMap = new Map(state.nodes3d.map(n => [n.name, n]));
        const projected = new Map(state.nodes3d.map(n => [n.name, projectPoint(n, rect)]));
        const edges = allEdges().filter(e => rawMap.has(e.from) && rawMap.has(e.to));

        state.hit3d = [];
        threeStats.textContent = `3D 节点 ${state.nodes3d.length} ｜ 边 ${edges.length}`;

        drawGrid3d(rect);

        edges
          .map(edge => ({ edge, a: projected.get(edge.from), b: projected.get(edge.to) }))
          .sort((one, two) => ((one.a.z + one.b.z) - (two.a.z + two.b.z)))
          .forEach(item => {
            const { edge, a, b } = item;
            const related = !state.focus || edge.from === state.focus || edgeTargetsName(edge, state.focus);
            const alpha = related ? .58 : .16;
            const grad = ctx3d.createLinearGradient(a.x, a.y, b.x, b.y);
            grad.addColorStop(0, nodeColor(edge.from, alpha));
            grad.addColorStop(1, nodeColor(edge.to, alpha * .72));

            ctx3d.save();
            ctx3d.strokeStyle = grad;
            ctx3d.lineWidth = related ? 1.55 : .85;
            ctx3d.beginPath();
            ctx3d.moveTo(a.x, a.y);
            ctx3d.lineTo(b.x, b.y);
            ctx3d.stroke();

            const angle = Math.atan2(b.y - a.y, b.x - a.x);
            const arrowSize = 7;
            ctx3d.fillStyle = nodeColor(edge.to, alpha);
            ctx3d.beginPath();
            ctx3d.moveTo(b.x, b.y);
            ctx3d.lineTo(b.x - Math.cos(angle - .45) * arrowSize, b.y - Math.sin(angle - .45) * arrowSize);
            ctx3d.lineTo(b.x - Math.cos(angle + .45) * arrowSize, b.y - Math.sin(angle + .45) * arrowSize);
            ctx3d.closePath();
            ctx3d.fill();
            ctx3d.restore();
          });

        const projectedNodes = [...projected.values()].sort((a, b) => a.z - b.z);

        projectedNodes.forEach(point => {
          const related = !state.focus || point.name === state.focus ||
            allEdges().some(edge =>
              (edge.from === state.focus && edgeTargetsName(edge, point.name)) ||
              (edgeTargetsName(edge, state.focus) && edge.from === point.name)
            );
          const glow = point.name === state.focus ? 26 : 12;
          const radius = point.radius;

          ctx3d.save();
          ctx3d.globalAlpha = related ? 1 : .38;
          ctx3d.shadowColor = nodeColor(point.name, .72);
          ctx3d.shadowBlur = glow;
          ctx3d.fillStyle = nodeColor(point.name, .92);
          ctx3d.beginPath();
          ctx3d.arc(point.x, point.y, radius, 0, Math.PI * 2);
          ctx3d.fill();

          ctx3d.shadowBlur = 0;
          ctx3d.lineWidth = point.name === state.focus ? 3 : 1;
          ctx3d.strokeStyle = point.name === state.focus ? 'rgba(254, 240, 138, .95)' : 'rgba(226, 232, 240, .72)';
          ctx3d.stroke();

          if (radius > 9 || point.name === state.focus || state.nodes3d.length < 60) {
            ctx3d.font = `${point.name === state.focus ? 700 : 600} 12px -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif`;
            ctx3d.textBaseline = 'middle';
            ctx3d.fillStyle = 'rgba(241, 245, 249, .94)';
            ctx3d.shadowColor = 'rgba(0,0,0,.9)';
            ctx3d.shadowBlur = 4;
            const label = point.name.length > 22 ? point.name.slice(0, 21) + '…' : point.name;
            ctx3d.fillText(label, point.x + radius + 7, point.y);
          }

          state.hit3d.push({
            name: point.name,
            x: point.x,
            y: point.y,
            radius: Math.max(12, radius + 7)
          });

          ctx3d.restore();
        });
      }

      function updateViewVisibility() {
        const is3d = state.view === '3d';

        canvas.style.display = is3d ? 'none' : 'block';
        stage3d.style.display = is3d ? 'block' : 'none';
        view2dButton.classList.toggle('active', !is3d);
        view3dButton.classList.toggle('active', is3d);
      }

      function edgeTargetsName(edge, name) {
        return edge.to === name || edge.to_base === name || edge.to_pod === name || edge.to_external === name;
      }

      function sourceOwner(edge) {
        return edge.from || '';
      }

      function updateDetail() {
        const box = document.getElementById('detail');

        if (!state.focus) {
          const zero = data.pods.filter(p => !p.deps || p.deps.length === 0).map(p => p.name).sort();
          box.innerHTML = `
            <h2>总览</h2>
            <p><span class="badge">Pod ${data.pods.length}</span><span class="badge">边 ${allEdges().length}</span><span class="badge">${state.view === '3d' ? '3D 空间图' : '2D 关系图'}</span></p>
            <p class="muted">点击节点查看上下游依赖。3D 模式下可以拖动旋转、滚轮缩放。</p>
            <h3>0 上游依赖 Pod</h3>
            <ul>${zero.map(n => `<li>${n}</li>`).join('')}</ul>
          `;
          return;
        }

        const deps = [...new Set(allEdges().filter(e => e.from === state.focus).map(e => e.to))].sort();
        const users = [...new Set(allEdges()
          .filter(e => edgeTargetsName(e, state.focus) && sourceOwner(e) !== state.focus)
          .map(e => e.from))].sort();

        box.innerHTML = `
          <h2>${state.focus}</h2>
          <ul class="direction-sections">
            <li>
              <strong>上游依赖</strong>
              <ul>${deps.length ? deps.map(n => `<li>${n}</li>`).join('') : '<li class="muted">无</li>'}</ul>
            </li>
            <li>
              <strong>下游依赖</strong>
              <ul>${users.length ? users.map(n => `<li>${n}</li>`).join('') : '<li class="muted">无</li>'}</ul>
            </li>
          </ul>
        `;
      }

      function fitView() {
        if (state.view === '3d') {
          state.rotateX = -0.46;
          state.rotateY = 0.78;
          state.zoom3d = 1;
          render3d();
          return;
        }

        state.scale = 1;
        state.tx = 20;
        state.ty = 20;
        applyTransform();
      }

      function resetAll() {
        state.search = '';
        state.focus = null;
        state.depth = 1;
        state.rotateX = -0.46;
        state.rotateY = 0.78;
        state.zoom3d = 1;
        state.scale = 1;
        state.tx = 20;
        state.ty = 20;
        document.getElementById('search').value = '';
        document.getElementById('depth').value = '1';
        render();
        fitView();
      }

      function switchView(view) {
        state.view = view;
        render();
        fitView();
      }

      view2dButton.addEventListener('click', () => switchView('2d'));
      view3dButton.addEventListener('click', () => switchView('3d'));

      document.getElementById('mode').addEventListener('change', e => {
        state.mode = e.target.value;
        state.focus = null;
        render();
        fitView();
      });

      document.getElementById('search').addEventListener('input', e => {
        state.search = e.target.value;
        state.focus = null;
        render();
        fitView();
      });

      document.getElementById('depth').addEventListener('change', e => {
        state.depth = Number(e.target.value);
        render();
      });

      document.getElementById('fit').addEventListener('click', fitView);
      document.getElementById('reset').addEventListener('click', resetAll);

      let dragging = false;
      let moved = false;
      let lastX = 0;
      let lastY = 0;

      stage.addEventListener('mousedown', e => {
        dragging = true;
        moved = false;
        lastX = e.clientX;
        lastY = e.clientY;
      });

      window.addEventListener('mousemove', e => {
        if (!dragging) return;

        const dx = e.clientX - lastX;
        const dy = e.clientY - lastY;

        if (Math.abs(dx) + Math.abs(dy) > 2) {
          moved = true;
        }

        if (state.view === '3d') {
          state.rotateY += dx * 0.008;
          state.rotateX += dy * 0.008;
          state.rotateX = Math.max(-1.35, Math.min(1.35, state.rotateX));
          render3d();
        } else {
          state.tx += dx;
          state.ty += dy;
          applyTransform();
        }

        lastX = e.clientX;
        lastY = e.clientY;
      });

      window.addEventListener('mouseup', () => dragging = false);

      stage.addEventListener('click', e => {
        if (state.view !== '3d' || moved) return;

        const rect = canvas3d.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;
        const hit = [...state.hit3d].reverse().find(item => {
          const dx = item.x - x;
          const dy = item.y - y;
          return Math.sqrt(dx * dx + dy * dy) <= item.radius;
        });

        if (hit) {
          state.focus = state.focus === hit.name ? null : hit.name;
          render();
        }
      });

      stage.addEventListener('wheel', e => {
        e.preventDefault();

        if (state.view === '3d') {
          state.zoom3d *= e.deltaY > 0 ? .92 : 1.08;
          state.zoom3d = Math.max(.35, Math.min(2.8, state.zoom3d));
          render3d();
          return;
        }

        const delta = e.deltaY > 0 ? 0.9 : 1.1;
        state.scale = Math.max(0.2, Math.min(3, state.scale * delta));
        applyTransform();
      }, { passive: false });

      window.addEventListener('resize', () => {
        if (state.view === '3d') {
          render3d();
        }
      });

      render();
      fitView();
    </script>
  </body>
  </html>
  HTML
end

podspec_paths = []

Find.find(root) do |path|
  next unless File.file?(path)
  next if path.include?('/PodspecDependencyReport/')
  next if path.include?('/__MACOSX/')
  next if File.basename(path).start_with?('._')
  podspec_paths << path if path.end_with?('.podspec')
end

podspec_paths.sort!

reports = []
errors = []

podspec_paths.each do |path|
  begin
    reports << parse_podspec(path)
  rescue => e
    errors << [path, e.message]
  end
end

pod_names = reports.map { |r| r[:name] }.to_set
source_urls, source_podfile_paths = collect_pod_source_urls(root)
all_edges = []
internal_edges = []

reports.each do |report|
  report[:deps].each do |dep|
    dep_name = report_pod_name(dep[:dep], pod_names)
    from_name = report_pod_name(report[:name], pod_names)
    next if dep_name == from_name

    local_target = local_pod_target(dep_name, pod_names)
    external_target = local_target ? nil : external_dependency_key(dep_name, source_urls)

    edge = {
      from: from_name,
      to: local_target || external_target || dep_name,
      to_base: dep_name,
      to_pod: local_target,
      to_external: external_target,
      requirement: dep[:requirement],
      declared_in: report_pod_name(dep[:declared_in], pod_names),
      line: dep[:line],
      file: rel_path(report[:path], root)
    }

    all_edges << edge
    internal_edges << edge if local_target
  end
end

all_edges.uniq! { |edge| [edge[:from], edge[:to]] }
internal_edges.uniq! { |edge| [edge[:from], edge[:to]] }

all_nodes = reports.map { |r| report_pod_name(r[:name], pod_names) }.uniq
zero_dependency_reports = reports.select { |r| r[:deps].empty? }.sort_by { |r| r[:name] }
ignored_internal_subspec_deps = reports.flat_map do |report|
  report.fetch(:ignored_internal_subspec_deps, []).map do |dep|
    dep.merge(pod: report[:name], file: report[:path])
  end
end
external_groups = external_dependency_groups(all_edges, pod_names, source_urls)
parse_mode_counts = reports.group_by { |r| r[:parse_mode] || 'unknown' }.transform_values(&:length)
fallback_reports = reports.select { |r| r[:parse_mode] == 'static_fallback' }
internal_cycles = find_internal_cycles(internal_edges)

md_path = File.join(out_dir, 'PodspecDependencies.md')
html_path = File.join(out_dir, 'PodspecDependencies_interactive.html')
all_mmd_path = File.join(out_dir, 'PodspecDependencies_all.mmd')
internal_mmd_path = File.join(out_dir, 'PodspecDependencies_internal.mmd')
all_dot_path = File.join(out_dir, 'PodspecDependencies_all.dot')
internal_dot_path = File.join(out_dir, 'PodspecDependencies_internal.dot')

all_mermaid = make_mermaid(all_edges, all_nodes)
internal_mermaid = make_mermaid(internal_edges, all_nodes)

File.write(all_mmd_path, all_mermaid)
File.write(internal_mmd_path, internal_mermaid)
File.write(all_dot_path, make_dot(all_edges, all_nodes))
File.write(internal_dot_path, make_dot(internal_edges, all_nodes))

html_data = {
  root: root,
  generatedAt: Time.now.strftime('%Y-%m-%d %H:%M:%S'),
  pods: reports.sort_by { |r| r[:name] }.map do |r|
    {
      name: report_pod_name(r[:name], pod_names),
      file: rel_path(r[:path], root),
      deps: r[:deps]
    }
  end,
  allEdges: all_edges,
  internalEdges: internal_edges,
  internalCycles: internal_cycles,
  ignoredInternalSubspecDeps: ignored_internal_subspec_deps
}

File.write(html_path, make_interactive_html(JSON.generate(html_data)))

File.open(md_path, 'w') do |md|
  top_link = '<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>'

  md.puts '# Podspec 依赖分析报告'
  md.puts '![Jobs出品，必属精品](https://picsum.photos/1500/400)'
  md.puts '[toc]'
  md.puts
  md.puts "## 🔥 <font id=前言>前言</font> #{top_link}"
  md.puts
  md.puts "- 此文件由脚本自动运行分析得出"
  md.puts "- 分析目录：`#{root}`"
  md.puts "- 生成时间：`#{Time.now.strftime('%Y-%m-%d %H:%M:%S')}`"
  md.puts "- Podspec 数量：`#{reports.length}`"
  md.puts "- 0 下游依赖 Pod 数量：`#{zero_dependency_reports.length}`"
  md.puts "- 全部依赖边数量：`#{all_edges.map { |e| [e[:from], e[:to]] }.uniq.length}`"
  md.puts "- 仓库内 Pod 依赖边数量：`#{internal_edges.map { |e| [e[:from], e[:to]] }.uniq.length}`"
  md.puts "- Pod 间循环依赖数量：`#{internal_cycles.length}`"
  md.puts "- 已过滤同 Pod 内部 subspec 依赖数量：`#{ignored_internal_subspec_deps.length}`"
  md.puts "- 外部依赖来源注释文件数量：`#{source_podfile_paths.length}`"
  md.puts "- 已识别外部依赖来源链接数量：`#{source_urls.length}`"
  md.puts "- DSL 执行式解析 Podspec 数量：`#{parse_mode_counts.fetch('dsl', 0)}`"
  md.puts "- 静态兜底解析 Podspec 数量：`#{parse_mode_counts.fetch('static_fallback', 0)}`"
  md.puts
  md.puts "> 更易读的动态关系图见：`PodspecDependencies_interactive.html`，其中默认保留 2D 关系图，并新增可拖动旋转的 3D 空间图。"
  md.puts

  if podspec_paths.empty?
    md.puts '> 没有找到任何 `.podspec` 文件。'
    md.puts
    md.puts '<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>'
    next
  end

  unless errors.empty?
    md.puts '#### 解析失败的文件'
    md.puts
    md.puts '| Podspec | 错误 |'
    md.puts '|---|---|'
    errors.each do |path, message|
      rel = rel_path(path, root)
      md.puts "| **`#{md_escape(rel)}`** | #{md_escape(message)} |"
    end
    md.puts
  end

  unless fallback_reports.empty?
    md.puts '#### 使用静态兜底解析的文件'
    md.puts
    md.puts '这些文件无法通过 DSL 执行式解析完整展开，已自动回退到正则静态解析；若其中使用数组、lambda、helper 方法声明依赖，仍可能需要人工确认。'
    md.puts
    md.puts '| Pod | Podspec | DSL 解析失败原因 |'
    md.puts '|---|---|---|'
    fallback_reports.sort_by { |r| r[:name] }.each do |report|
      rel = rel_path(report[:path], root)
      md.puts "| #{pod_detail_link(report[:name], pod_names, bold: true)} | `#{md_escape(rel)}` | #{md_escape(report[:parse_error])} |"
    end
    md.puts
  end

  md.puts "## 一、总览 #{top_link}"
  md.puts
  md.puts '| Pod | Podspec | 下游依赖数量 | 下游依赖 | 上游依赖数量 | 上游依赖方 |'
  md.puts '|---|---|---:|---|---:|---|'

  reports.sort_by { |r| r[:name] }.each do |report|
    rel = rel_path(report[:path], root)
    deps = report[:deps].map { |d| d[:dep] }.uniq.sort
    dep_links = deps.map { |dep_name| dependency_link(dep_name, pod_names, source_urls) }.join(', ')
    incoming = incoming_edges_for(report[:name], all_edges, pod_names)
    incoming_names = incoming.map { |edge| source_owner_name(edge) }.uniq.sort
    incoming_links = incoming_names.map { |name| pod_detail_link(name, pod_names, bold: true) }.join(', ')
    md.puts "| #{pod_detail_link(report[:name], pod_names, bold: true)} | `#{md_escape(rel)}` | #{deps.length} | #{dep_links} | #{incoming_names.length} | #{incoming_links} |"
  end

  md.puts
  md.puts "## 二、0 下游依赖 Pod #{top_link}"
  md.puts

  if zero_dependency_reports.empty?
    md.puts '没有 0 下游依赖 Pod。'
  else
    md.puts '| Pod | Podspec |'
    md.puts '|---|---|'
    zero_dependency_reports.each do |report|
      rel = rel_path(report[:path], root)
      md.puts "| #{pod_detail_link(report[:name], pod_names, bold: true)} | `#{md_escape(rel)}` |"
    end
  end

  md.puts
  md.puts "## 三、已过滤的同 Pod 内部 subspec 依赖 #{top_link}"
  md.puts
  md.puts '这些依赖只表达同一个 Pod 内部 subspec 的包含关系，不参与 Pod 与 Pod 之间的循环依赖判断。'
  md.puts

  if ignored_internal_subspec_deps.empty?
    md.puts '> 未发现同 Pod 内部 subspec 依赖。'
  else
    md.puts '| Pod | 声明位置 | 内部依赖 | 行号 |'
    md.puts '|---|---|---|---:|'
    ignored_internal_subspec_deps.sort_by { |d| [d[:pod], d[:raw_declared_in], d[:raw_dep], d[:line]] }.each do |dep|
      md.puts "| #{pod_detail_link(dep[:pod], pod_names, bold: true)} | `#{md_escape(dep[:raw_declared_in])}` | `#{md_escape(dep[:raw_dep])}` | `#{dep[:line]}` |"
    end
  end

  md.puts
  md.puts "## 四、Pod 间循环依赖检测 #{top_link}"
  md.puts
  if internal_cycles.empty?
    md.puts '> 未发现仓库内 Pod 间循环依赖。'
  else
    md.puts '| 序号 | 循环链路 |'
    md.puts '|---:|---|'
    internal_cycles.each_with_index do |cycle, index|
      links = cycle.map { |name| pod_detail_link(name, pod_names, bold: true) }.join(' → ')
      md.puts "| #{index + 1} | #{links} |"
    end
  end

  md.puts
  md.puts "## 五、仓库内 Pod 相互依赖图 Mermaid #{top_link}"
  md.puts
  md.puts '只展示依赖目标也在本次扫描到的 `.podspec` 里存在的关系；同 Pod 内部 subspec 依赖已过滤，不计入 Pod 级依赖/循环分析；跨 Pod subspec 依赖显示为主 Pod 名；仓库内 Pod 匹配只采用精确名称，避免把 MJRefresh 误判为 MJRefreshExtra。'
  md.puts
  md.puts '```mermaid'
  md.puts internal_mermaid
  md.puts '```'
  md.puts

  md.puts "## 六、全部依赖图 Mermaid #{top_link}"
  md.puts
  md.puts '```mermaid'
  md.puts all_mermaid
  md.puts '```'
  md.puts

  md.puts "## 七、外部依赖引用关系 #{top_link}"
  md.puts
  md.puts '这里统计本次扫描到的 `.podspec` 对外部 Pod 的引用；同 Pod 内部 subspec 依赖已过滤；跨 Pod subspec 依赖显示为主 Pod 名；仓库内 Pod 匹配只采用精确名称，避免把 MJRefresh 误判为 MJRefreshExtra。外部来源链接匹配规则已放宽为：完全匹配 → base 名匹配 → 字符串包含匹配。'
  md.puts

  if external_groups.empty?
    md.puts '未发现外部依赖。'
  else
    md.puts '| 外部依赖 | 被引用数量 | 引用方 | 引用声明 |'
    md.puts '|---|---:|---|---|'

    external_groups.keys.sort.each do |dep_name|
      edges = external_groups[dep_name]
      callers = edges.map { |edge| source_owner_name(edge) }.uniq.sort
      caller_links = callers.map { |name| pod_detail_link(name, pod_names, bold: true) }.join(', ')
      declarations = edges.map { |edge| dependency_link(edge[:to], pod_names, source_urls) }.uniq.sort.join(', ')
      md.puts "| #{external_dependency_link(dep_name, source_urls)} | #{callers.length} | #{caller_links} | #{declarations} |"
    end
  end

  md.puts
  md.puts "## 八、明细 #{top_link}"

  reports.sort_by { |r| r[:name] }.each_with_index do |report, index|
    rel = rel_path(report[:path], root)

    md.puts
    md.puts %(### #{index + 1}、<font id="#{html_attr_escape(detail_anchor(report[:name]))}">#{md_escape(report[:name])}</font> #{top_link})
    md.puts
    md.puts "Podspec：`#{rel}`"
    md.puts

    incoming = incoming_edges_for(report[:name], all_edges, pod_names)

    unless incoming.empty?
      md.puts '- **上游依赖**'
      md.puts

      incoming_names = incoming.map { |edge| source_owner_name(edge) }.uniq.sort
      incoming_names.each do |name|
        md.puts "  - #{pod_detail_link(name, pod_names, bold: true)}"
      end

      md.puts
    end

    unless report[:deps].empty?
      md.puts '- **下游依赖**'
      md.puts

      downstream_names = report[:deps].map { |d| d[:dep] }.uniq.sort
      downstream_names.each do |dep_name|
        md.puts "  - #{dependency_link(dep_name, pod_names, source_urls, bold: true)}"
      end

      md.puts
    end
  end

  md.puts
  md.puts "## 九、生成的文件 #{top_link}"
  md.puts
  md.puts '- `PodspecDependencies_interactive.html`：可搜索、可拖拽、可缩放动态图，内置 `2D 关系图` / `3D 空间图` 切换'
  md.puts '- `PodspecDependencies.md`：本报告'
  md.puts '- `PodspecDependencies_all.mmd`：全部依赖 Mermaid 图源码'
  md.puts '- `PodspecDependencies_internal.mmd`：仓库内 Pod 相互依赖 Mermaid 图源码'
  md.puts '- `PodspecDependencies_all.dot`：全部依赖 Graphviz DOT 源码'
  md.puts '- `PodspecDependencies_internal.dot`：仓库内 Pod 相互依赖 Graphviz DOT 源码'
  md.puts
  md.puts '<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>'
end

puts md_path
puts html_path
RUBY
}

# ✅ 执行 Ruby 解析器
run_generator() {
  local generator="$1"
  local target_dir="$2"
  local report_dir="$3"
  local generator_exit_code=0
  local -a generator_results

  info_echo "开始扫描并生成依赖报告..."

  /usr/bin/ruby -EUTF-8 "$generator" "$target_dir" "$report_dir" 2>&1 | tee -a "$LOG_FILE"
  generator_results=( "${pipestatus[@]}" )
  generator_exit_code=${generator_results[1]}
  if (( generator_exit_code == 0 && generator_results[2] != 0 )); then
    generator_exit_code=${generator_results[2]}
  fi

  rm -f "$generator"

  if [[ $generator_exit_code -ne 0 ]]; then
    error_echo "生成失败，状态码：$generator_exit_code"
    return "$generator_exit_code"
  fi

  success_echo "依赖报告生成完成。"
}

# 两张依赖图只使用本轮已验证的 dot。
generate_graphviz_png() {
  local report_dir="$1"
  local dot_all="$report_dir/PodspecDependencies_all.dot"
  local dot_internal="$report_dir/PodspecDependencies_internal.dot"
  local png_all="$report_dir/PodspecDependencies_all.png"
  local png_internal="$report_dir/PodspecDependencies_internal.png"

  if [[ -n "${REPORT_DOT_BIN:-}" ]]; then
    info_echo "开始生成 Graphviz PNG 图片..."
    if ! report_run_logged "$REPORT_DOT_BIN" -Tpng "$dot_all" -o "$png_all" || ! report_run_logged "$REPORT_DOT_BIN" -Tpng "$dot_internal" -o "$png_internal"; then
      error_echo "Graphviz PNG 生成失败；已生成的 Markdown / HTML 保留。"
      return 1
    fi
    if [[ "$(/usr/bin/file -b --mime-type "$png_all")" != image/png ||
            "$(/usr/bin/file -b --mime-type "$png_internal")" != image/png ]]; then
      error_echo "Graphviz 未生成完整 PNG 产物；已生成的 Markdown / HTML 保留。"
      return 1
    fi

    warm_echo ""
    REPORT_PNG_GENERATED=1
    success_echo "已生成 Graphviz PNG："
    [[ -f "$png_all" ]] && color_echo "$png_all"
    [[ -f "$png_internal" ]] && color_echo "$png_internal"
  else
    warn_echo "本次没有可用的 dot，未更新 PNG，仍可查看 Markdown 和 HTML。"
  fi
}

# ✅ 打开主要产物
open_outputs() {
  local report_dir="$1"
  local md_file="$report_dir/PodspecDependencies.md"
  local html_file="$report_dir/PodspecDependencies_interactive.html"
  local png_internal="$report_dir/PodspecDependencies_internal.png"

  local open_choice=""
  jobs_prompt_output print -n -r -- "是否打开生成的报告？直接回车跳过；输入任意字符打开："
  if ! IFS= read -r open_choice || [[ -z "${open_choice}" ]]; then
    note_echo "报告保留在：$report_dir"
    return 0
  fi

  [[ -f "$html_file" ]] && open "$html_file"
  [[ -f "$md_file" ]] && open "$md_file"
  (( REPORT_PNG_GENERATED == 1 )) && [[ -f "$png_internal" ]] && open "$png_internal"

  warm_echo ""
  success_echo "报告已生成：$report_dir"
  warm_echo ""
  note_echo "推荐先看动态 HTML：$html_file（已内置 2D / 3D 视图切换）"
}

# ✅ 主流程
# 先展示用途并确认，输入结束和无终端均不得开始写入。
show_script_intro_and_wait() {
  print_banner
  if is_truthy "${JOBS_POD_INSTALL_PURE:-}" || is_truthy "${JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS:-}"; then
    print -r -- "已跳过可选依赖报告。"
    exit 0
  fi
  case "${JOBS_POD_INSTALL_INTERACTION:-interactive}" in
    skip) print -r -- "已显式跳过依赖报告。"; exit 0 ;;
    check-only)
      print_readme "skip"
      detect_target_dir_from_script_location || exit 1
      exit 0
      ;;
    interactive) ;;
    *) print -r -- "错误：无效的 JOBS_POD_INSTALL_INTERACTION。"; exit 2 ;;
  esac
  if [[ ! -t 0 ]]; then
    print -r -- "当前无可交互终端，已跳过报告生成；请在终端运行。"
    exit 0
  fi
  print_readme "wait"
}
# 确认后初始化日志，并自动定位工程或接受用户拖入目录。
initialize_report_runtime() {
  setopt NO_NOMATCH
  set -u
  if [[ -L "$LOG_FILE" || ( -e "$LOG_FILE" && ! -f "$LOG_FILE" ) ]]; then
    print -r -- "日志路径不是普通文件，已停止：$LOG_FILE"
    exit 1
  fi
  : > "$LOG_FILE" || exit 1
  LOG_READY=1
  while ! detect_target_dir_from_script_location; do
    local target_result=0
    prompt_target_dir || target_result=$?
    case "$target_result" in
      0) break ;;
      10) show_script_intro_and_wait ;;
      *) return "$target_result" ;;
    esac
  done
}
# 使用现有生成器更新 Markdown、HTML 及可选 PNG。
generate_dependency_reports() {
  local target_dir="$SELECTED_TARGET_DIR"
  local report_dir=""
  local generator=""
  local tool_status=0 REPORT_DOT_BIN="" REPORT_PNG_GENERATED=0
  ensure_graphviz || tool_status=$?
  if (( tool_status != 0 )); then
    warn_echo "工具安装 / 维护未完成；仍生成 Markdown 和 HTML，并按本机 dot 的真实可用性生成 PNG。"
  fi
  report_dir="$(prepare_report_dir "$target_dir")" || return 1
  generator="$report_dir/.generate_podspec_dependency_report.rb"
  write_generator_script "$generator" || return 1
  run_generator "$generator" "$target_dir" "$report_dir" || return 1
  generate_graphviz_png "$report_dir" || return 1
  open_outputs "$report_dir"
  if (( tool_status != 0 )); then
    warn_echo "报告生成已结束，但工具维护未完成；保留失败状态 $tool_status，请按前述网络 / 命令提示重试。"
  fi
  return "$tool_status"
}
# 编排交互确认、运行准备和报告生成。
main() {
  show_script_intro_and_wait # 展示内置说明，无确认不写文件。
  initialize_report_runtime || return $? # 确认后初始化日志并定位工程。
  generate_dependency_reports # 保留工具选择，生成全部既有报告。
}

main "$@"
