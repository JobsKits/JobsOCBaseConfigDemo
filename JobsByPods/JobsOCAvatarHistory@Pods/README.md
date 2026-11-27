# JobsOCAvatarHistory

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

头像头部交给 [**UIKit**](https://developer.apple.com/documentation/uikit) 表格管理。宿主继续持有列表代理，把滚动变化和松手目标发给组件。组件用 [**Masonry**](https://github.com/SnapKit/Masonry) 布局，轮播使用工程既有 JobsOCTimer。

## 一、<span id="usage">接入与数据边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 创建 `JobsOCAvatarHistoryView` 后通过 `attachToTableView:` 设置为空表头，按当前头像优先传入含稳定 ID 的 `JobsOCAvatarHistoryItem`。
- 转发 `scrollViewDidScroll:`、`scrollViewWillEndDragging:withVelocity:targetContentOffset:` 及停止滚动回调。设置 `playbackActive` 表示宿主是否可交互，弹窗或编辑时暂停 `interactionSuspended`。
- `onAvatarTap` 触发宿主换头像，`onLongPressItem` 只回传当前项目。收到删除确认后用更新后的历史调用 `applyItems:`。宿主保管数据权限、持久化及删除责任。
- 需要区分当前项和历史时调用 `applyCurrentItem:historyItems:`。只有用户上滑收起才会通过 `onUserCollapse` 回传收起前可见的原项。宿主确认后更新当前项和历史。
- 展开区域无圆角。条目可带 `UIImage` 动画帧或由宿主管理的本地视频 URL，视频静音循环。退出、切页、折叠或失焦时暂停媒体。
- 示例入口见[头像伸缩与历史轮播](../../项目相关报告.md/头像伸缩与历史轮播需求.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
