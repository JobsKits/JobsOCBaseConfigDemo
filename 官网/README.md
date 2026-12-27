# JobsOCBaseConfigDemo · 交互体验与依赖数据中心

![Jobs出品，必属精品](../icon.png)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、数据同步](#sync)
- [二、发布与核对](#publish)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

[主站](./index.html) · [组件目录](../JobsByPods/官网/index.html) · [数据底稿](./Dependencies/graph.json) · [项目规约](../AGENTS.md) · [Pages 工作流](../.github/workflows/website-pages.yml)

**[首屏手机](./index.html#overview) · [交互体验](./index.html#lab) · [直接试用示例](./index.html#lab/JobsMicroAppDemoVC)**

点[轮播图](./Reel/)可在旁边的手机里打开对应页面。手动切图会暂停轮播，离屏和减少动态效果时不自动播放。拖动机框或在聚焦后按方向键可旋转，Home 复位。下方搜索支持分组、标题、路由和源码路径，回车打开首项。两处独立导航，返回时保留体验区的关键词与分组。

本分支从采用本地 Pod 的宿主首页独立读取 129 项，默认折叠。124 项提供内容预览或局部操作。ARKit、运动传感器、设备检测、录像、推流只列目录和源码。硬件和联网结果请在本分支 App 验证。 请勿输入真实账户信息。路由条目含下级或条件入口，不能据此推算真机已验证的功能数。

[设备投影和目录](./lab.js)使用随站提供的 [**Three.js**](https://threejs.org/) 将屏幕投影到机身。[应用交互](./phone.js)读取[本工程目录](./Phone/routes.js)。在工程根目录执行 [生成工具](./Tools/routes.mjs)对应的 `node 官网/Tools/routes.mjs` 更新目录与本地资源，追加 `--check` 只核对。调整 [首页](./index.html) 的 `data-previews` 时，同步按顺序截取六个对应示例的 390 × 800 网页画面。执行 `node 官网/Tools/site.mjs --check` 核对主站清单、图片和脚本。

右上角的日月图标切换白天、黑夜或跟随系统。地球图标显示当前语言，可选简体中文、繁体中文、藏文、英文、日文、法文、西班牙文、德文、俄文、韩文或跟随系统。两项默认跟随系统，浏览器允许时在本地保存。语言按浏览器偏好顺序匹配，无匹配时显示简体中文。切换时保留图谱、搜索和筛选，包名、路径和命令保持原文。

沿着组件间的调用关系，查看本地 Pod 的依赖、使用方和锁定版本。 点击立方体或名称原地展开，可以切换依赖项与使用方。箭头由使用方指向依赖方。拖动或按左右键旋转，双指或加减键缩放，Home 复位。图中最多预览六个直连节点，下方清单可查看全部及间接关系。无 WebGL 时仍可操作标签和清单。

在工程根目录运行[网页列出的命令](./index.html#bazel)。`byPods` 按自建 Pod 编译组件。首次安装时若缺少 OCR 产物，先运行 `./bazelw run //:install_ocr`，再准备依赖。网页的依赖图只统计 Pod 关系。更新 [**Bazel**](https://bazel.build/) 构建入口时，请按[根目录构建说明](../README.md#bazel)核对命令和本分支的目标名称。

[构建流程](./index.html#bazel)分别展示原工作区、一键构建和原生组件工程。本分支保留单组件 SwiftPM 清单和 `JobsAllPods` 汇总产品。一键入口默认执行 `install_ocr`、`prepare`、`assemble`，使用 `--quick` 时只构建宿主。原生构建无须 Pods 或 OCR。运行 `./bazelw run //:xcodeproj` 聚焦头像示例，运行 `./bazelw run //:xcodeproj_all` 展示全部原生组件和测试。两个命令都写入 `JobsOCBazel.xcodeproj`，后一次生成会切换视图。完整 App 继续使用原工作区。模拟器工作流只跨次复用原生库的磁盘缓存，工作区产物留在本机。

图表由工程自带的 [**Mermaid**](https://mermaid.js.org/) 预渲染成内嵌 SVG，离线查看无须安装额外工具。修改流程时编辑 [页面](./index.html)内的 `language-mermaid` 源码，再用装有 [**Google Chrome**](https://www.google.com/chrome/) 和 [**Playwright**](https://playwright.dev/) 的开发环境执行 `node 官网/Tools/render-build.mjs`。脚本从 `playwright-core` 启动 Chrome，可用 `CHROME_PATH` 指定浏览器可执行文件。检查重渲染结果及各语言下的说明，再运行下方只读核对。

## 一、<span id="sync">数据同步</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

来源为 `JobsByPods/**/*.podspec · JobsSwiftUICodeGraphHook.podspec · Podfile.lock`。pod install 或 pod update 成功退出后读取最终锁文件。跳过、只读和失败路径保留上一版。 锁文件由本机管理。无锁检出仅核对声明，锁定图以最近一次成功同步为准。

在仓库根执行第一条命令生成，第二条只读检查。图谱未变时保留文件。双击主站时读取本地派生缓存，新检出可用 `node 官网/Tools/site.mjs --offline` 从底稿生成缓存，或直接在网页选取当前工程的 graph.json。HTTP 访问直接读取该 JSON。

```shell
ruby 'Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/generate_graph.rb' --root .
ruby 'Scripts/ScriptsByPods/Cocoapods相关脚本/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/generate_graph.rb' --root . --check
node 官网/Tools/site.mjs --check
```

AI 先校验 schemaVersion 为 1。nodes 为节点名，internal 为本仓标识，specs 记录声明位置，edges 每一对按使用方、依赖方排列。resolved 存放锁定结果，direct 对应宿主直接引入，versions 按节点名查版本。没有解析结果时只展示声明，缺失字段表示无数据。节点数量包含依赖和宿主时不能当作自研组件数。修改时从 Git 差异追踪受影响的入口、组件和说明。

## 二、<span id="publish">发布与核对</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[Pages 目标地址](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/) 在 byPods 分支推送后由工作流导出，先构建组件站，再用 jobs-pages 属性和固定文件清单导出主站。main 与 byPods 共享同一份发布制品，各分支保留自己的目录。本地生成不提交、不部署。发布后检查同一提交的运行结论、真实页面与下载内容。

场景使用 [Three.js](https://threejs.org/) r180，本地 MIT 许可随脚本保留。几何与关系线由本站按选中节点绘制。验收时分别检查手机和桌面布局、三种主题、语言、搜索、点击、触控、键盘、无 WebGL 回退和原组件链接。浏览器模拟与真机结果分开记录。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
