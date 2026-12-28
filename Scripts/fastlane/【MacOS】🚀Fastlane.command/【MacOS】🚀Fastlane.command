#!/bin/zsh
# 脚本自述：
# - 脚本名称：Fastlane 任务菜单
# - 核心用途：按工程读取本地任务清单，运行一次 Fastlane。
# - 影响范围：测试和构建可写入缓存、报告及产物，不自动初始化或上传。
# - 运行提示：双击后按回车继续，方向键选择，Esc 取消。--help 查看直接调用方式。
# shell: zsh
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

typeset -r ENTRY_PATH="${0:A}"
typeset SCRIPT_DIR LOG_FILE PROJECT_ROOT LANE_DIR PROJECT_KEY REQUEST LANE_NAME FZF_BIN
typeset TITLE GREEN RED RESET SELECTION
typeset -i PARENT=0
typeset -a PROJECTS TASKS RUNNER
# 确认展示端支持颜色。子进程和日志使用纯文本。
jobs_fastlane_colors() {
  TITLE='' GREEN='' RED='' RESET=''
  if [[ -t 1 && -n "$TERM" && "$TERM" != dumb && -z ${NO_COLOR+x} &&
        ${PLAIN_OUTPUT:-0} != 1 && ${IS_SOURCETREE_RUNTIME:-0} != 1 ]]; then
    TITLE=$'\033[1;32m' GREEN=$'\033[0;32m' RED=$'\033[1;31m' RESET=$'\033[0m'
  fi
}
# 普通双击只接受空回车，显式命令行任务不重复询问。
show_script_intro_and_wait() {
  jobs_fastlane_colors
  printf '%s%s%s\n' "$TITLE" 'Fastlane · 本地工程任务' "$RESET" \
    "$GREEN" '选择一项任务。测试和构建会产生缓存或文件，签名只使用本机已有配置。' "$RESET" \
    "$GREEN" '不自动初始化或上传。依赖和构建任务可能联网。Esc 退出菜单，Ctrl+C 中止。运行日志放在系统临时目录。' "$RESET"
  (( $# == 0 )) || return 0
  if [[ ! -t 0 || ! -t 1 || ${IS_SOURCETREE_RUNTIME:-0} == 1 ]]; then
    print -u2 '双击菜单需要交互终端。自动化请显式传入 --help 中的参数。'
    return 64
  fi
  trap 'exit 130' INT
  local answer
  while true; do
    printf '%s按回车继续，Ctrl+C 取消。%s' "$RED" "$RESET"
    IFS= read -r answer || return 130
    [[ -z "$answer" ]] && return 0
  done
}
# 两种布局共用同一实现，独立子仓不需要父仓或 Git。
initialize_runtime() {
  setopt NO_NOMATCH PIPE_FAIL
  jobs_fastlane_colors
  SCRIPT_DIR="${ENTRY_PATH:h}"
  LANE_DIR="${SCRIPT_DIR:h}"
  PROJECT_ROOT="${LANE_DIR:h:h}"
  PROJECT_KEY="${PROJECT_ROOT:t}"
  if [[ ${LANE_DIR:h:t} == .Scripts ]]; then
    PARENT=1
    PROJECT_KEY=''
  fi
  local prefix
  for prefix in /opt/homebrew/bin /usr/local/bin; do
    [[ -d "$prefix" && ":$PATH:" != *":$prefix:"* ]] && path+=("$prefix")
  done
  export PATH
  trap 'exit 130' INT
  trap 'exit 143' TERM
}
# 明确区分工具版本和项目版本。
jobs_fastlane_usage() {
  local prefix=''
  if (( PARENT )); then
    print -r -- '  --projects                 列出登记的工程及可用状态'
    prefix='--project OC '
  fi
  printf '  %s--list           查看本地任务，无需启动 Fastlane\n' "$prefix"
  printf '  %s--lanes          读取 Fastfile 中的实际任务\n' "$prefix"
  printf '  %s--version        查看 Fastlane 版本\n' "$prefix"
  printf '  %s--run version    读取工程版本\n' "$prefix"
  printf '  %s--run check      检查工程环境，其余任务以 --list 为准\n' "$prefix"
  print -r -- '  --help                     查看帮助。无参数打开交互菜单'
}
# 只认可父仓登记的直属项目路径，未检出的项目仍可在清单中识别。
jobs_fastlane_projects() {
  local rows line relative key note
  rows=$(git config --file "$PROJECT_ROOT/.gitmodules" --get-regexp '^submodule\..*\.path$') || return 66
  for line in "${(@f)rows}"; do
    relative="${line#* }"
    [[ "$relative" =~ '^JobsBaseConfig@Jobs[A-Za-z0-9]+BaseConfigDemo$' ]] || continue
    key="${relative#JobsBaseConfig@Jobs}"
    key="${key%BaseConfigDemo}"
    note="$relative"
    [[ -f "$PROJECT_ROOT/$relative/Scripts/fastlane/tasks.tsv" ]] || note="未就绪 · $relative"
    PROJECTS+=("$key"$'\t'"$note")
  done
  (( $#PROJECTS )) || { print -u2 '未发现已登记的子工程。'; return 66; }
}
# 参数必须完整，禁止自由透传 fastlane 子命令、环境文件或 shell 片段。
jobs_fastlane_parse() {
  if (( $# == 1 )) && [[ $1 == --help || $1 == -h ]]; then
    REQUEST=help
    return 0
  fi
  if (( PARENT )); then
    jobs_fastlane_projects || return $?
    if (( $# == 1 )) && [[ $1 == --projects ]]; then
      REQUEST=projects
      return 0
    fi
    if (( $# )); then
      [[ $1 == --project && $# -ge 3 ]] || return 64
      PROJECT_KEY="$2"
      shift 2
    fi
  fi
  case "$#:$1" in
    0:) REQUEST=menu ;;
    1:--list) REQUEST=list ;;
    1:--lanes) REQUEST=lanes ;;
    1:--version) REQUEST=tool ;;
    2:--run) REQUEST=run; LANE_NAME="$2" ;;
    *) return 64 ;;
  esac
}
# 精确匹配工程短名，并防止目录链接越出选定的工程。
jobs_fastlane_directory() {
  local row candidate=''
  if (( PARENT )); then
    for row in "${PROJECTS[@]}"; do
      if [[ ${row%%$'\t'*} == "$PROJECT_KEY" ]]; then
        candidate="$PROJECT_ROOT/JobsBaseConfig@Jobs${PROJECT_KEY}BaseConfigDemo/Scripts/fastlane"
        break
      fi
    done
    [[ -n "$candidate" && ${candidate:A} == "$candidate" ]] || {
      print -u2 '工程名无效或目标路径越界，请先查看 --projects。'
      return 64
    }
    LANE_DIR="$candidate"
  fi
  if [[ ! -r "$LANE_DIR/tasks.tsv" || ! -f "$LANE_DIR/Fastfile" ]]; then
    print -u2 -r -- "缺少 Fastfile 或任务清单，请核对子仓检出与配置目录 $LANE_DIR"
    return 66
  fi
}
# 任务清单只提供名字和说明，业务实现由 Fastfile 管理。
jobs_fastlane_tasks() {
  local name label rest seen=':'
  TASKS=()
  while IFS=$'\t' read -r name label rest || [[ -n "$name$label$rest" ]]; do
    if [[ ! "$name" =~ '^[a-z][a-z0-9_]*$' || -z "$label" || -n "$rest" ||
          "$seen" == *":$name:"* ]]; then
      print -u2 -r -- "任务清单格式错误或有重名项 $LANE_DIR/tasks.tsv"
      return 65
    fi
    seen+="$name:"
    TASKS+=("$name"$'\t'"$label")
  done < "$LANE_DIR/tasks.tsv"
  (( $#TASKS )) || { print -u2 '任务清单为空。'; return 65; }
}
# 使用实际可执行路径，失败时不代选默认任务。
jobs_fastlane_picker() {
  local heading="$1" response code version
  local -a colors
  shift
  FZF_BIN=$(whence -p fzf) || { print -u2 '菜单需要 fzf，请用 brew install fzf 安装，或使用 --run。'; return 69; }
  version=$("$FZF_BIN" --version) || return 69
  print -r -- "fzf · $FZF_BIN · $version"
  colors=(--no-color)
  [[ -z "$RED" ]] || colors=(--color=header:bold:red,prompt:bold:red)
  response=$(printf '%s\n' "$@" | FZF_DEFAULT_OPTS='' FZF_DEFAULT_OPTS_FILE='' "$FZF_BIN" \
    --layout=reverse --no-multi --no-sort --cycle --height=80% \
    --header='↑/↓ 选择、回车确认、← 返回上一层、Esc 或 Ctrl+C 取消' \
    --prompt="$heading › " --bind=up:up,down:down --expect=left "${colors[@]}")
  code=$?
  [[ ${response%%$'\n'*} != left ]] || return 20
  case $code in
    0) SELECTION="${response##*$'\n'}"; SELECTION="${SELECTION%%$'\t'*}"
       [[ -n "$SELECTION" ]] || return 1 ;;
    1|130) return "$code" ;;
    *) print -u2 'fzf 选择失败。'; return 69 ;;
  esac
}
# 左方向键逐层返回，只有明确选择才进入执行阶段。
jobs_fastlane_menu() {
  local code
  while true; do
    if (( PARENT )); then
      jobs_fastlane_picker '选择工程' "${PROJECTS[@]}"
      code=$?
      if (( code == 20 )); then
        show_script_intro_and_wait || return $?
        continue
      fi
      (( code == 0 )) || return "$code"
      PROJECT_KEY="$SELECTION"
    fi
    jobs_fastlane_directory || return $?
    jobs_fastlane_tasks || return $?
    jobs_fastlane_picker "$PROJECT_KEY" "${TASKS[@]}" \
      $'--version\t查看 Fastlane 版本' $'--lanes\t列出 Fastfile 实际任务'
    code=$?
    if (( code == 20 )); then
      if (( ! PARENT )); then show_script_intro_and_wait || return $?; fi
      continue
    fi
    (( code == 0 )) || return "$code"
    case "$SELECTION" in
      --version) REQUEST=tool ;;
      --lanes) REQUEST=lanes ;;
      *) REQUEST=run; LANE_NAME="$SELECTION" ;;
    esac
    return 0
  done
}
# 清单精确匹配后才允许调用，无效参数不能启动交互或其它任务。
jobs_fastlane_request() {
  local row
  case "$REQUEST" in
    list) printf '%s\n' "${TASKS[@]}"; return 0 ;;
    lanes) LANE_NAME=lanes ;;
    tool) LANE_NAME=--version ;;
    run)
      for row in "${TASKS[@]}"; do
        if [[ ${row%%$'\t'*} == "$LANE_NAME" ]]; then
          print -r -- "任务 · $row"
          jobs_fastlane_execute
          return $?
        fi
      done
      print -u2 '未登记的任务，请先用 --list 查看。'
      return 64 ;;
  esac
  jobs_fastlane_execute
}
# 优先使用已安装的 Fastlane。显式锁定模式失败时不降级。
jobs_fastlane_runner() {
  local executable
  export FASTLANE_SKIP_DOCS=1 FASTLANE_OPT_OUT_USAGE=1 FASTLANE_SKIP_UPDATE_CHECK=1
  export FASTLANE_DISABLE_COLORS=1 FASTLANE_HIDE_CHANGELOG=1 SKIP_SLOW_FASTLANE_WARNING=1
  case "${JOBS_FASTLANE_BUNDLE:-0}" in
    0)
      executable=$(whence -p fastlane) || {
        print -u2 '未找到 Fastlane。请用 brew install fastlane 安装，或按说明使用 Bundler。'
        return 69
      }
      RUNNER=("$executable") ;;
    1)
      executable=$(whence -p bundle) || { print -u2 '未找到 Bundler。'; return 69; }
      [[ -f Gemfile && -f Gemfile.lock ]] || { print -u2 '缺少 Gemfile 或 Gemfile.lock。'; return 66; }
      export BUNDLE_GEMFILE="$LANE_DIR/Gemfile" BUNDLE_FROZEN=true BUNDLE_AUTO_INSTALL=false BUNDLE_DISABLE_VERSION_CHECK=true
      "$executable" check || { print -u2 '锁定依赖未就绪，请先检查 Ruby 环境并在配置目录执行 bundle install。'; return 69; }
      RUNNER=("$executable" exec fastlane) ;;
    *) print -u2 'JOBS_FASTLANE_BUNDLE 仅支持 0 或 1。'; return 64 ;;
  esac
}
# 按所选目录运行一次。只记录纯文本，保留业务退出码。
jobs_fastlane_execute() {
  local -a codes
  local result tint
  builtin cd -q -- "$LANE_DIR" || return 66
  jobs_fastlane_runner || return $?
  local log_dir="${TMPDIR:-/tmp}"
  LOG_FILE=$(umask 077; mktemp "${log_dir%/}/JobsFastlane.XXXXXXXX") || return 73
  printf '配置目录 · %s\n运行命令 · %s %s\n日志 · %s\n' \
    "$LANE_DIR" "${(j: :)RUNNER}" "$LANE_NAME" "$LOG_FILE" | /usr/bin/tee -a "$LOG_FILE" || return 74
  "${RUNNER[@]}" "$LANE_NAME" 2>&1 |
    LC_ALL=C /usr/bin/sed -lE $'s/\033\\[[0-9;?]*[ -/]*[@-~]//g' |
    /usr/bin/tee -a "$LOG_FILE"
  codes=("${pipestatus[@]}")
  result=$codes[1]
  tint=$GREEN
  (( result == 0 )) || tint=$RED
  printf 'Fastlane 退出码 %s%d%s\n' "$tint" "$result" "$RESET"
  if (( codes[2] || codes[3] )) || ! printf 'Fastlane 退出码 %d\n' "$result" >> "$LOG_FILE"; then
    print -u2 '日志写入不完整。'
    (( result )) || return 74
  fi
  return "$result"
}
# 交互、帮助和脚本调用共用任务校验。
jobs_fastlane_dispatch() {
  local code
  jobs_fastlane_parse "$@" || { code=$?; jobs_fastlane_usage >&2; return "$code"; }
  case "$REQUEST" in
    help) jobs_fastlane_usage; return 0 ;;
    projects) printf '%s\n' "${PROJECTS[@]}"; return 0 ;;
    menu) jobs_fastlane_menu || return $? ;;
    *) jobs_fastlane_directory || return $?
       jobs_fastlane_tasks || return $? ;;
  esac
  jobs_fastlane_request
}
# 保持入口和交互顺序一致。
main() {
  show_script_intro_and_wait "$@" || return $? # 说明用途并等待交互确认。
  initialize_runtime || return $? # 设置路径、终端与信号处理。
  jobs_fastlane_dispatch "$@" # 解析清单并转交本次任务。
}
main "$@"
