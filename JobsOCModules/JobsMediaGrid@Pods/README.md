# JobsMediaGrid · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：50（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**可编辑媒体网格**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMediaGrid/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

将静态图、动图和视频放进同一网格，支持增删、调整顺序和全屏预览。

**适用环境**　`JobsMediaGrid 0.1.0` · `iOS 16.6 及以上`　[JobsMediaGrid.podspec](./JobsMediaGrid.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCMediaSourceSheet](../JobsOCMediaSourceSheet@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMediaGrid', :path => './JobsOCModules/JobsMediaGrid@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsMediaGrid
```

**调用示例**　photoURL 和 videoURL 为可读取的媒体 NSURL。主线程更新网格，使用 onItemsChanged 接收结果并持久化。

```objc
#import <JobsMediaGrid/JobsMediaGrid.h>

JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:self.view.bounds];
grid.presenter = self;
grid.items = @[[JobsOCMediaItem imageAtURL:photoURL kind:JobsOCMediaKindImage],
               [JobsOCMediaItem videoAtURL:videoURL]];
grid.editing = YES;
[self.view addSubview:grid];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMediaGrid"]
  P --> A["JobsOCMediaItem"]
  A --> B["JobsOCMediaGridView"]
  P -.-> D["JobsOCMediaSourceSheet · JobsOCDSL"]
```

**关键流程图**

```mermaid
flowchart LR
  A["图片与视频地址"] --> B["JobsOCMediaItem"] --> C["JobsOCMediaGridView"] --> D["编辑结果回调"]
```

**数据库与版本**　从选择器导入的视频可复制到临时目录，组件拥有的副本在媒体项释放时清理，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMediaGrid.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMediaGrid.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsMediaGrid@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

三列方形媒体格最多接收九项。`JobsOCMediaItem` 可接收本地静态图、GIF 等动图数据及视频 URL。

## 一、<span id="actions">预览与编辑</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

非编辑状态按数组顺序紧凑铺排，点按或长按任一资源进入同一全屏黑底预览。左右划切换，底部圆点指示进度。图片支持捏合和双击放大，视频默认静音。图片恢复到基准缩放后，可向上或向下拖动关闭预览。

两种模式下长按已有资源格都触发一次强触感反馈。打开 `editing` 后出现描边加号格，打开共用的底部资源来源面板，依次显示「📷 拍摄」「从手机相册选择」和独立的「取消」。资源按相册选择顺序追加。编辑时长按资源格触发错开相位的左右轻晃。原地松开进入浏览，移动后可换位或放到带垃圾桶图标的底部红区删除。删除后其余格子带动画向前补齐，加号始终排在末尾，满九项时隐藏。结束拖动或退出编辑会停止晃动，系统启用减少动态效果时省略晃动和移位动画。使用 `onItemsChanged` 接收编辑结果。长按、浏览拖退和双击放大均复用现有 UIView 手势封装。

## 二、<span id="usage">布局、权限与接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsOCMediaGridView` 按宽度与行数计算自身高度，可以放进 Masonry 定宽容器或竖向 `UIStackView`。可传入弱引用的 `presenter` 或让控件自动寻找宿主控制器。相机依赖宿主的 `NSCameraUsageDescription`，录制带声视频时也需要 `NSMicrophoneUsageDescription`。相册使用系统选取器，视频选取后为当前媒体项保留临时副本。持久保存媒体时由宿主接管存储。

```objc
#import <JobsMediaGrid/JobsMediaGrid.h>

JobsOCMediaGridView *grid = [[JobsOCMediaGridView alloc] initWithFrame:CGRectZero];
grid.presenter = self;
grid.items = @[[JobsOCMediaItem imageAtURL:photoURL kind:JobsOCMediaKindImage],
               [JobsOCMediaItem videoAtURL:videoURL]];
grid.editing = YES;
```

## 三、<span id="demos">示例与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

在「基础功能与导航容器 → 九宫格」中选择 UIKit 示例。默认资源复用随包 JPEG、GIF 和 MP4。Stability 覆盖容量、添加格推进、编辑权限、重排、删除后补位与批量追加、全屏初始索引。

在 `Podfile.deps` 中通过 `:testspecs => ['Stability']` 启用独立测试。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
