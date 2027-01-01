# `JobsModel`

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
- [三、目录结构](#jobs-toc-heading-4)
- [四、Core / Support 边界](#jobs-toc-heading-5)
- [五、公开能力与依赖](#jobs-toc-heading-6)
  - [5.1、公开头文件](#jobs-toc-heading-7)
  - [5.2、源码入口](#jobs-toc-heading-8)
  - [5.3、默认安装边界](#jobs-toc-heading-9)
  - [5.4、系统框架](#jobs-toc-heading-10)
  - [5.5、Pod 依赖](#jobs-toc-heading-11)
- [六、引用方式](#jobs-toc-heading-12)
- [七、资源说明](#jobs-toc-heading-13)
- [八、验证方式](#jobs-toc-heading-14)
- [九、风险说明](#jobs-toc-heading-15)
- [十、明暗主题契约](#jobs-toc-heading-16)
- [十一、架构脉络与关键设计](#jobs-toc-heading-17)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-18)
  - [11.2、运行脉络](#jobs-toc-heading-19)
  - [11.3、关键设计与边界](#jobs-toc-heading-20)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-21)
- [十二、时间戳公共入口与实现归属](#jobs-toc-heading-22)
- [十三、目录计数与安装边界](#jobs-toc-heading-23)
- [十四、本轮单元验证](#jobs-toc-heading-24)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：188（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**通用业务与界面模型**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsModel/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把文案、字体等展示参数集中保存在模型中，供不同视图复用。

**适用环境**　`JobsModel 1.0.0` · `iOS 12.0 及以上`　[JobsModel.podspec](./JobsModel.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[GTCaptcha4](https://github.com/tigerfintech/GTCaptcha4)、[HXPhotoPickerObjC](https://github.com/SilenceLove/HXPhotoPickerObjC)、[Masonry](https://github.com/SnapKit/Masonry)、[MJExtension](https://github.com/CoderMJLee/MJExtension)、[XYColorOC](https://github.com/RayJiang16/XYColor)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)、[SPAlertController](https://github.com/SPStore/SPAlertController)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsClass](../JobsClass@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)、[JobsLoadingImage](../JobsLoadingImage@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsModel', :path => './JobsOCModules/JobsModel@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsModel
```

**调用示例**　label 是页面中的 UILabel。模型保存显示数据，宿主在主线程把数据应用到视图。

```objc
#import <JobsModel/JobsModel.h>

UITextModel *title = [UITextModel new];
title.text = @"我的订单";
title.font = [UIFont boldSystemFontOfSize:18];
label.text = title.text;
label.font = title.font;
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsModel"]
  P --> A["UITextModel"]
  A --> B["保存字体与文字"]
  P -.-> D["GTCaptcha4 · HXPhotoPickerObjC 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["业务文案"] --> B["UITextModel"] --> C["保存字体与文字"] --> D["绑定标签"]
```

**数据库与版本**　模型本体由内存持有，用户信息辅助分类可将归档数据写入 NSUserDefaults，宿主负责清理，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsModel.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsModel.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsModel@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsModel` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：JobsModel is a local Objective-C model aggregation library that provides DAO models, JSON models, UIKit view models, rich text models, third-party config models and other business models used across Jobs projects.

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsModel` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Shared model aggregation library for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsModel@Pods/JobsModel.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsModel` 相关能力。
- 当 `JobsModel` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsModel@Pods/
├── JobsModel.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── JobsModel.h  # 根入口头文件
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，111 个文件
├── Support/  # 内部支援，34 个文件
├── LICENSE  # 许可证文件
├── Resource/  # 非代码资源，1 个文件
└── Tests/  # 独立回归，3 个文件
```

- `JobsModel.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 是 `JobsModel` 对外公开 API 和核心实现的边界，只保留 Model 本体、协议、DAO、JSON、UIKit 数据束和必要的内部实现。
- `UIViewModel.backBtnTitleModel` 默认使用 `@"返回".tr` 与 `JobsLabelColor`，使返回按钮同时跟随 App 语言和系统明暗主题。
- `JobsAppDoorInputViewBaseStyleModel.placeholdAnimationable` 默认开启，以兼容历史输入框；认证页面需要静态占位符时应显式关闭。
- Model 链式 DSL 已从 `JobsModel` 拆出到独立 Pod `JobsModelDSL`，不再在 `JobsModel` 内保留 `JobsModel+DSL` 历史目录，避免重复 Category 定义和反向依赖。
- 需要 `UIViewModel`、`UITextModel`、`UIButtonModel`、`MasonryModel` 等链式能力时，调用方应显式引用 `JobsModelDSL`，不要从 `JobsModel` 聚合头绕回旧 DSL。
- `Support` 当前包含 34 个文件，其中源码 / 头文件 34 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsModel.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsModel.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIKit`
- `Foundation`
- `AVFoundation`
- `CoreLocation`
- `UserNotifications`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `GTCaptcha4`
- `HXPhotoPickerObjC`
- `Masonry`
- `MJExtension`
- `XYColorOC`
- `ReactiveObjC`
- `SDWebImage`
- `SPAlertController`
- `JobsMakes`
- `JobsClass`
- `JobsBlock`
- `JobsOCDefs`
- `JobsOCProtocols`
- `JobsStringUtils`
- `JobsLoadingImage`
- `JobsLanMgr`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsModel/JobsModel.h>)
#import <JobsModel/JobsModel.h>
#else
#import "JobsModel.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `JobsModel.h` 不是最终公开入口，请先修正 `JobsModel.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 1 个，`Resource` 目录文件 1 个。
- podspec 资源声明如下：

- 资源通过当前 podspec 的 `resources` / `resource_bundles` 映射；物理文件计数与运行时复制范围分别核对。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsModel` 后，优先按风险从低到高验证：

```shell
ruby -c JobsModel.podspec
```

```shell
pod lib lint JobsModel.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 派生尺寸、标题与富文本 getter 的功能 Block 在弱引用提升并判空后，通过 `self->_xxx` 访问缓存，保留直接成员访问与原有懒加载语义。

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

集中定义 UI、业务、网络及第三方适配模型。BaseModel 和协议提供基础表达，具体模型承载字段、默认值或数组元素映射；视图与请求层消费这些模型，链式配置由 JobsModelDSL 提供。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

原始数据或配置意图 → 构造具体模型 → 应用默认值/字段映射 → 交给视图、请求或业务层消费。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 第三方适配模型与第三方源码要区分，保留实际来源和维护范围。
- 嵌套数组元素类型、字段别名和 getter 默认值影响数据解析，不能只抄属性名称。
- 模型不应在重建时顺带承担页面展示和网络调度。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先确定消费方使用哪一个模型，再读字段、默认 getter 和映射方法，最后补对应 DSL。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsModel.h](<./JobsModel.h>)
- [Core/3rd/BRStringPickerViewModel/BRStringPickerViewModel.h](<./Core/3rd/BRStringPickerViewModel/BRStringPickerViewModel.h>)
- [Core/3rd/GTCaptcha4Model/GTCaptcha4Model.h](<./Core/3rd/GTCaptcha4Model/GTCaptcha4Model.h>)
- [Core/3rd/GTCaptcha4ResultModel/GTCaptcha4ResultModel.h](<./Core/3rd/GTCaptcha4ResultModel/GTCaptcha4ResultModel.h>)
- [Core/3rd/HXPhotoPickerModel/HXPhotoPickerModel.h](<./Core/3rd/HXPhotoPickerModel/HXPhotoPickerModel.h>)

依赖与编译入口：[JobsModel.podspec](<./JobsModel.podspec>)。其中根级依赖声明包括 `GTCaptcha4`、`HXPhotoPickerObjC`、`Masonry`、`MJExtension`、`XYColorOC`、`ReactiveObjC`、`SDWebImage`、`SPAlertController`、`JobsMakes`、`JobsClass`、`JobsBlock`、`JobsOCDefs`、`JobsOCProtocols`、`JobsStringUtils`、`JobsLoadingImage`、`JobsLanMgr`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、时间戳公共入口与实现归属 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`chinaTime` 与 `timeStampByTimeFormatter:timeZoneType:intervalStyle:` 的唯一实现位于 [Core/Foundation/NSString+JobsModelTime](<./Core/Foundation/NSString+JobsModelTime/NSString+JobsModelTime.h>)，由 `JobsModel.h` 导出。Model 内部 Support 的旧 NSString 头只转发本 Pod 的 Core 入口；不导出 `JobsTimeUtils`，保持 `JobsTimeUtils → JobsModel` 单向依赖。

共享解析器 `JobsModelParseTimestamp(value, milliseconds, &seconds)` 完整校验 UTF-8 字节：只接受非负、有限的数字时间戳，拒绝空值、非数字尾部、指数表达、NaN/Infinity 和嵌入 NUL；失败返回 NO，保留 seconds 原值。毫秒明确除以 1000，不从字符串长度推断调用方指定的单位。

该底层原语只用 Foundation 创建和配置 NSDateFormatter，显式设置 locale、calendar、timeZone、dateFormat；公开签名复用 JobsBlock 与已有时间枚举。`ruby Tests/run_regression.rb` 在临时目录编译原始 `.m`，仅提取真实 JobsBlock typedef 和时间枚举隔离 UIKit 头，验证单位、默认格式、NUL/失败输出保护和失效 weak Block；完整 iOS 链接仍由 Stability XCTest 验证。它不调用 JobsMakes / JobsOCDSL 的 formatter DSL，不依赖上层字符串判空工具，避免 Model 为格式化引入反向依赖或让导入范围决定编译结果。

`chinaTime` 使用毫秒与中国时区；显式转换仅接受 `intervalBySec` / `intervalByMilliSec`，非法输入或单位返回 nil。格式化固定 `en_US_POSIX` locale 与 Gregorian calendar；nil / 空格式回退为 `yyyy-MM-dd HH:mm:ss`。

```objc
#import <JobsModel/JobsModel.h>

NSString *epochInChina = @"0".chinaTime(@"yyyy-MM-dd HH:mm:ss");
NSString *oneSecond = [@"1" timeStampByTimeFormatter:@"yyyy-MM-dd HH:mm:ss"
                                     timeZoneType:TimeZoneTypeCSTChina
                                    intervalStyle:intervalBySec];
NSTimeInterval seconds = 0;
BOOL parsed = JobsModelParseTimestamp(@"1500", YES, &seconds);
// epochInChina = 1970-01-01 08:00:00；oneSecond = 1970-01-01 08:00:01。
// parsed = YES，seconds = 1.5。
```

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 111 | 111 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 34 | 34 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 1 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 3 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级命名资源 bundle：`JobsModelPrivacy.bundle`；已有运行资源保持各自 bundle 查找合同。

隐私声明入口：[Resource/PrivacyInfo.xcprivacy](<./Resource/PrivacyInfo.xcprivacy>)，通过 `JobsModelPrivacy.bundle` 安装。声明类别与理由按该文件记录：

| API 类别 | 理由标识 | 当前代码用途 |
| --- | --- | --- | --- |
| `NSPrivacyAccessedAPICategoryUserDefaults` | `CA92.1` | 本应用本地偏好或状态的读取与保存 |

理由使用合同：`CA92.1`：仅供本 App 访问自身偏好。范围依据 [Apple 理由定义](https://developer.apple.com/documentation/bundleresources/app-privacy-configuration/nsprivacyaccessedapitypes/nsprivacyaccessedapitypereasons)。

该文件记录当前 Pod 使用的 API 类别；宿主仍需按自身实际调用和数据行为维护自己的声明。最终产物是否包含该命名 bundle，随独立 Pod 与主工程资源验收一起核对。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十四、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归、macOS 生产实现回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsModel
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsModel --simulator '<UDID>'
```

本地生产实现回归 harness：

```shell
ruby JobsOCModules/JobsModel@Pods/Tests/run_regression.rb
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
