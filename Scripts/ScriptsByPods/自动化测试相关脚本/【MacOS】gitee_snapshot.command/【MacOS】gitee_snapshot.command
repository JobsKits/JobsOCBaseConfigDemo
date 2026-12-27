#!/bin/zsh
# shell: zsh
# 【MacOS】gitee_snapshot.command 管理本仓 main 的码云独立快照。
# --check 只读，--install 安装，--sync 补同步，--uninstall 撤回。本工具从不推送。
# Git 通过四个本地钩子调用已安装版本，不读取工作区脚本或临时索引。

typeset -r ENTRY_NAME="${0:t}" ENTRY_PATH="${0:A}"
typeset -r SCRIPT_DIR="${ENTRY_PATH:h}"
typeset -r DEV=refs/heads/main SNAP=refs/heads/Gitee@snapshot TRACK=refs/remotes/码云/main
typeset -r ZERO=0000000000000000000000000000000000000000
typeset -ar HOOKS=(post-commit post-merge post-rewrite pre-push)
typeset -ar KEYS=(
  remote.pushDefault branch.main.pushRemote remote.码云.push
  branch.Gitee@snapshot.remote branch.Gitee@snapshot.merge
  branch.Gitee@snapshot.pushRemote branch.Gitee@snapshot.jobsGiteeSnapshot
  jobs.giteeSnapshot.sourceBranch jobs.giteeSnapshot.snapshotBranch
  jobs.giteeSnapshot.remote jobs.giteeSnapshot.targetBranch jobs.giteeSnapshot.enabled
)
typeset -ar VALUES=(
  GitHub GitHub refs/heads/Gitee@snapshot:refs/heads/main
  码云 refs/heads/main 码云 true main Gitee@snapshot 码云 main true
)
typeset ROOT COMMON STATE HOOK_DIR CONFIG LOG_FILE SOURCE TREE CURRENT BASE ANCHOR
typeset -i LOCKED=0 PREPARING=0 CREATED_REF=0

fail() {
  print -ru2 -- "码云快照 · $1"
  exit 1
}

show_script_intro_and_wait() {
  local green='' red='' reset='' answer
  if [[ -t 0 && -t 1 && -n "$TERM" && "$TERM" != dumb && -z "${NO_COLOR+x}" &&
        "${PLAIN_OUTPUT:-0}" != 1 && "${IS_SOURCETREE_RUNTIME:-0}" != 1 ]]; then
    green=$'\033[1;32m'
    red=$'\033[1;31m'
    reset=$'\033[0m'
  fi
  print -r -- "${green}OC main · 码云自动快照  $1$reset"
  print -r -- "${green}开发留在 main。仅管理本仓本地钩子、配置和快照。安装时只读查询码云。$reset"
  print -r -- "${green}不推送、不切换分支。结果见终端与快照分支的 reflog。Ctrl+C 取消。$reset"
  case "$1" in
    --check) return 0 ;;
    --install|--sync|--uninstall) ;;
    *) fail '支持 --check、--install、--sync 和 --uninstall。' ;;
  esac
  while true; do
    printf '%s空回车继续，Ctrl+C 取消。%s' "$red" "$reset"
    IFS= read -r answer || exit 130
    [[ -z "$answer" ]] && break
  done
}

# 钩子由 Git 设置上下文。独立入口使用脚本真实路径，不能被外部工作目录劫持。
locate_repo() {
  local mode="$1"
  if [[ "$mode" == cli ]]; then
    unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR GIT_PREFIX
    ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)" || fail '请在老工程内使用安装脚本。'
    [[ "$SCRIPT_DIR" -ef "$ROOT/Scripts/ScriptsByPods/自动化测试相关脚本/【MacOS】gitee_snapshot.command" ]] ||
      fail '脚本目录与项目根不匹配。'
    cd -- "$ROOT" || fail '无法打开项目。'
  fi
  COMMON="$(git rev-parse --path-format=absolute --git-common-dir)" || fail '无法定位 Git 元数据。'
  STATE="$COMMON/jobs-gitee-main"
  HOOK_DIR="$COMMON/hooks"
  CONFIG="$COMMON/config"
  LOG_FILE="$COMMON/logs/refs/heads/Gitee@snapshot"
}

