# 本地 Swift Package 支撑文件

## 🔥 <span id="前言">前言</span>

> 当前总行数：7（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

工程根目录的 [Package.swift](../Package.swift) 使用这里的文件组装 `JobsAllPods` 汇总产品。自研库源码继续在 `JobsOCModules/` 维护，每个库自己的清单与 `.podspec` 同级。

## 一、<span id="files">文件职责与依赖生成</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- `JobsAllPods/` 是汇总产品的入口 target。它把各自研库的产品连接到工程根清单。
- `Dependencies/` 是本地第三方适配缓存。生成器按 `Pods/Manifest.lock` 读取已安装版本，整理所需源码、头文件、资源和许可证供 SwiftPM 编译。缓存由 Git 忽略，换机后可用 `pod install` 重建。
- `Dependencies-Device/` 按需生成。设置 `JOBS_SPM_IJK_DEVICE=1` 后，使用已安装版本的真实 arm64 真机切片。默认生成使用支持模拟器的 AVPlayer 依赖，适配文件仍存于 `Dependencies/`。

`pod install` 启动时读取现有沙盒，成功退出后按新的锁文件刷新。缓存和汇总入口由脚本管理。修改依赖映射和转换规则后，通过生成器更新对应文件。[生成器与操作说明](../Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/README.md)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
