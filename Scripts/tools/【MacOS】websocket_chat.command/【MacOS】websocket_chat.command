#!/bin/zsh -f
# 脚本自述：
# - 脚本名称：【MacOS】websocket_chat.command
# - 核心用途：体检 Dart 环境，在终端启动 WebSocket 局域网互聊。
# - 影响范围：监听局域网端口。只有确认安装后才向用户目录写入 Dart SDK。
# - 运行提示：回车开始，关闭本终端或按 Ctrl+C 停止。--check 只做体检，--help 查看用法。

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
    jobs_style_original_rows=''
    jobs_style_applied_rows=''
    jobs_style_changed=0
    jobs_style_applied_complete=0
    jobs_style_query_active=0
    jobs_style_recovery=''
    jobs_style_exit_status=0
    jobs_style_esc=$(printf '\033')
    jobs_style_bel=$(printf '\007')
    # 完整颜色帧有界重发；设置核验与退出恢复容忍帧外回车和明确方向键。
    jobs_terminal_style_query() {
        jobs_style_query_key=$1
        jobs_style_reply=''
        jobs_style_query_buffer=''
        jobs_style_query_target_reply=''
        jobs_style_query_target_normalized=''
        jobs_style_query_target_rgb=''
        jobs_style_query_st="${jobs_style_esc}\\"
        jobs_style_query_stale_count=0
        jobs_style_query_phase=${2:-strict}
        jobs_style_query_cr=$(printf '\r')
        jobs_style_query_lf=$(printf '\n.')
        jobs_style_query_lf=${jobs_style_query_lf%.}
        jobs_style_query_failure='未收到目标颜色的完整答复（最多 3 次查询，每次约 2 秒）'
        for jobs_style_query_round in 1 2 3; do
            printf '\033]%s;?\007' "$jobs_style_query_key" > /dev/tty || {
                jobs_style_query_failure='无法向原终端发送配色查询'
                return 1
            }
            for jobs_style_attempt in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20; do
                # 哨兵保留末尾换行，不能把只有回车的键盘输入误当成无答复。
                jobs_style_piece=$(dd bs=256 count=1 2>/dev/null < /dev/tty; printf '.')
                jobs_style_piece=${jobs_style_piece%.}
                jobs_style_query_buffer=$jobs_style_query_buffer$jobs_style_piece
                while [ -n "$jobs_style_query_buffer" ]; do
                    # 设置核验与退出恢复阶段允许帧外的明确控制键，普通文字仍然失败。
                    if [ "$jobs_style_query_phase" = cleanup ] || [ "$jobs_style_query_phase" = applied ]; then
                        jobs_style_query_control_sequence=''
                        jobs_style_query_control_partial=0
                        case $jobs_style_query_buffer in
                            "$jobs_style_query_cr"*) jobs_style_query_control_sequence=$jobs_style_query_cr ;;
                            "$jobs_style_query_lf"*) jobs_style_query_control_sequence=$jobs_style_query_lf ;;
                        esac
                        if [ -z "$jobs_style_query_control_sequence" ]; then
                            for jobs_style_query_direction in A B C D; do
                                for jobs_style_query_control_candidate in \
                                    "${jobs_style_esc}[${jobs_style_query_direction}" \
                                    "${jobs_style_esc}O${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;2${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;3${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;4${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;5${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;6${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;7${jobs_style_query_direction}" \
                                    "${jobs_style_esc}[1;8${jobs_style_query_direction}"; do
                                    case $jobs_style_query_buffer in
                                        "$jobs_style_query_control_candidate"*)
                                            jobs_style_query_control_sequence=$jobs_style_query_control_candidate
                                            break 2
                                            ;;
                                    esac
                                    case $jobs_style_query_control_candidate in
                                        "$jobs_style_query_buffer"*) jobs_style_query_control_partial=1 ;;
                                    esac
                                done
                            done
                        fi
                        if [ -n "$jobs_style_query_control_sequence" ]; then
                            jobs_style_phase_control_keys=$(( ${jobs_style_phase_control_keys:-0} + 1 ))
                            if [ "$jobs_style_phase_control_keys" -gt 64 ]; then
                                jobs_style_query_failure='本阶段已识别控制键超过 64 个，已停止自动恢复'
                                return 1
                            fi
                            jobs_style_query_buffer=${jobs_style_query_buffer#"$jobs_style_query_control_sequence"}
                            continue
                        fi
                        if [ "$jobs_style_query_control_partial" = 1 ]; then
                            break
                        fi
                    fi
                    case $jobs_style_query_buffer in
                        "$jobs_style_esc"|"$jobs_style_esc]") break ;;
                        "$jobs_style_esc]"*) ;;
                        *) jobs_style_query_failure='收到非配色查询输入，已停止读取'; return 1 ;;
                    esac
                    jobs_style_query_head=''
                    jobs_style_query_terminator=''
                    case $jobs_style_query_buffer in
                        *"$jobs_style_bel"*)
                            jobs_style_query_head=${jobs_style_query_buffer%%"$jobs_style_bel"*}
                            jobs_style_query_terminator=$jobs_style_bel
                            ;;
                    esac
                    case $jobs_style_query_buffer in
                        *"$jobs_style_query_st"*)
                            jobs_style_query_st_head=${jobs_style_query_buffer%%"$jobs_style_query_st"*}
                            if [ -z "$jobs_style_query_terminator" ] ||
                               [ "${#jobs_style_query_st_head}" -lt "${#jobs_style_query_head}" ]; then
                                jobs_style_query_head=$jobs_style_query_st_head
                                jobs_style_query_terminator=$jobs_style_query_st
                            fi
                            ;;
                    esac
                    [ -n "$jobs_style_query_terminator" ] || break
                    jobs_style_query_frame=$jobs_style_query_head$jobs_style_query_terminator
                    jobs_style_query_buffer=${jobs_style_query_buffer#"$jobs_style_query_frame"}
                    jobs_style_query_body=${jobs_style_query_head#"$jobs_style_esc]"}
                    case $jobs_style_query_body in
                        *';rgb:'*) ;;
                        *) jobs_style_query_failure='配色答复格式或 RGB 数据无效'; return 1 ;;
                    esac
                    jobs_style_query_frame_key=${jobs_style_query_body%%';rgb:'*}
                    case $jobs_style_query_frame_key in
                        10|11|12|'4;'[0-9]|'4;1'[0-5]) ;;
                        *) jobs_style_query_failure='收到不属于本次颜色协议的答复'; return 1 ;;
                    esac
                    jobs_style_query_frame_rgb=${jobs_style_query_body#"$jobs_style_query_frame_key;rgb:"}
                    jobs_style_query_frame_normalized=$(printf '%s\n' "$jobs_style_query_frame_rgb" | LC_ALL=C awk -F/ '
                        BEGIN { valid = 1 }
                        NR != 1 || NF != 3 { valid = 0; exit }
                        {
                            for (i = 1; i <= 3; i++) {
                                h = tolower($i)
                                if (length(h) < 1 || length(h) > 4 || h ~ /[^0-9a-f]/) {
                                    valid = 0
                                    exit
                                }
                                n = 0
                                for (j = 1; j <= length(h); j++) n = n * 16 + index("0123456789abcdef", substr(h, j, 1)) - 1
                                value[i] = int(n * 65535 / (16 ^ length(h) - 1) + 0.5)
                            }
                        }
                        END {
                            if (!valid || NR != 1) exit 1
                            printf "%d/%d/%d", value[1], value[2], value[3]
                        }
                    ')
                    if [ -z "$jobs_style_query_frame_normalized" ]; then
                        jobs_style_query_failure='配色答复格式或 RGB 数据无效'
                        return 1
                    fi
                    if [ "$jobs_style_query_frame_key" = "$jobs_style_query_key" ]; then
                        if [ -n "$jobs_style_query_target_reply" ] &&
                           [ "$jobs_style_query_target_normalized" != "$jobs_style_query_frame_normalized" ]; then
                            jobs_style_query_failure='同一颜色的重复答复不一致，已停止自动恢复'
                            return 1
                        fi
                        jobs_style_query_target_reply=$jobs_style_query_frame
                        jobs_style_query_target_normalized=$jobs_style_query_frame_normalized
                        jobs_style_query_target_rgb=$jobs_style_query_frame_rgb
                    else
                        jobs_style_query_stale_count=$((jobs_style_query_stale_count + 1))
                        if [ "$jobs_style_query_stale_count" -gt 128 ]; then
                            jobs_style_query_failure='收到过多旧颜色答复，已停止读取'
                            return 1
                        fi
                    fi
                done
                if [ -n "$jobs_style_query_target_reply" ] && [ -z "$jobs_style_query_buffer" ]; then
                    jobs_style_reply=$jobs_style_query_target_reply
                    jobs_style_normalized=$jobs_style_query_target_normalized
                    jobs_style_rgb=$jobs_style_query_target_rgb
                    return 0
                fi
            done
            # 残缺帧不能通过重发拼成另一个答复，更不能被当成键盘空输入。
            if [ -n "$jobs_style_query_buffer" ]; then
                jobs_style_query_failure='配色答复帧不完整，已停止自动恢复'
                return 1
            fi
        done
        return 1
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
    # 核验中断时重新读取当前值，只撤回仍等于本轮目标值的颜色。
    jobs_terminal_style_rollback() {
        jobs_style_rollback_issue='无法读取或设置原终端输入模式'
        jobs_style_rollback_safe=''
        jobs_style_rollback_conflicts=''
        jobs_style_phase_control_keys=0
        jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_style_stty=''
        if [ -n "$jobs_style_stty" ] && stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
            jobs_style_query_active=1
            jobs_style_rollback_ok=1
            while IFS='|' read -r jobs_style_key jobs_style_original_normalized jobs_style_original; do
                [ -n "$jobs_style_key" ] || continue
                if ! jobs_terminal_style_query "$jobs_style_key" cleanup; then
                    jobs_style_rollback_ok=0
                    jobs_style_rollback_issue="回退颜色项 $jobs_style_key：$jobs_style_query_failure"
                    break
                fi
                if [ "$jobs_style_normalized" = "$jobs_style_original_normalized" ]; then
                    continue
                elif jobs_terminal_style_accepts_target "$jobs_style_key"; then
                    jobs_style_rollback_safe=$jobs_style_rollback_safe$jobs_style_original
                else
                    jobs_style_rollback_conflicts="$jobs_style_rollback_conflicts $jobs_style_key"
                fi
            done <<JOBS_STYLE_ROLLBACK
$jobs_style_original_rows
JOBS_STYLE_ROLLBACK
            stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_rollback_ok=0; jobs_style_rollback_issue='无法恢复原终端输入模式'; }
            jobs_style_query_active=0
            if [ "$jobs_style_rollback_ok" = 1 ] && printf '%s\033[0m' "$jobs_style_rollback_safe" > /dev/tty; then
                if [ -z "$jobs_style_rollback_conflicts" ]; then
                    rm -f "$jobs_style_recovery"
                    rmdir "${jobs_style_recovery%/*}" 2>/dev/null || :
                    return 0
                fi
                printf '检测到运行期间的配色变更，已保留这些项：%s\n' "$jobs_style_rollback_conflicts" >&2
                jobs_style_rollback_issue="核验中断后检测到其它配色变更：$jobs_style_rollback_conflicts"
            fi
        fi
        printf '终端配色未能安全自动恢复（%s）；确认覆盖当前配色后可运行：sh "%s"\n' "$jobs_style_rollback_issue" "$jobs_style_recovery" >&2
        return 1
    }
    # 检测到后续改色时只恢复仍由本次保护持有的项，保留独立恢复入口。
    jobs_terminal_style_cleanup() {
        jobs_style_result=$1
        trap '' HUP INT TERM
        if [ "$jobs_style_query_active" = 1 ]; then
            stty "$jobs_style_stty" 2>/dev/null < /dev/tty || :
            jobs_style_query_active=0
        fi
        if [ "$jobs_style_changed" = 1 ] && [ "$jobs_style_applied_complete" != 1 ]; then
            if jobs_terminal_style_rollback; then
                jobs_style_changed=0
            else
                [ "$jobs_style_result" -ne 0 ] || jobs_style_result=1
            fi
            if [ "${2:-}" = continue ]; then
                jobs_style_cleanup_status=$jobs_style_result
                return 0
            fi
            exit "$jobs_style_result"
        fi
        if [ "$jobs_style_changed" = 1 ]; then
            jobs_style_cleanup_ok=0
            jobs_style_cleanup_issue='无法读取或设置原终端输入模式，或临时配色未完成核验'
            jobs_style_conflicts=''
            jobs_style_restore_safe=''
            jobs_style_phase_control_keys=0
            if [ "$jobs_style_applied_complete" = 1 ]; then
                jobs_style_stty=$(stty -g 2>/dev/null < /dev/tty) || jobs_style_stty=''
                if [ -n "$jobs_style_stty" ] && stty -echo -icanon min 0 time 1 2>/dev/null < /dev/tty; then
                    jobs_style_query_active=1
                    jobs_style_cleanup_ok=1
                    while IFS='|' read -r jobs_style_key jobs_style_expected jobs_style_original; do
                        [ -n "$jobs_style_key" ] || continue
                        if ! jobs_terminal_style_query "$jobs_style_key" cleanup; then
                            jobs_style_cleanup_ok=0
                            jobs_style_cleanup_issue="颜色项 $jobs_style_key：$jobs_style_query_failure"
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
                    stty "$jobs_style_stty" 2>/dev/null < /dev/tty || { jobs_style_cleanup_ok=0; jobs_style_cleanup_issue='无法恢复原终端输入模式'; }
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
                printf '终端配色未能安全自动恢复（%s）；确认覆盖当前配色后可运行：sh "%s"\n' "$jobs_style_cleanup_issue" "$jobs_style_recovery" >&2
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
    trap 'jobs_style_exit_status=129; jobs_terminal_style_cleanup 129 continue; jobs_style_changed=0; exit 129' HUP
    trap 'jobs_style_exit_status=130; jobs_terminal_style_cleanup 130 continue; jobs_style_changed=0; exit 130' INT
    trap 'jobs_style_exit_status=143; jobs_terminal_style_cleanup 143 continue; jobs_style_changed=0; exit 143' TERM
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
        jobs_style_original_rows="$jobs_style_original_rows$jobs_style_key|$jobs_style_normalized|$jobs_style_reply
"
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
        printf 'printf '\''本操作会覆盖此终端当前配色。确认恢复脚本启动前的配色，请输入 YES：'\'' >&2\n'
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
    jobs_style_phase_control_keys=0
    while IFS='|' read -r jobs_style_key jobs_style_original; do
        [ -n "$jobs_style_key" ] || continue
        if ! jobs_terminal_style_query "$jobs_style_key" applied; then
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
        printf '临时配色核验失败（颜色项 %s：%s），正在核对原色恢复。\n' "$jobs_style_key" "$jobs_style_query_failure" >&2
        jobs_terminal_style_cleanup 0 continue
        jobs_style_changed=0
        if [ "$jobs_style_cleanup_status" != 0 ]; then
            jobs_style_exit_status=1
            exit 1
        fi
        trap 'jobs_style_exit_status=129; jobs_terminal_style_cleanup 129 continue; jobs_style_changed=0; exit 129' HUP
        trap 'jobs_style_exit_status=130; jobs_terminal_style_cleanup 130 continue; jobs_style_changed=0; exit 130' INT
        trap 'jobs_style_exit_status=143; jobs_terminal_style_cleanup 143 continue; jobs_style_changed=0; exit 143' TERM
        printf '%s\n' '已恢复原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    if [ "$jobs_style_targets_ok" != 1 ]; then
        jobs_terminal_style_cleanup 0 continue
        jobs_style_changed=0
        if [ "$jobs_style_cleanup_status" != 0 ]; then
            jobs_style_exit_status=1
            exit 1
        fi
        trap 'jobs_style_exit_status=129; jobs_terminal_style_cleanup 129 continue; jobs_style_changed=0; exit 129' HUP
        trap 'jobs_style_exit_status=130; jobs_terminal_style_cleanup 130 continue; jobs_style_changed=0; exit 130' INT
        trap 'jobs_style_exit_status=143; jobs_terminal_style_cleanup 143 continue; jobs_style_changed=0; exit 143' TERM
        printf '%s\n' '终端未接受本次配色，已恢复原配色并使用纯文本。' >&2
        jobs_terminal_style_plain "$@"
    fi
    jobs_style_applied_complete=1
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
    jobs_terminal_style_run /bin/zsh -f "$jobs_style_bootstrap_script" "$@"
    jobs_style_bootstrap_result=$?
    exit "$jobs_style_bootstrap_result"
}
jobs_terminal_style_bootstrap "$0" "$@"
# <<< Jobs terminal style protection v1 <<<

supports_color() {
    [[ -t 1 && -n ${TERM:-} && $TERM != dumb && ${NO_COLOR+x} != x && ${PLAIN_OUTPUT:-0} != 1 ]]
}

show() {
    local style="$1"
    local line="$2"
    if supports_color; then
        printf '\033[%sm%s\033[0m\n' "$style" "$line"
    else
        printf '%s\n' "$line"
    fi
}

show_url() {
    if supports_color; then
        printf '\033[32;4m%s\033[0m\n' "$1"
    else
        printf '%s\n' "$1"
    fi
}

show_script_intro_and_wait() {
    local mode="$1"
    local answer
    show '1;32' 'WebSocket 局域网互聊'
    show '0;32' '1、在电脑终端和同一 Wi-Fi 的手机 Demo 之间互发文字。'
    show '0;32' '2、先体检 Dart。缺少可用 SDK 时，只有单独确认后才下载到本用户目录。'
    show '0;32' '3、连接地址和消息显示在当前终端。按 Ctrl+C 停止服务。'

    [[ $mode == run ]] || return 0
    if [[ ! -t 0 ]]; then
        show '1;31' '✖ 请在交互终端运行并按回车，或使用 --check 只做体检。' >&2
        return 64
    fi
    show '1;32' '关闭此运行终端，服务将结束'
    local intro_input
    while true; do
      if [[ -t 0 && -t 2 && -n "${TERM:-}" && "$TERM" != dumb && -z "${NO_COLOR+x}" &&
            "${PLAIN_OUTPUT:-0}" != 1 && "${JOBS_PLAIN_OUTPUT:-0}" != 1 && "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]] &&
         ! /usr/bin/env | LC_ALL=C /usr/bin/grep -iE '^(SOURCETREE|SOURCE_TREE)' >/dev/null; then
        printf '\033[1;31m%s\033[0m' '按回车继续，Ctrl+C 取消。' >&2
      else
        printf '%s' '按回车继续，Ctrl+C 取消。' >&2
      fi
      IFS= read -r intro_input || return 130
      [[ -z "$intro_input" ]] && break
    done
}

usage() {
    printf '%s\n' '用法：【MacOS】websocket_chat.command [端口 1–65535]' \
        '       【MacOS】websocket_chat.command --check' \
        '       【MacOS】websocket_chat.command --help'
}

dart_version() {
    local executable="$1"
    local result
    local version_pattern='^Dart SDK version: ([0-9]+)\.[0-9]+\.[0-9]+'
    [[ -f $executable && -x $executable ]] || return 1
    result=$(DART_SUPPRESS_ANALYTICS=true "$executable" --version 2>&1) || return 1
    [[ $result =~ $version_pattern ]] || return 1
    (( match[1] >= 3 )) || return 1
    printf '%s\n' "$result"
}

select_dart() {
    local candidate resolved binary candidate_version directory
    local -a candidates managed_binaries
    for directory in "${path[@]}"; do
        [[ -n $directory ]] || continue
        candidates+=("$directory/dart" "$directory/flutter")
    done
    managed_binaries=("$sdk_store"/dart-*/bin/dart(N.om))
    candidates+=(
        /opt/homebrew/bin/dart /opt/homebrew/bin/flutter
        /usr/local/bin/dart /usr/local/bin/flutter
        "${managed_binaries[@]}"
    )

    for candidate in "${candidates[@]}"; do
        [[ -f $candidate && -x $candidate ]] || continue
        resolved="${candidate:A}"
        binary="$resolved"
        if [[ ${candidate:t} == flutter || -f "${resolved:h}/flutter" ]]; then
            binary="${resolved:h}/cache/dart-sdk/bin/dart"
        fi
        if candidate_version=$(dart_version "$binary"); then
            dart_binary="$binary"
            dart_version_text="$candidate_version"
            return 0
        fi
    done
    return 1
}

# 只在用户确认安装后查询地区。出口信息异常时仅保留官方地址。
dart_download_region() {
    local region="${JOBS_DOWNLOAD_REGION:-}"
    if [[ -z "$region" ]]; then
        region="$(
            setopt PIPE_FAIL
            /usr/bin/curl -q -fsS --connect-timeout 2 --max-time 3 --max-filesize 4096 \
                https://www.cloudflare.com/cdn-cgi/trace 2>/dev/null |
                LC_ALL=C /usr/bin/awk '/^loc=/ {n++; if ($0 ~ /^loc=[A-Z][A-Z]$/) code=substr($0,5)} END {if (n==1) print code}'
        )" || region=''
    fi
    case "$region" in
        CN|cn) print -r -- CN ;;
        ''|XX|T1) print -r -- unknown ;;
        [A-Z][A-Z]|overseas|OVERSEAS) print -r -- overseas ;;
        *) print -r -- unknown ;;
    esac
}

