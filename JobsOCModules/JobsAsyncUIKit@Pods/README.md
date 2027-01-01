# JobsAsyncUIKit · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：48（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**异步图文渲染**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAsyncUIKit/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在 UIKit 视图中显示文字和图片，将耗时的绘制工作交给异步渲染组件。

**适用环境**　`JobsAsyncUIKit 0.1.0` · `iOS 16.6 及以上`　[JobsAsyncUIKit.podspec](./JobsAsyncUIKit.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAsyncUIKit', :path => './JobsOCModules/JobsAsyncUIKit@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsAsyncUIKit
```

**调用示例**　在控制器主线程设置视图属性和布局。标签需有可用尺寸，异步结果才能按预期展示。

```objc
#import <JobsAsyncUIKit/JobsAsyncUIKit.h>

JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectMake(16, 80, 280, 60)];
label.text = @"异步绘制的消息摘要";
label.numberOfLines = 2;
[self.view addSubview:label];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAsyncUIKit"]
  P --> A["JobsAsyncUIKitLabel"]
  A --> B["异步生成绘制结果"]
```

**关键流程图**

```mermaid
flowchart LR
  A["文本与尺寸"] --> B["JobsAsyncUIKitLabel"] --> C["异步生成绘制结果"] --> D["标签显示"]
```

**数据库与版本**　图像视图可读取本地 URL，系统文档选择器的导入方式由调用方决定，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAsyncUIKit.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAsyncUIKit.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsAsyncUIKit@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

JobsAsyncUIKit 为 [**UIKit**](https://developer.apple.com/documentation/uikit) 提供异步文本、图片和图形宿主。本工程使用本地 Pods，模块入口为 `JobsAsyncUIKit.h`，部署基线为 iOS 16.6。 宿主是普通 `UIView`，现有 [**Masonry**](https://github.com/SnapKit/Masonry) 约束继续适用。

## 一、<span id="host">宿主视图与控件配置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```objective-c
@import JobsAsyncUIKit;

JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectZero];
label.text = @"文字和 👩🏽‍💻";
label.numberOfLines = 2;
[container addSubview:label];
```

开启动态字体时传入基准字号的字体。使用调用方已经按目标字号配置的字体时，关闭宿主的自动字号调整。

`JobsAsyncUIKitControls` 在主线程创建原生 UIKit 宿主，可直接接受 Masonry 约束。常用工厂包括 `view`、`label`、`imageView`、`button`、`stackView`、`scrollView`、`tableViewWithStyle:`、`tableCellWithStyle:reuseIdentifier:`、`collectionViewWithLayout:`、`viewController` 和 `navigationControllerWithRoot:`。异步内容仍使用对应的 JobsAsyncUIKit 文本、图形或图片宿主。

列表配置可在同一条 DSL 链中调用 `byRegisterCellOnID`、`byRegisterHeaderFooterOnID` 和 `byRegisterSupplementaryView`，再用 `byAccessibilityIdentifier` 设置固定无障碍标识。使用自定义复用 ID 时，数据源沿用注册时传入的字符串。

在主线程配置和约束控件。用 `measureForWidth:completion:` 异步测量文本，支持组合字符、字级、段落方向和链接命中。图片支持 `NSData`、文件 URL 和 HTTP(S) URL。ImageIO 以目标尺寸缩图，远程结果以独立标识确认，渲染按代次验证。自定义图形支持路径、渐变和描边。OC 渲染器合并同键作业，调用方可以独立取消订阅。

## 二、<span id="demos">示例与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

应用示例在 `Demo@JobsAsyncUIKit` 分为「控件全配置」和「朋友圈」。最小控件示例以对应 UIKit 类型命名。公开的 `JobsAsyncUIKitControls` 构造常用控件、容器和系统面板；异步绘制用 `JobsAsyncUIKitLabel`、`JobsAsyncUIKitImageView` 和 `JobsAsyncUIKitShapeView`。

从应用的「功能实验室」进入控件全配置和朋友圈。从工作区开启 `JobsAsyncUIKit` Scheme 运行 `Stability` XCTest，App Scheme 提供首页入口和互动 UI 测试。 [Demo](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@JobsAsyncUIKit/>) · [资产盘点](../../.项目相关报告/App骨架功能盘点.md#jobsasyncuikit-assets)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
