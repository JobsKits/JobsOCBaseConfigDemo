#!/bin/zsh
# shell: zsh
# 脚本自述：从 Xcode 当前工程菜单转交本工程的 CocoaPods 入口。
# 下层脚本负责自述、确认、运行和退出状态。

typeset -r script_path="${0:A}"

main() {
  local name="${script_path:t}"
  local entry_dir="${script_path:h:h}/Cocoapods相关脚本/$name"
  local entry="$entry_dir/$name"

  if [[ ! -d "$entry_dir" || -L "$entry_dir" || ! -f "$entry" || -L "$entry" ]]; then
    printf '未找到本工程 CocoaPods 入口：%s\n' "$entry" >&2
    return 1
  fi

  exec /bin/zsh "$entry" "$@"
}

main "$@"
