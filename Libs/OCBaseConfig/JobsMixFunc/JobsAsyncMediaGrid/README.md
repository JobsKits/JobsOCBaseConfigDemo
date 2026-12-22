# JobsAsyncMediaGrid · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：6（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`JobsOCAsyncMediaGridView` 继承 `JobsMediaGrid` 的方形布局、选择、编辑和全屏预览。

## 一、<span id="usage">示例入口与工程集成</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

静态缩略图交给 `JobsAsyncUIKitImageView` 解码，动图使用 UIKit 播放，视频海报在后台准备。主线程承载点击、约束和交互，复用的静态缩略图清理旧数据或 URL。

在「基础功能与导航容器 → 九宫格」中选择 JobsAsyncUIKit 示例。调用方通过同样的 `items`、`editing` 和 `onItemsChanged` API 操作。Stability 验证静态缩略图实际由异步渲染宿主创建，并检查复用清理。

组件直接编入主 Target。测试位于宿主 `JobsOCBaseConfigDemoTests` 的 `Tests/ComponentStability`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
