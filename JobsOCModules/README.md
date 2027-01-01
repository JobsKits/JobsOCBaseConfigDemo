# OC byPods 分支 · 组件官网目录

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

自建组件名链接到 README。手工接入的组件名链接到 Podspec，接入说明按 OC byPods 分支的清单整理，不修改第三方源码。打开官网可操作与组件用途对应的三维演示，查阅环境卡片、接入示例、架构与流程图。环境卡片内容居中。蓝色自建依赖可直达组件官网，橙色外援依赖可查看 GitHub 项目。正文按主题常显，代码可单独折叠和复制。评分区列出检查环境、通过范围与待验场景。参见[官网维护说明](../Scripts/组件官网.mjs/README.md)。

[JobsOCModules](./BUILD.bazel) 管理 126 个自建组件。按[工程说明](../README.md#bazel)准备依赖后，可运行 `./bazelw build //JobsOCModules:JobsBluetooth` 编译指定库及其依赖。每个组件保留 CocoaPods 与 SwiftPM 入口。[JobsAllPods](../Package.swift) 汇总 125 个库，图标角标生成工具独立使用。修改 Podspec 后，重新安装依赖并执行 `ruby Bazel/registry.rb`、`./bazelw run //:verify`。

在工程根目录运行 `./build-ios.command --native` 可直接编译 6 个原生库和头像示例。用 `--xcode` 或 `--xcode-all` 生成聚焦或全量原生验证工程。完整 App 仍使用原工作区。

在 iPad 上验证组件时，先用[布局尺寸](./JobsOCDefs@Pods/README.md)核对分屏宽度与安全区，用[基础视图](./JobsBaseUI@Pods/README.md)核对横竖屏导航栏，再检查[操作菜单](./SYSAlertControllerExtra@Pods/README.md)在触发控件离开窗口后能否从展示视图中心弹出。[录制页](./JobsOCVideoRecorder@Pods/README.md)与开启自动旋转的[标签控制器](./JobsOCTools@Pods/README.md)支持四个界面方向。单库构建只验证编译，旋转、弹层和相机操作需在宿主内另验。

## 一、<span id="sites">按组件查阅</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

<!-- catalog -->
**[OC/JobsOCModules · byPods 汇总官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/)** · [本地目录](./.官网/index.html)　共 140 个组件，本地自建 126 个，手工接入 14 个。可按功能和名称筛选，点击组件在新标签页查看详情。顶栏可并排选择主题和语言，默认跟随系统，浏览器允许时会保留选择。

| 组件 | 用途 | 使用方式 | 官网 |
| --- | --- | --- | --- |
| [`AFSecurityPolicyExtra`](<./AFSecurityPolicyExtra@Pods/README.md>) | 证书策略工厂 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/AFSecurityPolicyExtra/>) · [本地](<./AFSecurityPolicyExtra@Pods/.官网/index.html>) |
| [`BRPickerViewExtra`](<./BRPickerViewExtra@Pods/README.md>) | 选择器样式与数据源 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/BRPickerViewExtra/>) · [本地](<./BRPickerViewExtra@Pods/.官网/index.html>) |
| [`FDFullscreenPopGesture`](<./FDFullscreenPopGesture@Pods/README.md>) | 全屏侧滑返回 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/FDFullscreenPopGesture/>) · [本地](<./FDFullscreenPopGesture@Pods/.官网/index.html>) |
| [`FileFolderHandleTool`](<./FileFolderHandleTool@Pods/README.md>) | 沙盒文件与目录管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/FileFolderHandleTool/>) · [本地](<./FileFolderHandleTool@Pods/.官网/index.html>) |
| [`FMDatabaseExtra`](<./FMDatabaseExtra@Pods/README.md>) | 数据库事务扩展 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/FMDatabaseExtra/>) · [本地](<./FMDatabaseExtra@Pods/.官网/index.html>) |
| [`FSCalendarExtra`](<./FSCalendarExtra@Pods/README.md>) | 日历视图工厂 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/FSCalendarExtra/>) · [本地](<./FSCalendarExtra@Pods/.官网/index.html>) |
| [`GKCustomNavigationBarExtra`](<./GKCustomNavigationBarExtra@Pods/README.md>) | 导航栏组合标题 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/GKCustomNavigationBarExtra/>) · [本地](<./GKCustomNavigationBarExtra@Pods/.官网/index.html>) |
| [`HTMLDocumentExtra`](<./HTMLDocumentExtra@Pods/README.md>) | HTML 内容提取 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/HTMLDocumentExtra/>) · [本地](<./HTMLDocumentExtra@Pods/.官网/index.html>) |
| [`HXPhotoManagerExtra`](<./HXPhotoManagerExtra@Pods/README.md>) | 相册选择模式 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/HXPhotoManagerExtra/>) · [本地](<./HXPhotoManagerExtra@Pods/.官网/index.html>) |
| [`HXPhotoViewExtra`](<./HXPhotoViewExtra@Pods/README.md>) | 相册视图装配 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/HXPhotoViewExtra/>) · [本地](<./HXPhotoViewExtra@Pods/.官网/index.html>) |
| [`IQKeyboardManagerExtra`](<./IQKeyboardManagerExtra@Pods/README.md>) | 键盘避让配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/IQKeyboardManagerExtra/>) · [本地](<./IQKeyboardManagerExtra@Pods/.官网/index.html>) |
| [`JobsAPIs`](<./JobsAPIs@Pods/README.md>) | 业务请求封装 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAPIs/>) · [本地](<./JobsAPIs@Pods/.官网/index.html>) |
| [`JobsAppDoor`](<./JobsAppDoor@Pods/README.md>) | 登录与注册模板 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAppDoor/>) · [本地](<./JobsAppDoor@Pods/.官网/index.html>) |
| [`JobsAppIconRibbon`](<./JobsAppIconRibbon@Pods/README.md>) | 构建环境图标绶带 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAppIconRibbon/>) · [本地](<./JobsAppIconRibbon@Pods/.官网/index.html>) |
| [`JobsAppTools`](<./JobsAppTools@Pods/README.md>) | 屏幕方向与手势判断 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAppTools/>) · [本地](<./JobsAppTools@Pods/.官网/index.html>) |
| [`JobsAsyncMediaGrid`](<./JobsAsyncMediaGrid@Pods/README.md>) | 异步缩略图网格 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAsyncMediaGrid/>) · [本地](<./JobsAsyncMediaGrid@Pods/.官网/index.html>) |
| [`JobsAsyncUIKit`](<./JobsAsyncUIKit@Pods/README.md>) | 异步图文渲染 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAsyncUIKit/>) · [本地](<./JobsAsyncUIKit@Pods/.官网/index.html>) |
| [`JobsAvatarInitials`](<./JobsAvatarInitials@Pods/README.md>) | 昵称首字符头像 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAvatarInitials/>) · [本地](<./JobsAvatarInitials@Pods/.官网/index.html>) |
| [`JobsBasePopupView`](<./JobsBasePopupView@Pods/README.md>) | 双按钮弹窗基类 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBasePopupView/>) · [本地](<./JobsBasePopupView@Pods/.官网/index.html>) |
| [`JobsBaseUI`](<./JobsBaseUI@Pods/README.md>) | 基础视图与按钮 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBaseUI/>) · [本地](<./JobsBaseUI@Pods/.官网/index.html>) |
| [`JobsBioKit`](<./JobsBioKit@Pods/README.md>) | 本机身份验证 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBioKit/>) · [本地](<./JobsBioKit@Pods/.官网/index.html>) |
| [`JobsBitsMonitor`](<./JobsBitsMonitor@Pods/README.md>) | 实时网速悬浮标签 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBitsMonitor/>) · [本地](<./JobsBitsMonitor@Pods/.官网/index.html>) |
| [`JobsBlock`](<./JobsBlock@Pods/README.md>) | 强类型回调定义 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBlock/>) · [本地](<./JobsBlock@Pods/.官网/index.html>) |
| [`JobsBluetooth`](<./JobsBluetooth@Pods/README.md>) | 蓝牙命令与连接管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBluetooth/>) · [本地](<./JobsBluetooth@Pods/.官网/index.html>) |
| [`JobsByOCPods`](<./JobsByOCPods@Pods/README.md>) | 系统框架分类集合 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsByOCPods/>) · [本地](<./JobsByOCPods@Pods/.官网/index.html>) |
| [`JobsCallBackBlockDSL`](<./JobsCallBackBlockDSL@Pods/README.md>) | 对象回调链式配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCallBackBlockDSL/>) · [本地](<./JobsCallBackBlockDSL@Pods/.官网/index.html>) |
| [`JobsClass`](<./JobsClass@Pods/README.md>) | 运行时类信息查询 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsClass/>) · [本地](<./JobsClass@Pods/.官网/index.html>) |
| [`JobsClockView`](<./JobsClockView@Pods/README.md>) | 模拟时钟视图 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsClockView/>) · [本地](<./JobsClockView@Pods/.官网/index.html>) |
| [`JobsContactIndex`](<./JobsContactIndex@Pods/README.md>) | 联系人字母索引 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsContactIndex/>) · [本地](<./JobsContactIndex@Pods/.官网/index.html>) |
| [`JobsCountdownBtn`](<./JobsCountdownBtn@Pods/README.md>) | 验证码倒计时按钮 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCountdownBtn/>) · [本地](<./JobsCountdownBtn@Pods/.官网/index.html>) |
| [`JobsCryptography`](<./JobsCryptography@Pods/README.md>) | 数据摘要与加密工具 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCryptography/>) · [本地](<./JobsCryptography@Pods/.官网/index.html>) |
| [`JobsCustomView`](<./JobsCustomView@Pods/README.md>) | 日期区间选择面板 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCustomView/>) · [本地](<./JobsCustomView@Pods/.官网/index.html>) |
| [`JobsDebug`](<./JobsDebug@Pods/README.md>) | 调试日志格式化 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsDebug/>) · [本地](<./JobsDebug@Pods/.官网/index.html>) |
| [`JobsDebugPanel`](<./JobsDebugPanel@Pods/README.md>) | 浮动调试面板 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsDebugPanel/>) · [本地](<./JobsDebugPanel@Pods/.官网/index.html>) |
| [`JobsDeviceInfo`](<./JobsDeviceInfo@Pods/README.md>) | 应用与设备信息 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsDeviceInfo/>) · [本地](<./JobsDeviceInfo@Pods/.官网/index.html>) |
| [`JobsDropDownListView`](<./JobsDropDownListView@Pods/README.md>) | 下拉选项列表 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsDropDownListView/>) · [本地](<./JobsDropDownListView@Pods/.官网/index.html>) |
| [`JobsFiltrationView`](<./JobsFiltrationView@Pods/README.md>) | 交易类型标签筛选 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsFiltrationView/>) · [本地](<./JobsFiltrationView@Pods/.官网/index.html>) |
| [`JobsFuseAnimation`](<./JobsFuseAnimation@Pods/README.md>) | 刷新指示与融合动画 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsFuseAnimation/>) · [本地](<./JobsFuseAnimation@Pods/.官网/index.html>) |
| [`JobsGestureLock`](<./JobsGestureLock@Pods/README.md>) | 九宫格手势锁 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsGestureLock/>) · [本地](<./JobsGestureLock@Pods/.官网/index.html>) |
| [`JobsGetWindow`](<./JobsGetWindow@Pods/README.md>) | 多场景窗口定位 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsGetWindow/>) · [本地](<./JobsGetWindow@Pods/.官网/index.html>) |
| [`JobsHotLabel`](<./JobsHotLabel@Pods/README.md>) | 单行与多行标签 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsHotLabel/>) · [本地](<./JobsHotLabel@Pods/.官网/index.html>) |
| [`JobsIconfont`](<./JobsIconfont@Pods/README.md>) | 图标字体与远程资源 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsIconfont/>) · [本地](<./JobsIconfont@Pods/.官网/index.html>) |
| [`JobsImageNumberView`](<./JobsImageNumberView@Pods/README.md>) | 图片数字排版 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsImageNumberView/>) · [本地](<./JobsImageNumberView@Pods/.官网/index.html>) |
| [`JobsImageRotation`](<./JobsImageRotation@Pods/README.md>) | 视图旋转与时钟图标 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsImageRotation/>) · [本地](<./JobsImageRotation@Pods/.官网/index.html>) |
| [`JobsLanMgr`](<./JobsLanMgr@Pods/README.md>) | 应用内多语言管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsLanMgr/>) · [本地](<./JobsLanMgr@Pods/.官网/index.html>) |
| [`JobsLinkageMenuView`](<./JobsLinkageMenuView@Pods/README.md>) | 分类与内容联动菜单 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsLinkageMenuView/>) · [本地](<./JobsLinkageMenuView@Pods/.官网/index.html>) |
| [`JobsLoadingImage`](<./JobsLoadingImage@Pods/README.md>) | 资源包图片读取 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsLoadingImage/>) · [本地](<./JobsLoadingImage@Pods/.官网/index.html>) |
| [`JobsLocker`](<./JobsLocker@Pods/README.md>) | 共享状态互斥锁 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsLocker/>) · [本地](<./JobsLocker@Pods/.官网/index.html>) |
| [`JobsLuckyEnvelopeRain`](<./JobsLuckyEnvelopeRain@Pods/README.md>) | 红包雨交互动画 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsLuckyEnvelopeRain/>) · [本地](<./JobsLuckyEnvelopeRain@Pods/.官网/index.html>) |
| [`JobsMakes`](<./JobsMakes@Pods/README.md>) | 系统对象配置工厂 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMakes/>) · [本地](<./JobsMakes@Pods/.官网/index.html>) |
| [`JobsMarqueeView`](<./JobsMarqueeView@Pods/README.md>) | 跑马灯与轮播视图 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMarqueeView/>) · [本地](<./JobsMarqueeView@Pods/.官网/index.html>) |
| [`JobsMediaGrid`](<./JobsMediaGrid@Pods/README.md>) | 可编辑媒体网格 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMediaGrid/>) · [本地](<./JobsMediaGrid@Pods/.官网/index.html>) |
| [`JobsMenuView`](<./JobsMenuView@Pods/README.md>) | 菜单与子视图组合 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMenuView/>) · [本地](<./JobsMenuView@Pods/.官网/index.html>) |
| [`JobsMobileDB`](<./JobsMobileDB@Pods/README.md>) | 离线消息数据库演示 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMobileDB/>) · [本地](<./JobsMobileDB@Pods/.官网/index.html>) |
| [`JobsModel`](<./JobsModel@Pods/README.md>) | 通用业务与界面模型 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsModel/>) · [本地](<./JobsModel@Pods/.官网/index.html>) |
| [`JobsModelDSL`](<./JobsModelDSL@Pods/README.md>) | 模型链式配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsModelDSL/>) · [本地](<./JobsModelDSL@Pods/.官网/index.html>) |
| [`JobsMonitorNetwoking`](<./JobsMonitorNetwoking@Pods/README.md>) | 网络接收速率监测 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMonitorNetwoking/>) · [本地](<./JobsMonitorNetwoking@Pods/.官网/index.html>) |
| [`JobsNavBar`](<./JobsNavBar@Pods/README.md>) | 自定义导航栏 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsNavBar/>) · [本地](<./JobsNavBar@Pods/.官网/index.html>) |
| [`JobsNavigationTransitionMgr`](<./JobsNavigationTransitionMgr@Pods/README.md>) | 导航栈交互转场 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsNavigationTransitionMgr/>) · [本地](<./JobsNavigationTransitionMgr@Pods/.官网/index.html>) |
| [`JobsNetWorkTools`](<./JobsNetWorkTools@Pods/README.md>) | 网络流量采样器 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsNetWorkTools/>) · [本地](<./JobsNetWorkTools@Pods/.官网/index.html>) |
| [`JobsObjectBox`](<./JobsObjectBox@Pods/README.md>) | ObjectBox 人员记录桥接 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsObjectBox/>) · [本地](<./JobsObjectBox@Pods/.官网/index.html>) |
| [`JobsOCAudioRecorder`](<./JobsOCAudioRecorder@Pods/README.md>) | 录音与本地音频管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCAudioRecorder/>) · [本地](<./JobsOCAudioRecorder@Pods/.官网/index.html>) |
| [`JobsOCAvatarHistory`](<./JobsOCAvatarHistory@Pods/README.md>) | 历史头像展开与预览 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCAvatarHistory/>) · [本地](<./JobsOCAvatarHistory@Pods/.官网/index.html>) |
| [`JobsOCCalendar`](<./JobsOCCalendar@Pods/README.md>) | 可切换周月的日历 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCalendar/>) · [本地](<./JobsOCCalendar@Pods/.官网/index.html>) |
| [`JobsOCCallKit`](<./JobsOCCallKit@Pods/README.md>) | 系统来电接入 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCallKit/>) · [本地](<./JobsOCCallKit@Pods/.官网/index.html>) |
| [`JobsOCComment`](<./JobsOCComment@Pods/README.md>) | 多级评论列表 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCComment/>) · [本地](<./JobsOCComment@Pods/.官网/index.html>) |
| [`JobsOCCountryCodeCtrl`](<./JobsOCCountryCodeCtrl@Pods/README.md>) | 国家与电话区号 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCountryCodeCtrl/>) · [本地](<./JobsOCCountryCodeCtrl@Pods/.官网/index.html>) |
| [`JobsOCDefs`](<./JobsOCDefs@Pods/README.md>) | 公共宏与尺寸换算 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCDefs/>) · [本地](<./JobsOCDefs@Pods/.官网/index.html>) |
| [`JobsOCDeviceGuard`](<./JobsOCDeviceGuard@Pods/README.md>) | 设备风险报告 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCDeviceGuard/>) · [本地](<./JobsOCDeviceGuard@Pods/.官网/index.html>) |
| [`JobsOCDSL`](<./JobsOCDSL@Pods/README.md>) | UIKit 链式配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCDSL/>) · [本地](<./JobsOCDSL@Pods/.官网/index.html>) |
| [`JobsOCEditableList`](<./JobsOCEditableList@Pods/README.md>) | 可编辑列表 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCEditableList/>) · [本地](<./JobsOCEditableList@Pods/.官网/index.html>) |
| [`JobsOCExcel`](<./JobsOCExcel@Pods/README.md>) | 冻结行列表格 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCExcel/>) · [本地](<./JobsOCExcel@Pods/.官网/index.html>) |
| [`JobsOCGraphicCaptcha`](<./JobsOCGraphicCaptcha@Pods/README.md>) | 图形验证码 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCGraphicCaptcha/>) · [本地](<./JobsOCGraphicCaptcha@Pods/.官网/index.html>) |
| [`JobsOCKeyboardMgr`](<./JobsOCKeyboardMgr@Pods/README.md>) | 键盘避让 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCKeyboardMgr/>) · [本地](<./JobsOCKeyboardMgr@Pods/.官网/index.html>) |
| [`JobsOCListCellContextMenu`](<./JobsOCListCellContextMenu@Pods/README.md>) | 列表长按菜单 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCListCellContextMenu/>) · [本地](<./JobsOCListCellContextMenu@Pods/.官网/index.html>) |
| [`JobsOCListCellSwipeActions`](<./JobsOCListCellSwipeActions@Pods/README.md>) | 列表行侧滑按钮 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCListCellSwipeActions/>) · [本地](<./JobsOCListCellSwipeActions@Pods/.官网/index.html>) |
| [`JobsOCMarkdown`](<./JobsOCMarkdown@Pods/README.md>) | 本地 Markdown 阅读器 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCMarkdown/>) · [本地](<./JobsOCMarkdown@Pods/.官网/index.html>) |
| [`JobsOCMediaSourceSheet`](<./JobsOCMediaSourceSheet@Pods/README.md>) | 相册与拍摄选择面板 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCMediaSourceSheet/>) · [本地](<./JobsOCMediaSourceSheet@Pods/.官网/index.html>) |
| [`JobsOCNumberStepper`](<./JobsOCNumberStepper@Pods/README.md>) | 有界整数步进器 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCNumberStepper/>) · [本地](<./JobsOCNumberStepper@Pods/.官网/index.html>) |
| [`JobsOCOpen`](<./JobsOCOpen@Pods/README.md>) | 链接打开与页面跳转 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCOpen/>) · [本地](<./JobsOCOpen@Pods/.官网/index.html>) |
| [`JobsOCPatch`](<./JobsOCPatch@Pods/README.md>) | 本地方法补丁管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCPatch/>) · [本地](<./JobsOCPatch@Pods/.官网/index.html>) |
| [`JobsOCProtocols`](<./JobsOCProtocols@Pods/README.md>) | 跨组件协议定义 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCProtocols/>) · [本地](<./JobsOCProtocols@Pods/.官网/index.html>) |
| [`JobsOCRefresher`](<./JobsOCRefresher@Pods/README.md>) | 滚动视图刷新与加载 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCRefresher/>) · [本地](<./JobsOCRefresher@Pods/.官网/index.html>) |
| [`JobsOCRuntimeKits`](<./JobsOCRuntimeKits@Pods/README.md>) | 运行时弱关联 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCRuntimeKits/>) · [本地](<./JobsOCRuntimeKits@Pods/.官网/index.html>) |
| [`JobsOCSearcher`](<./JobsOCSearcher@Pods/README.md>) | 搜索与结果选择 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCSearcher/>) · [本地](<./JobsOCSearcher@Pods/.官网/index.html>) |
| [`JobsOCSkeletonView`](<./JobsOCSkeletonView@Pods/README.md>) | 加载骨架与微光 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCSkeletonView/>) · [本地](<./JobsOCSkeletonView@Pods/.官网/index.html>) |
| [`JobsOCSnowflake`](<./JobsOCSnowflake@Pods/README.md>) | 雪花序列号 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCSnowflake/>) · [本地](<./JobsOCSnowflake@Pods/.官网/index.html>) |
| [`JobsOCSplash`](<./JobsOCSplash@Pods/README.md>) | 启动内容展示 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCSplash/>) · [本地](<./JobsOCSplash@Pods/.官网/index.html>) |
| [`JobsOCStabilitySupport`](<./JobsOCStabilitySupport@Pods/README.md>) | 独立测试宿主场景 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCStabilitySupport/>) · [本地](<./JobsOCStabilitySupport@Pods/.官网/index.html>) |
| [`JobsOCTimer`](<./JobsOCTimer@Pods/README.md>) | 多内核计时器 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCTimer/>) · [本地](<./JobsOCTimer@Pods/.官网/index.html>) |
| [`JobsOCTimerMgr`](<./JobsOCTimerMgr@Pods/README.md>) | 计时任务分组管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCTimerMgr/>) · [本地](<./JobsOCTimerMgr@Pods/.官网/index.html>) |
| [`JobsOCTools`](<./JobsOCTools@Pods/README.md>) | 通用界面与应用工具 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCTools/>) · [本地](<./JobsOCTools@Pods/.官网/index.html>) |
| [`JobsOCUILabelScrolling`](<./JobsOCUILabelScrolling@Pods/README.md>) | 标签溢出滚动 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCUILabelScrolling/>) · [本地](<./JobsOCUILabelScrolling@Pods/.官网/index.html>) |
| [`JobsOCVideoRecorder`](<./JobsOCVideoRecorder@Pods/README.md>) | 短视频录制 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCVideoRecorder/>) · [本地](<./JobsOCVideoRecorder@Pods/.官网/index.html>) |
| [`JobsOCVoicePlayback`](<./JobsOCVoicePlayback@Pods/README.md>) | 语音波形与倍速播放 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCVoicePlayback/>) · [本地](<./JobsOCVoicePlayback@Pods/.官网/index.html>) |
| [`JobsOCWebSocket`](<./JobsOCWebSocket@Pods/README.md>) | WebSocket 连接管理 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCWebSocket/>) · [本地](<./JobsOCWebSocket@Pods/.官网/index.html>) |
| [`JobsPresentTransitionMgr`](<./JobsPresentTransitionMgr@Pods/README.md>) | 模态控制器转场 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsPresentTransitionMgr/>) · [本地](<./JobsPresentTransitionMgr@Pods/.官网/index.html>) |
| [`JobsProgressBar`](<./JobsProgressBar@Pods/README.md>) | 可拖动进度条 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsProgressBar/>) · [本地](<./JobsProgressBar@Pods/.官网/index.html>) |
| [`JobsRandomUtils`](<./JobsRandomUtils@Pods/README.md>) | 随机整数与范围工具 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsRandomUtils/>) · [本地](<./JobsRandomUtils@Pods/.官网/index.html>) |
| [`JobsRichTextUtils`](<./JobsRichTextUtils@Pods/README.md>) | 富文本构建与样式 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsRichTextUtils/>) · [本地](<./JobsRichTextUtils@Pods/.官网/index.html>) |
| [`JobsRustOCR`](<./JobsRustOCR@Pods/README.md>) | 离线图片文字识别 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsRustOCR/>) · [本地](<./JobsRustOCR@Pods/.官网/index.html>) |
| [`JobsScreenCapture`](<./JobsScreenCapture@Pods/README.md>) | 视图截图与截屏观察 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsScreenCapture/>) · [本地](<./JobsScreenCapture@Pods/.官网/index.html>) |
| [`JobsStringUtils`](<./JobsStringUtils@Pods/README.md>) | 字符串与链接转换 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsStringUtils/>) · [本地](<./JobsStringUtils@Pods/.官网/index.html>) |
| [`JobsSuspend`](<./JobsSuspend@Pods/README.md>) | 可拖动悬浮控件 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsSuspend/>) · [本地](<./JobsSuspend@Pods/.官网/index.html>) |
| [`JobsTabBarCtrl`](<./JobsTabBarCtrl@Pods/README.md>) | 按钮与分页控制器 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsTabBarCtrl/>) · [本地](<./JobsTabBarCtrl@Pods/.官网/index.html>) |
| [`JobsTimeUtils`](<./JobsTimeUtils@Pods/README.md>) | 时间戳与日期格式化 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsTimeUtils/>) · [本地](<./JobsTimeUtils@Pods/.官网/index.html>) |
| [`JobsUploadingProgressView`](<./JobsUploadingProgressView@Pods/README.md>) | 上传进度提示 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsUploadingProgressView/>) · [本地](<./JobsUploadingProgressView@Pods/.官网/index.html>) |
| [`JobsViewNavigator`](<./JobsViewNavigator@Pods/README.md>) | 视图栈导航 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsViewNavigator/>) · [本地](<./JobsViewNavigator@Pods/.官网/index.html>) |
| [`JobsViewPush`](<./JobsViewPush@Pods/README.md>) | 视图推入与手势关闭 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsViewPush/>) · [本地](<./JobsViewPush@Pods/.官网/index.html>) |
| [`JobsWallet`](<./JobsWallet@Pods/README.md>) | 钱包卡片堆叠布局 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsWallet/>) · [本地](<./JobsWallet@Pods/.官网/index.html>) |
| [`JXCategoryViewExtra`](<./JXCategoryViewExtra@Pods/README.md>) | 分类标签栏扩展 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JXCategoryViewExtra/>) · [本地](<./JXCategoryViewExtra@Pods/.官网/index.html>) |
| [`LMJDropdownMenuExtra`](<./LMJDropdownMenuExtra@Pods/README.md>) | 下拉菜单按钮扩展 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/LMJDropdownMenuExtra/>) · [本地](<./LMJDropdownMenuExtra@Pods/.官网/index.html>) |
| [`MGSwipeTableCellExtra`](<./MGSwipeTableCellExtra@Pods/README.md>) | 侧滑单元格配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/MGSwipeTableCellExtra/>) · [本地](<./MGSwipeTableCellExtra@Pods/.官网/index.html>) |
| [`MJRefreshExtra`](<./MJRefreshExtra@Pods/README.md>) | 刷新控件样式扩展 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/MJRefreshExtra/>) · [本地](<./MJRefreshExtra@Pods/.官网/index.html>) |
| [`RACExtra`](<./RACExtra@Pods/README.md>) | 键路径与作用域宏 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/RACExtra/>) · [本地](<./RACExtra@Pods/.官网/index.html>) |
| [`ReachabilityExtra`](<./ReachabilityExtra@Pods/README.md>) | 蜂窝网络可达性配置 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/ReachabilityExtra/>) · [本地](<./ReachabilityExtra@Pods/.官网/index.html>) |
| [`SRWebSocketExtra`](<./SRWebSocketExtra@Pods/README.md>) | WebSocket 请求与回调队列 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/SRWebSocketExtra/>) · [本地](<./SRWebSocketExtra@Pods/.官网/index.html>) |
| [`SYSAlertControllerExtra`](<./SYSAlertControllerExtra@Pods/README.md>) | 系统弹窗与操作菜单 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/SYSAlertControllerExtra/>) · [本地](<./SYSAlertControllerExtra@Pods/.官网/index.html>) |
| [`SZTextViewExtra`](<./SZTextViewExtra@Pods/README.md>) | 多行输入占位样式 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/SZTextViewExtra/>) · [本地](<./SZTextViewExtra@Pods/.官网/index.html>) |
| [`TFPopupExtra`](<./TFPopupExtra@Pods/README.md>) | 自定义弹层与动画 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/TFPopupExtra/>) · [本地](<./TFPopupExtra@Pods/.官网/index.html>) |
| [`This`](<./This@Pods/README.md>) | 基础对象类型 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/This/>) · [本地](<./This@Pods/.官网/index.html>) |
| [`UIBaseTextFieldDSL`](<./UIBaseTextFieldDSL@Pods/README.md>) | 自定义输入框链式样式 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/UIBaseTextFieldDSL/>) · [本地](<./UIBaseTextFieldDSL@Pods/.官网/index.html>) |
| [`WHToastExtra`](<./WHToastExtra@Pods/README.md>) | 轻量操作结果提示 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/WHToastExtra/>) · [本地](<./WHToastExtra@Pods/.官网/index.html>) |
| [`YTKNetworkExtra`](<./YTKNetworkExtra@Pods/README.md>) | 网络请求与参数过滤 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/YTKNetworkExtra/>) · [本地](<./YTKNetworkExtra@Pods/.官网/index.html>) |
| [`ZFPlayerExtra`](<./ZFPlayerExtra@Pods/README.md>) | 视频播放与控制层扩展 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/ZFPlayerExtra/>) · [本地](<./ZFPlayerExtra@Pods/.官网/index.html>) |
| [`ZMJCellExtra`](<./ZMJCellExtra@Pods/README.md>) | 甘特图单元格样式 | 本地组件 | [查看官网](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/ZMJCellExtra/>) · [本地](<./ZMJCellExtra@Pods/.官网/index.html>) |
| [`BEMCheckBox`](<ManualByOCPods@Pods/BEMCheckBox/BEMCheckBox.podspec>) | 动画复选框 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/BEMCheckBox.html>) · [本地](<./.官网/接入/BEMCheckBox.html>) |
| [`BRPickerView`](<ManualByOCPods@Pods/BRPickerView/BRPickerView.podspec>) | 日期与滚轮选择器 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/BRPickerView.html>) · [本地](<./.官网/接入/BRPickerView.html>) |
| [`DeviceKit`](<ManualByOCPods@Pods/DeviceKit/DeviceKit.podspec>) | 设备型号与能力 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/DeviceKit.html>) · [本地](<./.官网/接入/DeviceKit.html>) |
| [`FSCalendar`](<ManualByOCPods@Pods/FSCalendar/FSCalendar.podspec>) | 日历与日期选择 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/FSCalendar.html>) · [本地](<./.官网/接入/FSCalendar.html>) |
| [`GTCaptcha4`](<ManualByOCPods@Pods/GTCaptcha4/GTCaptcha4.podspec>) | 极验行为验证 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/GTCaptcha4.html>) · [本地](<./.官网/接入/GTCaptcha4.html>) |
| [`TABAnimated`](<ManualByOCPods@Pods/TABAnimated/TABAnimated.podspec>) | 骨架屏动画 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/TABAnimated.html>) · [本地](<./.官网/接入/TABAnimated.html>) |
| [`Texture`](<ManualByOCPods@Pods/Texture/Texture.podspec>) | 异步界面渲染 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/Texture.html>) · [本地](<./.官网/接入/Texture.html>) |
| [`TFPopup`](<ManualByOCPods@Pods/TFPopup/TFPopup.podspec>) | 自定义弹层 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/TFPopup.html>) · [本地](<./.官网/接入/TFPopup.html>) |
| [`TKPermissionKit`](<ManualByOCPods@Pods/TKPermissionKit/TKPermissionKit.podspec>) | 系统权限管理 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/TKPermissionKit.html>) · [本地](<./.官网/接入/TKPermissionKit.html>) |
| [`WMZCode`](<ManualByOCPods@Pods/WMZCode/WMZCode.podspec>) | 滑块验证视图 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/WMZCode.html>) · [本地](<./.官网/接入/WMZCode.html>) |
| [`XYColorOC`](<ManualByOCPods@Pods/XYColorOC/XYColorOC.podspec>) | 动态颜色适配 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/XYColorOC.html>) · [本地](<./.官网/接入/XYColorOC.html>) |
| [`YYKits`](<ManualByOCPods@Pods/YYKits/YYKits.podspec>) | 帧率与弱引用工具 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/YYKits.html>) · [本地](<./.官网/接入/YYKits.html>) |
| [`ZBNetworking`](<ManualByOCPods@Pods/ZBNetworking/ZBNetworking.podspec>) | 网络请求与缓存 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/ZBNetworking.html>) · [本地](<./.官网/接入/ZBNetworking.html>) |
| [`ZWPullMenuView`](<ManualByOCPods@Pods/ZWPullMenuView/ZWPullMenuView.podspec>) | 锚点下拉菜单 | 手工接入 | [接入说明](<https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/接入/ZWPullMenuView.html>) · [本地](<./.官网/接入/ZWPullMenuView.html>) |
<!-- /catalog -->

环图的每个扇区显示该类组件数和占比，按目录总数计算，保留一位小数。点击扇区或图例可筛选，再点一次取消筛选。

## 二、<span id="sync">同步目录</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[GitHub Actions](../.github/workflows/website-pages.yml) 将目录与子站一起发布到 [GitHub Pages](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/)。同仓两个分支共同构建，分别使用 `main/JobsOCModules/` 和 `byPods/JobsOCModules/`。在本地双击 `.官网/index.html` 可离线使用，外援链接需联网。

从本目录执行 `node .官网/生成目录.mjs` 更新汇总页和本文标记区。执行 `node .官网/生成目录.mjs --check` 只读核对。只有升级图形依赖或演示脚本时，才需要按[生成器说明](../Scripts/组件官网.mjs/README.md)安装开发依赖并运行 `node .官网/构建图形.mjs ../Scripts/组件官网.mjs`。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
