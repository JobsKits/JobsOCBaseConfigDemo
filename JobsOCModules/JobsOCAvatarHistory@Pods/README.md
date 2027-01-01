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

> 当前总行数：47（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**历史头像展开与预览**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCAvatarHistory/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

将当前头像和历史图片、视频挂到表格顶部，支持下拉展开与分页浏览。

**适用环境**　`JobsOCAvatarHistory 1.0.0` · `iOS 16.6 及以上`　[JobsOCAvatarHistory.podspec](./JobsOCAvatarHistory.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCTimer](../JobsOCTimer@Pods/.官网/index.html)、[JobsOCMediaSourceSheet](../JobsOCMediaSourceSheet@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)、[ZFPlayer/AVPlayer](https://github.com/renzifeng/ZFPlayer)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCAvatarHistory', :path => './JobsOCModules/JobsOCAvatarHistory@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCAvatarHistory
```

**调用示例**　history 为视图属性，placeholder 为 UIImage，current 和 items 使用 JobsOCAvatarHistoryItem。表格代理需转发滚动和结束拖动事件。

```objc
#import <JobsOCAvatarHistory/JobsOCAvatarHistory.h>

self.history = [[JobsOCAvatarHistoryView alloc] initWithPlaceholder:placeholder];
[self.history attachToTableView:tableView];
[self.history applyCurrentItem:current historyItems:items];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCAvatarHistory"]
  P --> A["JobsOCAvatarHistoryView"]
  A --> B["跟随表格滚动展开"]
  P -.-> D["JobsOCTimer · JobsOCMediaSourceSheet 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["当前头像与历史记录"] --> B["JobsOCAvatarHistoryView"] --> C["跟随表格滚动展开"] --> D["头像分页预览"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCAvatarHistory.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCAvatarHistory.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCAvatarHistory@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

头像头部交给 [**UIKit**](https://developer.apple.com/documentation/uikit) 表格管理。宿主继续持有列表代理，把滚动变化和松手目标发给组件。组件用 [**Masonry**](https://github.com/SnapKit/Masonry) 布局，轮播使用工程既有 JobsOCTimer。

## 一、<span id="usage">接入与数据边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 创建 `JobsOCAvatarHistoryView` 后通过 `attachToTableView:` 设置为空表头，按当前头像优先传入含稳定 ID 的 `JobsOCAvatarHistoryItem`。
- 转发 `scrollViewDidScroll:`、`scrollViewWillEndDragging:withVelocity:targetContentOffset:` 及停止滚动回调。设置 `playbackActive` 表示宿主是否可交互，弹窗或编辑时暂停 `interactionSuspended`。
- `onAvatarTap` 可调用 `showMediaSourceSheetFrom:libraryTitle:cameraTitle:cancelTitle:selection:`，通过 `JobsOCMediaSourceSheet` 选择相册、照相或取消。相册和照相回调交给宿主打开系统选择器，并在结束时恢复 `interactionSuspended`。`onLongPressItem` 回传当前项目，收到删除确认后用更新后的历史调用 `applyItems:`。宿主处理媒体权限和持久化。
- 需要区分当前项和历史时调用 `applyCurrentItem:historyItems:`。只有用户上滑收起才会通过 `onUserCollapse` 回传收起前可见的原项。宿主确认后更新当前项和历史。
- 展开区域无圆角。条目可带 `UIImage` 动画帧或由宿主管理的本地视频 URL，视频由 ZFPlayer 的 AVPlayer 子规格播放，默认静音循环。准备或缓冲时在中间转圈，右上角可切换音频。退出、切页、折叠或失焦时暂停媒体。
- 示例入口见[头像伸缩与历史轮播](../../.项目相关报告/头像伸缩与历史轮播需求.md)。

`Stability` 测试入口为 `JobsOCAvatarHistory-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
