# JobsAsyncUIKit · Objective-C

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

JobsAsyncUIKit 为 [**UIKit**](https://developer.apple.com/documentation/uikit) 提供异步文本、图片和图形宿主。本工程直接将 `Core` 与 `Support` 编入主 App Target。 宿主是普通 `UIView`，现有 [**Masonry**](https://github.com/SnapKit/Masonry) 约束继续适用。

## 一、<span id="host">宿主视图与控件配置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```objective-c
#import "JobsAsyncUIKit.h"

JobsAsyncUIKitLabel *label = [[JobsAsyncUIKitLabel alloc] initWithFrame:CGRectZero];
label.text = @"文字和 👩🏽‍💻";
label.numberOfLines = 2;
[container addSubview:label];
```

开启动态字体时传入基准字号的字体。使用调用方已经按目标字号配置的字体时，关闭宿主的自动字号调整。

在主线程配置和约束控件。用 `measureForWidth:completion:` 异步测量文本，支持组合字符、字级、段落方向和链接命中。图片支持 `NSData`、文件 URL 和 HTTP(S) URL。ImageIO 以目标尺寸缩图，远程结果以独立标识确认，渲染按代次验证。自定义图形支持路径、渐变和描边。OC 渲染器合并同键作业，调用方可以独立取消订阅。

从「功能实验室」打开「控件全配置」，按类型查看 UIKit 组件的独立示例。目录同时保留「异步绘制诊断」，集中演示定位、颜色、异步任务状态与取消。根目录的 `JobsAsyncUIKitDemoVC` 管理两个入口，控件和朋友圈各自收纳页面、辅助类和用到的资源。App Scheme 中的 `JobsAsyncUIKitTests` 验证异步绘制，`JobsOCBaseConfigDemoUITests` 验证目录和朋友圈交互。 [控件全配置](<../../../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsAsyncUIKit/控件全配置/>) · [朋友圈](<../../../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@业务模块与页面/Demo@JobsAsyncUIKit/朋友圈/>) · [资产盘点](../../../../.项目相关报告/App骨架功能盘点.md#jobsasyncuikit-assets)

`JobsAsyncUIKitControls` 提供 UIKit 宿主控件的统一创建入口，主线程创建后可以正常设置属性、代理和约束。列表可使用 `tableViewWithStyle:` 指定样式，导航通过 `navigationControllerWithRoot:` 接收根控制器。

## 二、<span id="demos">示例与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

应用示例在 `Demo@JobsAsyncUIKit` 分为「控件全配置」和「朋友圈」。最小控件示例以对应 UIKit 类型命名。公开的 `JobsAsyncUIKitControls` 构造常用控件、容器和系统面板；异步绘制用 `JobsAsyncUIKitLabel`、`JobsAsyncUIKitImageView` 和 `JobsAsyncUIKitShapeView`。

列表配置可在同一条 DSL 链中调用 `byRegisterCellOnID`、`byRegisterHeaderFooterOnID` 和 `byRegisterSupplementaryView`，再用 `byAccessibilityIdentifier` 设置固定无障碍标识。使用自定义复用 ID 时，数据源沿用注册时传入的字符串。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
