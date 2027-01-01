# JobsContactIndex

## 🔥 <span id="前言">前言</span>

> 当前总行数：40（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**联系人字母索引**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsContactIndex/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把姓名列表按字母分组，并提供可滑动、可通过辅助功能调节的侧边索引。

**适用环境**　`JobsContactIndex 1.0.0` · `iOS 12.0 及以上`　[JobsContactIndex.podspec](./JobsContactIndex.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsAvatarInitials](../JobsAvatarInitials@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsContactIndex', :path => './JobsOCModules/JobsContactIndex@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsContactIndex
```

**调用示例**　在导航栈中的控制器使用。自建列表只接索引控件时，通过 updateAvailable 提供实际分组，用 showSelection 同步高亮。

```objc
#import <JobsContactIndex/JobsContactIndex.h>

NSArray *names = @[@"林溪", @"Amy", @"陈晨"];
JobsIndexedContactsViewController *page = [[JobsIndexedContactsViewController alloc] initWithContacts:names];
[self.navigationController pushViewController:page animated:YES];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsContactIndex"]
  P --> A["JobsIndexedContactsViewController"]
  A --> B["分组并生成头像"]
  P -.-> D["JobsAvatarInitials · Masonry"]
```

**关键流程图**

```mermaid
flowchart LR
  A["姓名数组"] --> B["JobsIndexedContactsViewController"] --> C["分组并生成头像"] --> D["可定位的联系人列表"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsContactIndex.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsContactIndex.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsContactIndex@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsContactIndexView` 提供 A–Z / # 索引、可用分组、当前选中分组、带尖头的触摸指示、触感回馈和 VoiceOver 调节操作。

## 一、<span id="usage">分组更新与宿主接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`preferredHeight` 按每项 14pt 计算，宿主可将索引居中并约束在可见区域内。选中字形结合系统字号放大 15%。指示器使用透明画布，主题气泡绘制自身底色。

由宿主用 `updateAvailable` 提供实际存在的分组，在回调里滚动列表；列表主动滚动时用 `showSelection` 更新高亮。额外的星标分组、颜色、无障碍标签和轻触音效由宿主注入。

`JobsIndexedContactsViewController(contacts:)` 展示分组列表及圆形姓名头像。现有 `avatarTextForName:` 和 `avatarBackgroundColorForName:` API 委托给与朋友圈共用的 `JobsAvatarInitials`，支持汉字、组合 Emoji、数字和十种固定底色。点头像或整行时，宿主可通过 `contactSelectionHandler` 接收姓名。OC Demo 接到现有文字提示。组件使用 UIKit 与 Masonry。 [头像组件](../JobsAvatarInitials@Pods/README.md)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
