# JobsAsyncUIKit · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：14（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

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

从应用的「功能实验室」进入控件全配置和朋友圈。从工作区开启 `JobsAsyncUIKit` Scheme 运行 `Stability` XCTest，App Scheme 提供首页入口和互动 UI 测试。 [Demo](<../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Demo@JobsAsyncUIKit/>) · [资产盘点](../../项目相关报告.md/App骨架功能盘点.md#jobsasyncuikit-assets)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
