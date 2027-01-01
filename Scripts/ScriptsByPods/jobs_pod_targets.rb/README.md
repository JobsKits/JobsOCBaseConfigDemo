# 选择 CocoaPods 应用

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

## 一、哪些工程会显示菜单

在项目根目录运行 `pod install` 或 `pod update`。入口位于[根 Podfile](../../../Podfile) 的第一段，[选择器](./jobs_pod_targets.rb) 在安装钩子、依赖分析和根工程脚本启动前检查聚合工作区。应用各自维护 Podfile，才需要选择。单一宿主的测试与扩展共享依赖，不拆开处理。直接进入 Telegram Demo 目录执行命令时，只处理这个 Demo。

| 入口 | 选择位置 |
| --- | --- |
| Finder 自定义右键菜单 | 在启动的终端选择。安装与更新沿用原工具的确认步骤。 |
| Xcode Behaviors | 选中根工作区后使用原来的 Pod Install 或 Pod Update。空回车基础模式、YES 完整模式继续有效。 |
| Sourcetree | 终端动作直接选择。应用内动作通过[临时终端](./terminal_picker.rb)收集选择，原进程执行并报告退出状态。首次打开可能需要允许控制 Terminal。 |
| 原生终端 | 在根目录直接运行两个命令，无需修改 Shell 配置或替换 pod。 |

## 二、菜单与失败处理

[**fzf**](https://github.com/junegunn/fzf) 默认高亮“全部”。用 ↑↓ 或 Tab 移到原应用或 Telegram 演示，回车确认。Esc 或 Ctrl+C 取消。检查可执行路径、版本、必需参数、过滤回显、终端与单行结果。缺失时用 `brew install fzf` 安装。异常、空选和超时均不会执行默认项。内联窗口最长等待 180 秒，退出后清理临时选择文件。

选择全部会先运行独立演示，再沿用原命令处理根工程。失败就停止，不回滚已成功的安装。两个工程的锁文件互不替代。对某个 Pod 单独更新或使用排除条件时，请选单个应用。

## 三、自动化

```shell
JOBS_POD_SCOPE=app pod install --no-repo-update
JOBS_POD_SCOPE=telegram pod install --deployment --no-repo-update
JOBS_POD_SCOPE=all pod install --no-repo-update
```

范围变量只对本次进程生效。CI 与原 Bazel 准备步骤默认处理原应用，独立构建在自己的临时目录执行。无交互终端且没有指定范围时，普通安装沿用根工程，手动更新停止。Sourcetree 的内联操作单独处理。不要全局导出范围变量。

[回到工程说明](../../../README.md#telegram-workspace)