# 仅接受实际 ZIP 起始片段。跳转页的响应头不参与最终校验。
probe_dart_archive() (
    local url="$1" sample="$2" metrics='' result=0
    ulimit -f 256
    metrics="$(/usr/bin/curl -fsSL --proto '=https' --proto-redir '=https' --connect-timeout 3 --max-time 8 \
        --range 0-65535 --max-filesize 65536 --header 'Accept-Encoding: identity' --dump-header "$sample.headers" \
        --output "$sample" --write-out '%{http_code} %{size_download} %{time_starttransfer} %{speed_download}' "$url")" || result=$?
    (( result == 0 )) || return "$result"
    [[ "$metrics" == '206 65536 '* && "$(/usr/bin/head -c 2 "$sample")" == PK ]] || return 1
    LC_ALL=C /usr/bin/awk '
        /^HTTP\// {ok=0}
        tolower($1)=="content-range:" && $2=="bytes" && $3 ~ /^0-65535\/[0-9]+\r?$/ {
            split($3, limits, "/"); ok=(limits[2]+0 > 65536)
        }
        END {exit !ok}' "$sample.headers" || return 1
    local code size ttfb speed
    read -r code size ttfb speed <<< "$metrics"
    show '0;34' "Dart SDK 样本 64 KiB，首字节 ${ttfb} 秒，${speed} B/s。"
)

