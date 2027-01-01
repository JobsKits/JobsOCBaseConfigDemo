# `JobsMakes`

<iframe
  src="https://dragonir.github.io/3d/#/earth"
  title="Jobs出品，必属精品"
  width="100%"
  height="400"
  style="border:0; display:block;"
  allowfullscreen>
</iframe>

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、UI 创建公约](#jobs-toc-heading-4)
- [四、目录结构](#jobs-toc-heading-5)
- [五、Core / Support 边界](#jobs-toc-heading-6)
- [六、公开能力与依赖](#jobs-toc-heading-7)
  - [6.1、公开头文件](#jobs-toc-heading-8)
  - [6.2、源码入口](#jobs-toc-heading-9)
  - [6.3、默认安装边界](#jobs-toc-heading-10)
  - [6.4、系统框架](#jobs-toc-heading-11)
  - [6.5、Pod 依赖](#jobs-toc-heading-12)
- [七、引用方式](#jobs-toc-heading-13)
- [八、资源说明](#jobs-toc-heading-14)
- [九、验证方式](#jobs-toc-heading-15)
- [十、风险说明](#jobs-toc-heading-16)
- [十一、架构脉络与关键设计](#jobs-toc-heading-17)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-18)
  - [11.2、运行脉络](#jobs-toc-heading-19)
  - [11.3、关键设计与边界](#jobs-toc-heading-20)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-21)
- [十二、目录计数与安装边界](#jobs-toc-heading-22)
- [十三、本轮单元验证](#jobs-toc-heading-23)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：177（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**系统对象配置工厂**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsMakes/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

通过类型明确的配置块初始化日期格式器、标签等对象，把创建和配置写在一起。

**适用环境**　`JobsMakes 1.0.0` · `iOS 12.0 及以上`　[JobsMakes.podspec](./JobsMakes.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMakes', :path => './JobsOCModules/JobsMakes@Pods', :modular_headers => true
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsMakes
```

**调用示例**　示例使用当前时区和固定格式。同一格式在列表中频繁调用时宜复用已配置的格式器。

```objc
#import <JobsMakes/JobsMakes.h>

NSDateFormatter *formatter = jobsMakeDateFormatter(^(NSDateFormatter *value) {
    value.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
    value.dateFormat = @"HH:mm:ss";
});
NSString *time = [formatter stringFromDate:NSDate.date];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMakes"]
  P --> A["jobsMakeDateFormatter"]
  A --> B["创建并配置格式器"]
  P -.-> D["JobsBlock · JobsOCDefs"]
```

**关键流程图**

```mermaid
flowchart LR
  A["格式需求"] --> B["jobsMakeDateFormatter"] --> C["创建并配置格式器"] --> D["时间字符串"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMakes.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMakes.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsMakes@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsMakes` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：JobsMakes is a local Objective-C library providing make-style helpers, UIKit/Foundation categories, and common model base classes for Jobs projects.

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsMakes` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Utility makers, categories and model helpers for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsMakes@Pods/JobsMakes.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsMakes` 相关能力。
- 承担 `jobsMakeXXX` 这一层“创建对象 + 提供 Block 入口”的职责，不在 `JobsMake` 本身堆业务配置。
- 对齐 Swift 侧 UI 创建模型：`JobsMake` 负责创建，`JobsOCDSL` / `JobsModelDSL` 负责链式赋值，`byAddTo` 负责进父视图并收口 [**Masonry**](https://github.com/SnapKit/Masonry) 约束。
- 当 `JobsMakes` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、UI 创建公约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 常用 UI 创建统一优先走本 Pod 当前真实导出的 `jobsMakeView`、`jobsMakeLabel`、`jobsMakeImageView`、`jobsMakeTextView`、`jobsMakeTextField`、`jobsMakeCollectionView`、`jobsMakeScrollView`、`jobsMakeSlider`、`jobsMakeSwitch`、`jobsMakeStackView`、`jobsMakeProgressView`、`jobsMakeSegmentedControl`、`jobsMakeContextualAction`、`jobsMakeSwipeActionsConfiguration`、`jobsMakeNavigationBarAppearance`、`jobsMakeTabBarAppearance` 等工厂。
- 菜单与系统条目创建分别使用 `jobsMakeAction`、`jobsMakeMenu` / `jobsMakeMenuByConfiguration`、`jobsMakeContextMenuConfiguration`、`jobsMakeNib`、`jobsMakeBarButtonItemByTitle`、`jobsMakeBarButtonItemByImage`、`jobsMakeBarButtonItemBySystemItem`；空图片走 `jobsMakeImage(config Block)`。
- `JobsMakes.h` 的 `jobsMakeVolumeView(jobsByViewBlock _Nullable block)` 返回 `__kindof MPVolumeView *`，复用 UIView 配置 Block，默认隐藏音频路由按钮；调用方可继续使用 UIView DSL 装配，系统音量由 [**MPVolumeView**](https://developer.apple.com/documentation/mediaplayer/mpvolumeview) 自身处理，不查询或改写其私有滑条。该系统控件不能在模拟器调整系统音量。
- 空贝塞尔路径统一使用 `jobsMakeBezierPath(nil)`；该工厂的配置 Block 允许为空，不再另增与它同义的空路径入口。
- `UIBarButtonItem.initBy(view)` 已承接 customView 创建，`UINavigationController.initBy(viewController)` 已承接 root controller 创建，本 Pod 不重复铺设同义工厂。
- `jobsMakeButton` 与 `jobsMakeTableViewByPlain/Grouped/InsetGrouped` 当前归属 `JobsByOCPods`，不属于 `JobsMakes`；调用方应按真实聚合头和 Pod 依赖使用，不能只因同为 `jobsMake` 命名就误判归属。
- `jobsMakeOCKeyboardConfig` 归属 `JobsOCKeyboardMgr/Core/JobsOCKeyboardConfig`；`JobsMakes` 不反向依赖键盘业务 Pod，避免与 `JobsOCDSL` 形成循环。
- Block 内部先写当前类 DSL，再写父类 DSL；`byAddTo` 放在靠后位置，保证“先加父视图，再布约束”。
- 如果样式依赖真实 `frame`，例如圆角路径、渐变层、阴影路径、动画起点，放到 `byAddTo + layoutIfNeeded` 之后执行。

- Foundation 无参对象同样使用创建 Block，例如：

  ```objc
  NSDateFormatter *formatter = jobsMakeDateFormatter(^(NSDateFormatter *dateFormatter) {
      dateFormatter
          .byLocale([NSLocale localeWithLocaleIdentifier:@"zh_Hans_CN"])
          .byDateFormat(@"HH:mm:ss.SSS");
  });
  ```

  带参初始化不塞进通用工厂，而是由真实系统类型提供 `initByXxx(arguments)` 类级 Block DSL。

  ```objc
  _titleLab = jobsMakeLabel(^(__kindof UILabel * _Nullable label) {
      label
          .byText(@"标题")
          .byFont(UIFontWeightBoldSize(16))
          .byTextAlignment(NSTextAlignmentCenter)
          .byNumberOfLines(1)
          .byBgColor(UIColor.clearColor)
          .addOn(self.contentView)
          .byAdd(^(MASConstraintMaker *make) {
              make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(8, 12, 8, 12));
          });
  });
  ```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Support/UIKit/UIColor/UIColor+Extra` 中的头文件与实现以完整基名目录成对管理；公开头文件名不变，`Tests` / `Example` 继续沿用原有编译与排除边界。

```text
JobsMakes@Pods/
├── JobsMakes.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，2 个文件
├── Support/  # 内部支援，4 个文件
└── LICENSE  # 许可证文件
```

- `JobsMakes.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 2 个文件，其中源码 / 头文件 2 个；按 Jobs 规范，它是 `JobsMakes` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 4 个文件，其中源码 / 头文件 4 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Support/UIKit/NSString/NSString+Sys` 提供当前 Pod 内部使用的 `byTrimmingCharactersInSet` 字符串裁剪 DSL，不回引 `JobsByOCPods`。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。
- `JobsMakes.h` 提供 `jobsMakeMutData`、`jobsMakeMutSet`、`jobsMakeMutIndexSet`、`jobsMakeMutArr`、`jobsMakeMutDic`、`jobsMakeMutString` 等常用可变容器创建入口。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">6.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsMakes.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">6.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsMakes.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">6.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">6.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`
- `QuartzCore`
- `CoreGraphics`
- `JavaScriptCore`
- `MessageUI`
- `AVFoundation`
- `UserNotifications`
- `MapKit`
- `WebKit`
- `Photos`
- `NetworkExtension`

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">6.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock`
- `JobsOCDefs`

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsMakes/JobsMakes.h>)
#import <JobsMakes/JobsMakes.h>
#else
#import "JobsMakes.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `JobsMakes.h` 不是最终公开入口，请先修正 `JobsMakes.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsMakes` 后，优先按风险从低到高验证：

```shell
ruby -c JobsMakes.podspec
```

```shell
pod lib lint JobsMakes.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供系统对象的创建工厂，把分配/初始化与一次配置 Block 收在同一入口。JobsMakes.h 承载大量内联创建方法，NSString 分类补充颜色转换；实例功能和后续链式设置应留在对应类型封装中。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择与系统类型匹配的工厂 → 创建对象 → 执行配置 Block → 返回对象供后续装配。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 创建对象与调用已有对象的方法是两层能力，工厂不应变成全局业务管理器。
- 工厂需要保留实际对象类型以及带参数初始化语义，不能全部退化为 NSObject。
- 字符串取色是附属适配，不代表任意字符串都有有效颜色。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先按实际类型查看内联工厂，再看配置 Block 和返回值；重建时从需要的类型开始，保持工厂与实例 DSL 分工。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsMakes.h](<./JobsMakes.h>)
- [Core/NSString/NSString+Extra/NSString+Extra.h](<./Core/NSString/NSString+Extra/NSString+Extra.h>)

依赖与编译入口：[JobsMakes.podspec](<./JobsMakes.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 4 | 4 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsMakes
```

`Stability` 测试入口为 `JobsMakes-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
