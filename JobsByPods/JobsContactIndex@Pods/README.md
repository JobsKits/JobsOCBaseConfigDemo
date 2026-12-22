# JobsContactIndex

## 🔥 <span id="前言">前言</span>

> 当前总行数：6（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`JobsContactIndexView` 提供 A–Z / # 索引、可用分组、当前选中分组、带尖头的触摸指示、触感回馈和 VoiceOver 调节操作。

## 一、<span id="usage">分组更新与宿主接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`preferredHeight` 按每项 14pt 计算，宿主可将索引居中并约束在可见区域内。选中字形结合系统字号放大 15%。指示器使用透明画布，主题气泡绘制自身底色。

由宿主用 `updateAvailable` 提供实际存在的分组，在回调里滚动列表；列表主动滚动时用 `showSelection` 更新高亮。额外的星标分组、颜色、无障碍标签和轻触音效由宿主注入。

`JobsIndexedContactsViewController(contacts:)` 展示分组列表及圆形姓名头像。现有 `avatarTextForName:` 和 `avatarBackgroundColorForName:` API 委托给与朋友圈共用的 `JobsAvatarInitials`，支持汉字、组合 Emoji、数字和十种固定底色。点头像或整行时，宿主可通过 `contactSelectionHandler` 接收姓名。OC Demo 接到现有文字提示。组件使用 UIKit 与 Masonry。 [头像组件](../JobsAvatarInitials@Pods/README.md)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