# 版本、架构和摘要由官方确定。只有大包使用镜像，校验成功后才会解包。
download_dart_file() {
    local url="$1" output="$2" kind="$3" sha="${4:-}" candidate='' result=0 delay=2 value=''
    local -a urls options
    while true; do
        urls=("$url" "${url/storage.googleapis.com/storage-download.googleapis.com}")
        # 自定义 curl 配置可能包含认证信息，仅交给原站。
        if [[ -f "${CURL_HOME:-$HOME}/.curlrc" || -f "${XDG_CONFIG_HOME:-$HOME/.config}/curlrc" || -f "$HOME/.curlrc" ]]; then
            urls=("$url")
        elif [[ "$kind" == archive && "$region" == CN ]]; then
            urls=("${url/storage.googleapis.com/storage.flutter-io.cn}" "${urls[@]}")
        fi
        for candidate in "${urls[@]}"; do
            show_url "$candidate"
            result=0
            if [[ "$kind" == archive ]]; then
                probe_dart_archive "$candidate" "$output.sample" || result=$?
                options=(--speed-time 20 --speed-limit 65536)
                if (( result == 0 )); then
                    show '0;34' '正在下载 Dart SDK，连续 20 秒低于 64 KiB/s 时换源。'
                    options+=(--progress-bar)
                fi
            else
                options=(--silent --max-time 15 --max-filesize 8192)
            fi
            if (( result == 0 )); then
                /usr/bin/curl --fail --show-error --location --proto '=https' --proto-redir '=https' \
                    --connect-timeout 5 "${options[@]}" --output "$output" "$candidate" || result=$?
            fi
            case "$result" in
                0) ;;
                23|26|27|126|127|129|130|131|137|143) return "$result" ;;
                *) show '33' "⚠ Dart 请求失败（$result），将重新选路。" >&2; continue ;;
            esac
            case "$kind" in
                version)
                    value="$(/usr/bin/plutil -extract version raw -o - "$output" 2>/dev/null)" || value=''
                    [[ "$value" == <->.<->.<-> ]] && return 0 ;;
                checksum)
                    IFS=' ' read -r value _ < "$output"
                    [[ "$value" =~ '^[a-fA-F0-9]{64}$' ]] && return 0 ;;
                archive)
                    value="$(/usr/bin/shasum -a 256 "$output")" || return 1
                    [[ "${value%% *}" == "${sha:l}" ]] && return 0 ;;
            esac
            show '33' '⚠ Dart 版本信息或官方 SHA-256 校验失败，跳过该来源。' >&2
        done
        show '33' "⚠ 暂无可验证的下载来源，${delay} 秒后重试。按 Ctrl+C 取消。" >&2
        /bin/sleep "$delay" || return 130
        delay=$((delay < 15 ? delay * 2 : 30))
        region="$(dart_download_region)"
    done
}