check_endpoints() {
  local alias host project url
  for alias in GitHub 码云; do
    if [[ "$alias" == GitHub ]]; then
      host=github.com
      project=JobsKits/JobsOCBaseConfigDemo
    else
      host=gitee.com
      project=JobsGo/JobsOCBaseConfigDemo
    fi
    url="$(git config --get-all "remote.$alias.url")" || fail "缺少 $alias。"
    url="${url%/}"
    url="${url%.git}"
    [[ "$url" == "git@$host":"$project" || "$url" == "ssh://git@$host/$project" ||
       "$url" == "https://$host/$project" ]] || fail "$alias 的仓库地址不匹配。"
    [[ "$(git remote get-url --push --all "$alias")" == "$(git remote get-url --all "$alias")" &&
       "$(git config --bool --get "remote.$alias.mirror")" != true ]] ||
       fail "$alias 的读写端点不同或设置了镜像推送。"
  done
  [[ "$(git config --get-all branch.main.remote)" == GitHub &&
     "$(git config --get-all branch.main.merge)" == "$DEV" ]] || fail '请先核对 main 的上游 GitHub/main。'
  [[ "$(git rev-parse --is-shallow-repository)" == false && ! -s "$COMMON/info/grafts" ]] ||
    fail '需要完整、未经替换的提交历史。'
}

# 独立根和每次追加均须带有 main 标记，禁止把开发历史、手工提交或合并带进快照。
validate_chain() {
  local oid="$1" root bad line rc
  root="$(git rev-list --max-parents=0 "$oid")" || fail '无法读取快照根。'
  [[ -n "$root" && "$root" != *$'\n'* ]] || fail '快照必须只有一个根提交。'
  bad="$(git rev-list --min-parents=2 --max-count=1 "$oid")" || fail '无法检查父链。'
  [[ -z "$bad" ]] || fail '快照中出现合并提交。'
  if git merge-base "$SOURCE" "$oid" >/dev/null; then
    fail '快照与开发分支存在共同祖先。'
  else
    rc=$?
    (( rc == 1 )) || fail '无法核对开发历史。'
  fi
  local records
  records="$(git log --format='%(trailers:key=Jobs-Gitee-Snapshot,valueonly,separator=%x2c) %(trailers:key=Source-Commit,valueonly,separator=%x2c)' "$oid")" ||
    fail '无法读取快照标记。'
  for line in "${(@f)records}"; do
    [[ "$line" =~ '^main [a-f0-9]{40}$' ]] || fail '发现非 main 快照提交，请核对快照链。'
  done
  if [[ -n "$ANCHOR" ]]; then
    git merge-base --is-ancestor "$ANCHOR" "$oid" || fail '快照脱离了安装时核准的码云历史。'
  fi
}

read_state() {
  SOURCE="$(git rev-parse --verify "$DEV^{commit}")" || fail '本地 main 不存在。'
  TREE="$(git rev-parse "$SOURCE^{tree}")" || fail '读取 main 文件树失败。'
  BASE="$(git rev-parse --verify "$TRACK^{commit}")" || fail '请先 Fetch 码云/main，不要把它拉入开发分支。'
  CURRENT="$(git rev-parse --verify -q "$SNAP^{commit}")" || CURRENT=''
}

read_anchor() {
  [[ -f "$STATE/anchor" && ! -L "$STATE/anchor" ]] || fail '缺少本地快照基线。'
  ANCHOR="$(<"$STATE/anchor")"
  [[ "$ANCHOR" =~ '^[a-f0-9]{40}$' ]] || fail '安装基线无效。'
}

