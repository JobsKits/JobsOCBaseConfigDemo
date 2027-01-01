# `jobs_podspec_to_spm.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、运行方式](#run-generator)
- [二、生成结果](#generated-packages)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：16（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本脚本从 `JobsOCModules/` 的自维护 `.podspec` 生成本地清单，供工程使用 Swift Package Manager（SPM）。[SwiftPM 本地依赖文档](https://docs.swift.org/swiftpm/documentation/packagemanagerdocs/addingdependencies/)

## 一、<span id="run-generator">运行方式</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- [工程 Podfile](../../../Podfile) 在 `pod install` 通过离线保护后同步调用 [生成脚本](./jobs_podspec_to_spm.rb)。启动读取现有沙盒，安装成功退出时用新锁文件再生成一次。基础、完整和无交互安装都执行。`pod update` 及查询命令跳过。生成失败仅在当前终端告警。
- 从工程根目录也可手动运行。使用能加载 CocoaPods 的 Ruby。迁移工程时保留 `Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/` 完整目录。

  ```shell
  ruby Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/jobs_podspec_to_spm.rb
  ```

## 二、<span id="generated-packages">生成结果</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 单库清单与各自 `.podspec` 同级。工程根目录的 `Package.swift` 提供 `JobsAllPods` 汇总库产品，并通过相对路径引用符合生成规则的本地库。Xcode 添加本地包时选择对应清单所在的目录，再为 App target 选择库产品。同一 App target 对同一模块只采用一种依赖入口，避免重复链接。
- 生成器从 `Pods/Manifest.lock` 和对应 Podspec 读取实际安装版本，将第三方包的源码、必要资源和许可证暂存到 `SPMSupport/Dependencies/` 下。缓存由 Git 忽略，换机可用 `pod install` 重建。供应商源码与手写清单保留原状。
- [依赖映射](./jobs_spm_dependencies.json) 可用 `path`、`product` 引用指定本地包。无法从沙盒生成的依赖可回退到指定的 `url`、`version`、`product`。上游包首次由 Xcode 解析时需要网络。诊断清单记录缺失库产品和跳过的可选功能。
- `_dependencies` 补齐只在 SwiftPM 独立模块环境需要显式声明的依赖。例如 JobsBlock 的部分公开回调类型依赖 Texture、GKNavigationBar、ZFPlayer 和 YTKNetwork 的头文件可见性。
- 默认生成支持 iOS 模拟器的 ZFPlayer Core、AVPlayer 和 ControlView。真机需要原 IJK 时，确认 CocoaPods 沙盒已装 `ZFPlayer/ijkplayer` 后，用 `JOBS_SPM_IJK_DEVICE=1` 运行生成器或 `pod install`。这一配置使用 `SPMSupport/Dependencies-Device/` 里的真机 arm64 XCFramework，只能构建真机。再次不带该变量运行可恢复默认清单。
- 运行摘要输出到终端。每个 Pod 的处理状态与待适配原因见[本地 Swift Package 生成清单](<../../../.项目相关报告/本地 Swift Package 生成清单.md>)。生成结果和实际 Xcode 编译验收分别核对。
- 汇总入口与本地缓存的目录用途见 [SPMSupport 说明](../../../SPMSupport/README.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