install_dart_sdk() (
    umask 077
    local architecture sdk_version archive_url expected_checksum region
    local stage='' final_dir

    case "$(/usr/bin/uname -m)" in
        arm64) architecture=arm64 ;;
        x86_64) architecture=x64 ;;
        *) show '1;31' '✖ 仅支持在 Apple 芯片或 Intel Mac 自动安装 Dart。' >&2
           return 1 ;;
    esac

    /bin/mkdir -p -- "$sdk_store" || return 1
    stage=$(/usr/bin/mktemp -d "$sdk_store/.dart-install.XXXXXXXX") || return 1
    # 安装中断时只清理本次 mktemp 创建的目录。
    trap '[[ -n "$stage" && "$stage" == "$sdk_store"/.dart-install.* ]] && /bin/rm -rf -- "$stage"' EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM
    trap 'exit 129' HUP

    region="$(dart_download_region)"
    show '0;34' "Dart 下载出口地区 $region，正在核对官方稳定版。"
    download_dart_file "$archive_root/latest/VERSION" "$stage/version.json" version || return $?
    sdk_version="$(/usr/bin/plutil -extract version raw -o - "$stage/version.json")" || return 1
    final_dir="$sdk_store/dart-$sdk_version-$architecture.${stage##*.}"
    archive_url="$archive_root/$sdk_version/sdk/dartsdk-macos-$architecture-release.zip"
    show '0;34' "安装位置：$final_dir"
    download_dart_file "$archive_url.sha256sum" "$stage/archive.sha256" checksum || return $?
    IFS=' ' read -r expected_checksum _ < "$stage/archive.sha256"
    download_dart_file "$archive_url" "$stage/dart.zip" archive "$expected_checksum" || return $?

    /usr/bin/ditto -x -k "$stage/dart.zip" "$stage" || return 1
    if ! dart_version "$stage/dart-sdk/bin/dart" >/dev/null; then
        show '1;31' '✖ 解包后的 Dart SDK 无法运行。' >&2
        return 1
    fi
    /bin/mv -- "$stage/dart-sdk" "$final_dir" || return 1
    show '32' "✔ 已安装 Dart SDK：$final_dir"
)

