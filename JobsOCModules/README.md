# OC main 分支 · 组件官网目录

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、按组件查阅](#sites)
- [二、同步目录](#sync)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

main 分支的自建能力随主工程源码集成。下表只统计[宿主清单](../Podfile.deps)实际引用且能找到 Podspec 的本地手工包。未声明的目录、空目录和远程依赖不计入。组件名链接到清单，接入页给出本工程的路径、版本、示例和交互演示。第三方源码保持原样。

[JobsOCModules](./BUILD.bazel) 用别名公开 122 组宿主组件。源码仍位于主工程与 `Libs/`，以[宿主映射](../Bazel/main_sources.rb)和 Xcode 目标成员为准。按[工程说明](../README.md#bazel)准备依赖后，运行 `./bazelw build //JobsOCModules:JobsBluetooth` 由原工程构建并导出该组产物。下方目录仅列出 3 个手工接入的 Pod。

在工程根目录运行 `./build-ios.command --native` 可直接编译 6 个原生库和头像示例。用 `--xcode` 或 `--xcode-all` 生成聚焦或全量原生验证工程。完整 App 仍使用原工作区。

在 iPad 上验证组件时，先用[布局尺寸](../Libs/OCBaseConfig/JobsOCDefs/README.md)核对分屏宽度与安全区，再检查[操作菜单](../Libs/JobsOCBaseCustomizeUIKitCore/NSObject/NSObject+Category/NSObject+Alert/NSObject+SYSAlertController/NSObject+SYSAlertController.m)在触发控件离开窗口后能否从展示视图中心弹出。[录制页](../Libs/OCBaseConfig/JobsMixFunc/JobsOCVideoRecorder/JobsOCVideoRecorderVC/JobsOCVideoRecorderVC.m)与开启自动旋转的[标签控制器](../Libs/OCBaseConfig/JobsMixFunc/UITabBarCtr/LZTabBarController/LZTabBarController/LZTabBarController.m)支持四个界面方向。单库构建只验证编译，旋转、弹层和相机操作需在宿主内另验。

## 一、<span id="sites">按组件查阅</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

<!-- catalog -->
**[OC/JobsOCModules · main 汇总官网](https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsOCModules/)** · [本地目录](./.官网/index.html)　共 3 个组件，手工接入 3 个。可按功能和名称筛选，点击组件在新标签页查看详情。顶栏可并排选择主题和语言，默认跟随系统，浏览器允许时会保留选择。

| 组件 | 用途 | 使用方式 | 官网 |
| --- | --- | --- | --- |
| [`BRPickerView`](<ManualByOCPods@Pods/BRPickerView/BRPickerView.podspec>) | 日期与滚轮选择器 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsOCModules/接入/BRPickerView.html>) · [本地](<./.官网/接入/BRPickerView.html>) |
| [`DeviceKitByObjc`](<ManualByOCPods@Pods/DeviceKitByObjc/DeviceKitByObjc.podspec>) | 设备型号映射 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsOCModules/接入/DeviceKitByObjc.html>) · [本地](<./.官网/接入/DeviceKitByObjc.html>) |
| [`Texture`](<ManualByOCPods@Pods/Texture/Texture.podspec>) | 异步界面渲染 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsOCModules/接入/Texture.html>) · [本地](<./.官网/接入/Texture.html>) |
<!-- /catalog -->

环图的每个扇区显示该类组件数和占比，按目录总数计算，保留一位小数。点击扇区或图例可筛选，再点一次取消筛选。

## 二、<span id="sync">同步目录</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[GitHub Actions](../.github/workflows/website-pages.yml) 将目录与子站一起发布到 [GitHub Pages](https://jobskits.github.io/JobsOCBaseConfigDemo/main/JobsOCModules/)。同仓两个分支共同构建，分别使用 `main/JobsOCModules/` 和 `byPods/JobsOCModules/`。在本地双击 `.官网/index.html` 可离线使用，外援链接需联网。

从本目录执行 `node .官网/生成目录.mjs` 更新汇总页和本文标记区。执行 `node .官网/生成目录.mjs --check` 只读核对。只有升级图形依赖或演示脚本时，才需要按[生成器说明](../../JobsBaseConfig@JobsSwiftBaseConfigDemo/Scripts/组件官网.mjs/README.md)安装开发依赖并运行 `node .官网/构建图形.mjs ../../JobsBaseConfig@JobsSwiftBaseConfigDemo/Scripts/组件官网.mjs`。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