verify_installation() {
  local item i
  [[ -f "$STATE/runner" && ! -L "$STATE" && ! -L "$STATE/runner" && -s "$STATE/anchor" ]] ||
    fail '本仓未安装或安装记录缺失。'
  [[ -s "$STATE/runner.oid" && "$(git hash-object --no-filters "$STATE/runner")" == "$(<"$STATE/runner.oid")" ]] ||
    fail '已安装的钩子已被修改，请先核对。'
  [[ "$(git rev-parse --path-format=absolute --git-path hooks)" -ef "$HOOK_DIR" ]] ||
    fail '当前 Git 钩子路径已变化。'
  for item in "${HOOKS[@]}"; do
    [[ -x "$HOOK_DIR/$item" && ! -L "$HOOK_DIR/$item" && "$HOOK_DIR/$item" -ef "$STATE/runner" ]] ||
      fail "钩子 $item 已被替换或停用。"
  done
  for ((i=1; i<=${#KEYS}; i++)); do
    [[ "$(git config --get-all "$KEYS[i]")" == "$VALUES[i]" ]] || fail "请核对 $KEYS[i]。"
  done
  read_anchor
}

require_free_snapshot() {
  local location
  location="$(git for-each-ref --format='%(worktreepath)' "$SNAP")" || fail '未能核对工作树。'
  [[ -z "$location" ]] || fail '快照正在工作树中检出，请先切回开发分支。'
}

validate_current() {
  [[ -n "$CURRENT" ]] || fail '缺少本地 Gitee@snapshot，未创建新的独立历史。'
  validate_chain "$CURRENT"
  git merge-base --is-ancestor "$BASE" "$CURRENT" ||
    fail '本地快照没有包含码云最新记录，请核对两端。不要强推或合并开发分支。'
}

# 只用提交树。原子校验三条引用，避免并发写入时把过期内容发布为最新快照。
sync_snapshot() {
  local next
  [[ "$(git symbolic-ref -q HEAD)" == "$DEV" ]] || fail '请在 main 上同步。'
  require_free_snapshot
  if [[ "$(git rev-parse "$CURRENT^{tree}")" == "$TREE" ]]; then
    print -r -- 'Gitee@snapshot 已同步，文件树未变。'
    return 0
  fi
  next="$(printf 'Gitee 当前快照：main\n\nJobs-Gitee-Snapshot: main\nSource-Commit: %s\n' "$SOURCE" |
    git commit-tree --no-gpg-sign "$TREE" -p "$CURRENT")" || fail '创建快照失败，请检查作者配置。'
  git update-ref -m 'Jobs Gitee snapshot: main' --stdin >/dev/null <<EOF || fail '引用已变化，请重新执行 --sync。'
verify $DEV $SOURCE
verify $TRACK $BASE
update $SNAP $next $CURRENT
EOF
  print -r -- "快照 ${next[1,12]} 已就绪。推送码云请选择 Gitee@snapshot → main，取消标签。"
}

# pre-push 逐行读取真实待更新引用。删除仍由 Git 和远端权限控制。
check_push() {
  local remote="$1" url="$2" src oid dst old extra commit rc expected
  local -i ready=0 gitee=0
  expected="$(git remote get-url --push --all 码云 2>/dev/null)" || expected=''
  if [[ "$remote" == 码云 || "$url" == "$expected" ||
        "${url:l}" == *'@gitee.com:'* || "${url:l}" == *'@gitee.com/'* ||
        "${url:l}" == *'://gitee.com/'* || "${url:l}" == *'://gitee.com:'* ||
        "${url:l}" == gitee.com:* ]]; then
    gitee=1
  fi
  while IFS=' ' read -r src oid dst old extra; do
    [[ "$oid" =~ '^[a-f0-9]{40}$' && "$old" =~ '^[a-f0-9]{40}$' &&
       "$dst" == refs/* && -z "$extra" ]] || fail '收到无效的推送引用。'
    [[ "$src" == '(delete)' && "$oid" == "$ZERO" ]] && continue
    if (( ! ready )); then
      if (( gitee )); then
        verify_installation
      else
        read_anchor
      fi
      ready=1
    fi
    if (( gitee )); then
      [[ "$url" == "$expected" && "$src" == "$SNAP" && "$dst" == "$DEV" ]] ||
        fail '码云只允许 Gitee@snapshot → main，请取消其他分支和标签。'
      check_endpoints
      read_state
      validate_current
      [[ "$CURRENT" == "$oid" && "$(git rev-parse "$oid^{tree}")" == "$TREE" ]] ||
        fail '快照与 main 不一致，请先在 main 执行 --sync。'
      [[ "$old" == "$BASE" ]] ||
        fail '码云 main 与最近获取的记录不符。请先 Fetch 核对，不要强推。'
    else
      [[ "$src" != "$SNAP" ]] || fail '请将 Gitee@snapshot 推到码云/main。'
      # 即便改名或使用标签、裸 SHA，也不能把独立快照历史发往 GitHub。
      commit="$(git rev-parse -q --verify "$oid^{commit}" 2>/dev/null)" || continue
      if git merge-base "$ANCHOR" "$commit" >/dev/null; then
        fail '快照历史只供码云使用，GitHub 请选择 main。'
      else
        rc=$?
        (( rc == 1 )) || fail '无法判断待推送历史。'
      fi
    fi
  done
}

# 先独占 Git 配置锁，再编辑副本。发布配置前保留原件及本次精确改动。
lock_config() {
  [[ -f "$CONFIG" && ! -L "$CONFIG" ]] || fail '无法安全备份配置。'
  (setopt NO_CLOBBER; : > "$CONFIG.lock") 2>/dev/null || fail 'Git 配置正在使用，稍后重试。'
  LOCKED=1
  cp -p "$CONFIG" "$CONFIG.lock" || fail '复制配置失败。'
}

rollback_pending() {
  local item
  if (( PREPARING )); then
    for item in "${HOOKS[@]}"; do
      if [[ "$HOOK_DIR/$item" -ef "$STATE/runner" ]]; then
        unlink "$HOOK_DIR/$item"
      fi
    done
    if (( CREATED_REF )); then
      git update-ref -d "$SNAP" "$BASE" || print -ru2 -- '快照已变化，已保留。'
    fi
    for item in runner runner.oid anchor config.before config.installed created; do
      [[ ! -f "$STATE/$item" ]] || unlink "$STATE/$item"
    done
    rmdir "$STATE" 2>/dev/null || :
  fi
  if (( LOCKED )); then
    [[ ! -f "$CONFIG.lock" ]] || unlink "$CONFIG.lock"
  fi
}

TRAPEXIT() {
  rollback_pending
}
TRAPINT() { exit 130 }
TRAPTERM() { exit 143 }
TRAPHUP() { exit 129 }

check_idle() {
  local op file
  [[ "$(git symbolic-ref -q HEAD)" == "$DEV" ]] || fail '请保持检出 main。'
  for op in index.lock MERGE_HEAD CHERRY_PICK_HEAD REVERT_HEAD rebase-merge rebase-apply sequencer; do
    file="$(git rev-parse --git-path "$op")" || fail '无法检查当前 Git 操作。'
    [[ ! -e "$file" ]] || fail "请先处理 $op。"
  done
  [[ "$(git rev-parse --path-format=absolute --git-path hooks)" -ef "$HOOK_DIR" &&
     -d "$HOOK_DIR" && ! -L "$HOOK_DIR" ]] || fail '已有自定义 hooks 路径或目录缺失，未接管。'
}

install_snapshot() {
  local item tip previous i
  check_idle
  if [[ -e "$STATE" || -L "$STATE" ]]; then
    verify_installation
    validate_current
    cmp -s "$ENTRY_PATH" "$STATE/runner" || fail '已安装的版本不同，请核对后先撤回旧版本。'
    print -r -- '本仓已安装，保留现有配置与快照。'
    return 0
  fi
  if git config --get core.hooksPath >/dev/null ||
     git config --get-regexp '^(jobs\.giteesnapshot\.|branch\..*\.jobsgiteesnapshot$|hook\..*\.event$)' >/dev/null; then
    fail '已有自定义钩子或快照配置，未覆盖。'
  fi
  for item in "${HOOKS[@]}"; do
    [[ ! -e "$HOOK_DIR/$item" && ! -L "$HOOK_DIR/$item" ]] || fail "已有 $item，未覆盖。"
  done
  for item in "${KEYS[@]}"; do
    if git config --get-all "$item" >/dev/null; then
      fail "已有配置 $item，未覆盖。"
    fi
  done
  require_free_snapshot
  validate_chain "$BASE"
  previous="$(git show -s --format='%(trailers:key=Source-Commit,valueonly)' "$BASE")" || fail '无法核对快照来源。'
  [[ "$(git rev-parse --verify "$previous^{tree}")" == "$(git rev-parse "$BASE^{tree}")" ]] ||
    fail '上次快照与记录的开发提交不匹配。'
  if [[ "$TREE" != "$(git rev-parse "$BASE^{tree}")" ]]; then
    git merge-base --is-ancestor "$previous" "$SOURCE" || fail '开发端与上次快照来源已分叉。'
  fi
  if [[ -n "$CURRENT" ]]; then
    validate_current
    [[ "$CURRENT" == "$BASE" || "$(git rev-parse "$CURRENT^{tree}")" == "$TREE" ]] ||
      fail '已有未发布快照且来源待核，未接管。'
  fi
  print -r -- '只读核对码云 JobsGo/JobsOCBaseConfigDemo 的 main。'
  tip="$(git ls-remote --exit-code --heads 码云 "$DEV")" || fail '无法核对码云，请检查网络和仓库权限。'
  [[ "$tip" == "$BASE"$'\t'"$DEV" ]] || fail '码云 main 与跟踪引用不同，请先 Fetch 再安装。'
  lock_config
  mkdir -m 700 "$STATE" || fail '无法创建本地安装记录。'
  PREPARING=1
  cp -p "$CONFIG" "$STATE/config.before" || fail '备份原配置失败。'
  print -r -- "$BASE" > "$STATE/anchor" || fail '无法记录快照基线。'
  cp "$ENTRY_PATH" "$STATE/runner" && chmod 700 "$STATE/runner" || fail '不能安装钩子副本。'
  git hash-object --no-filters "$STATE/runner" > "$STATE/runner.oid" || fail '不能记录钩子版本。'
  for ((i=1; i<=${#KEYS}; i++)); do
    git config --file "$CONFIG.lock" --add "$KEYS[i]" "$VALUES[i]" || fail "无法写入 $KEYS[i]。"
  done
  cp -p "$CONFIG.lock" "$STATE/config.installed" || fail '不能保存安装记录。'
  if [[ -z "$CURRENT" ]]; then
    print -r -- "$BASE" > "$STATE/created" || fail '无法记录新分支。'
    git update-ref -m 'Jobs Gitee snapshot: reuse remote main' --stdin >/dev/null <<EOF || fail '分支发生变化，请重试。'
verify $DEV $SOURCE
verify $TRACK $BASE
create $SNAP $BASE
EOF
    CREATED_REF=1
    CURRENT="$BASE"
  fi
  for item in "${HOOKS[@]}"; do
    ln "$STATE/runner" "$HOOK_DIR/$item" || fail "无法安装 $item。"
  done
  cmp -s "$CONFIG" "$STATE/config.before" || fail '本地配置发生并发修改。'
  mv "$CONFIG.lock" "$CONFIG" || fail '无法发布配置。'
  LOCKED=0
  PREPARING=0
  verify_installation
  print -r -- "已安装。原配置保存在 $STATE/config.before"
  print -r -- "保留独立快照 ${CURRENT[1,12]}，没有生成新提交。"
  [[ "$(git rev-parse "$CURRENT^{tree}")" == "$TREE" ]] || print -r -- 'main 已有新内容，请执行 --sync。'
}

# 只有安装时为空的键属于本工具。其他配置有后续修改时只撤回这些键。
uninstall_snapshot() {
  local item archive
  check_idle
  verify_installation
  [[ -f "$STATE/config.before" && -f "$STATE/config.installed" ]] || fail '缺少备份，已停止。'
  require_free_snapshot
  lock_config
  if cmp -s "$CONFIG" "$STATE/config.installed"; then
    cp -p "$STATE/config.before" "$CONFIG.lock" || fail '无法恢复配置。'
  else
    for item in "${KEYS[@]}"; do
      git config --file "$CONFIG.lock" --unset-all "$item" || fail "无法撤回 $item。"
    done
  fi
  archive="$(mktemp -d "$COMMON/jobs-gitee-main-backup.XXXXXXXX")" || fail '无法保存撤回记录。'
  cp -p "$CONFIG" "$archive/config.latest" || fail '无法备份当前配置。'
  cmp -s "$CONFIG" "$archive/config.latest" || fail '配置发生变化。'
  mv "$CONFIG.lock" "$CONFIG" || fail '撤回配置失败。'
  LOCKED=0
  for item in "${HOOKS[@]}"; do
    [[ "$HOOK_DIR/$item" -ef "$STATE/runner" ]] && unlink "$HOOK_DIR/$item" || fail "保留异常钩子 $item。"
  done
  if [[ -f "$STATE/created" && "$CURRENT" == "$ANCHOR" && "$CURRENT" == "$BASE" ]]; then
    git update-ref -d "$SNAP" "$CURRENT" || fail '分支已变化，已保留。'
  else
    print -r -- '保留先前已存在或已前进的快照分支。'
  fi
  mv "$STATE" "$archive/installation" || fail '已停用，保留原安装记录。'
  print -r -- "已撤回，备份保留在 $archive"
}

main() {
  setopt NO_NOMATCH PIPE_FAIL
  umask 077
  export GIT_NO_REPLACE_OBJECTS=1 GIT_NO_LAZY_FETCH=1 GIT_OPTIONAL_LOCKS=0
  local action="${1:---check}"
  case "$ENTRY_NAME" in
    pre-push)
      (( $# == 2 )) || fail '缺少目标名称或 URL。'
      locate_repo hook
      check_push "$@"
      return $? ;;
    post-commit|post-merge|post-rewrite)
      [[ "$(git symbolic-ref -q HEAD)" == "$DEV" ]] || return 0
      [[ "$ENTRY_NAME" != post-merge || "$1" != 1 ]] || return 0
      [[ "$ENTRY_NAME" != post-rewrite ]] || cat >/dev/null
      locate_repo hook
      action=--sync ;;
    *)
      (( $# <= 1 )) || fail '一次只接受一个操作。'
      show_script_intro_and_wait "$action"
      locate_repo cli ;;
  esac
  check_endpoints
  read_state
  case "$action" in
    --install) install_snapshot ;;
    --uninstall) uninstall_snapshot ;;
    --check|--sync)
      verify_installation
      validate_current
      if [[ "$action" == --sync ]]; then
        sync_snapshot
      else
        [[ "$(git rev-parse "$CURRENT^{tree}")" == "$TREE" ]] || fail '快照已落后，请运行 --sync。'
        print -r -- "本地核对通过。main ${SOURCE[1,12]} → GitHub/main"
        print -r -- "Gitee@snapshot ${CURRENT[1,12]} → 码云/main，文件树与 main 一致。"
        print -r -- "相对最近 Fetch 的码云/main，待推快照数为 $(git rev-list --count "$BASE..$CURRENT")。"
      fi ;;
  esac
}

main "$@"
