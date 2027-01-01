# JobsAsyncMediaGrid · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：42（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**异步缩略图网格**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAsyncMediaGrid/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在可编辑媒体网格中异步解码静态缩略图，保留预览和拖动交互。

**适用环境**　`JobsAsyncMediaGrid 0.1.0` · `iOS 16.6 及以上`　[JobsAsyncMediaGrid.podspec](./JobsAsyncMediaGrid.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsMediaGrid](../JobsMediaGrid@Pods/.官网/index.html)、[JobsAsyncUIKit](../JobsAsyncUIKit@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAsyncMediaGrid', :path => './JobsOCModules/JobsAsyncMediaGrid@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsAsyncMediaGrid
```

**调用示例**　在主线程的控制器中传入 JobsOCMediaItem 数组 items。可通过 onItemsChanged 将编辑结果写回数据源。

```objc
#import <JobsAsyncMediaGrid/JobsAsyncMediaGrid.h>

JobsOCAsyncMediaGridView *grid = [[JobsOCAsyncMediaGridView alloc] initWithFrame:self.view.bounds];
grid.presenter = self;
grid.items = items;
grid.editing = YES;
[self.view addSubview:grid];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAsyncMediaGrid"]
  P --> A["JobsOCAsyncMediaGridView"]
  A --> B["异步解码静态图"]
  P -.-> D["JobsMediaGrid · JobsAsyncUIKit"]
```

**关键流程图**

```mermaid
flowchart LR
  A["媒体列表"] --> B["JobsOCAsyncMediaGridView"] --> C["异步解码静态图"] --> D["更新网格缩略图"]
```

**数据库与版本**　沿用 JobsMediaGrid 的临时视频文件管理，静态缩略图交由异步视图渲染，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAsyncMediaGrid.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAsyncMediaGrid.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsAsyncMediaGrid@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCAsyncMediaGridView` 继承 `JobsMediaGrid` 的方形布局、选择、编辑和全屏预览。

## 一、<span id="usage">示例入口与工程集成</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

静态缩略图交给 `JobsAsyncUIKitImageView` 解码，动图使用 UIKit 播放，视频海报在后台准备。主线程承载点击、约束和交互，复用的静态缩略图清理旧数据或 URL。

在「基础功能与导航容器 → 九宫格」中选择 JobsAsyncUIKit 示例。调用方通过同样的 `items`、`editing` 和 `onItemsChanged` API 操作。Stability 验证静态缩略图实际由异步渲染宿主创建，并检查复用清理。

在 `Podfile.deps` 中通过 `:testspecs => ['Stability']` 启用独立测试。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
