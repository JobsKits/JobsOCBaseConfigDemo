# JobsOCAvatarHistory

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、接入与数据边界](#usage)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

头像头部交给 [**UIKit**](https://developer.apple.com/documentation/uikit) 表格管理。宿主继续持有列表代理，把滚动变化和松手目标发给组件。组件用 [**Masonry**](https://github.com/SnapKit/Masonry) 布局，轮播使用工程既有 JobsOCTimer。

## 一、<span id="usage">接入与数据边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 创建 `JobsOCAvatarHistoryView` 后通过 `attachToTableView:` 设置为空表头，按当前头像优先传入含稳定 ID 的 `JobsOCAvatarHistoryItem`。
- 转发 `scrollViewDidScroll:`、`scrollViewWillEndDragging:withVelocity:targetContentOffset:` 及停止滚动回调。设置 `playbackActive` 表示宿主是否可交互，弹窗或编辑时暂停 `interactionSuspended`。
- `onAvatarTap` 可调用 `showMediaSourceSheetFrom:libraryTitle:cameraTitle:cancelTitle:selection:`，通过 `JobsOCMediaSourceSheet` 选择相册、照相或取消。相册和照相回调交给宿主打开系统选择器，并在结束时恢复 `interactionSuspended`。`onLongPressItem` 回传当前项目，收到删除确认后用更新后的历史调用 `applyItems:`。宿主处理媒体权限和持久化。
- 需要区分当前项和历史时调用 `applyCurrentItem:historyItems:`。只有用户上滑收起才会通过 `onUserCollapse` 回传收起前可见的原项。宿主确认后更新当前项和历史。
- 展开区域无圆角。条目可带 `UIImage` 动画帧或由宿主管理的本地视频 URL，视频由 ZFPlayer 的 AVPlayer 子规格播放，默认静音循环。准备或缓冲时在中间转圈，右上角可切换音频。退出、切页、折叠或失焦时暂停媒体。
- 示例入口见[头像伸缩与历史轮播](../../项目相关报告.md/头像伸缩与历史轮播需求.md)。

`Stability` 测试入口为 `JobsOCAvatarHistory-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