check_environment() {
    local mode="$1"
    local answer
    if ! select_dart; then
        show '1;31' '✖ 未找到可运行的 Dart SDK 3 或更新版本。' >&2
        [[ $mode == run ]] || return 1
        show '0;34' "独立 SDK 保存到 $sdk_store。大陆出口优先从 CFUG 镜像获取归档，版本与 SHA-256 均以官方为准。"
        show_url "$archive_root"
        show '1;31' '输入 YES 安装（区分大小写），直接回车取消：'
        if ! IFS= read -r answer || [[ $answer != YES ]]; then
            show '33' '⚠ 已取消安装，服务未启动。'
            return 1
        fi
        local result=0
        install_dart_sdk || result=$?
        case "$result" in 129|130|131|137|143) return "$result" ;; esac
        if (( result != 0 )) || ! select_dart; then
            show '1;31' '✖ Dart SDK 安装或复检失败，服务未启动。' >&2
            return 1
        fi
    fi
    show '32' "✔ Dart 可用：$dart_version_text"
    show '0;34' "Dart 路径：$dart_binary"
}

main() {
    local mode=run
    case "${1:-}" in
        -h|--help) mode=help ;;
        --check) mode=check ;;
    esac
    show_script_intro_and_wait "$mode" || return $?
    if (( $# > 1 )) || { [[ $mode == run && $# -eq 1 ]] &&
        [[ $1 != <1-65535> || ${#1} -gt 5 ]]; }; then
        usage >&2
        return 64
    fi
    if [[ $mode == help ]]; then
        usage
        return 0
    fi

    local script_path="${(%):-%x}"
    local script_dir="${script_path:A:h}"
    local dart_source="$script_dir/websocket_chat.dart"
    local sdk_store="$HOME/Library/Application Support/JobsWebSocketChat/SDKs"
    local archive_root='https://storage.googleapis.com/dart-archive/channels/stable/release'
    local dart_binary='' dart_version_text=''
    if [[ ! -r $dart_source ]]; then
        show '1;31' "✖ 缺少配套脚本：$dart_source" >&2
        return 1
    fi

    # 复用健康的 SDK，或者在明确同意后安装并复检。
    check_environment "$mode" || return $?
    [[ $mode == check ]] && return 0

    # 在当前终端运行 Dart 服务，保留直接输入和退出码。
    exec env DART_SUPPRESS_ANALYTICS=true JOBS_WEBSOCKET_PARENT_PID="$PPID" \
        "$dart_binary" --disable-dart-dev "$dart_source" "$@"
}

main "$@"
