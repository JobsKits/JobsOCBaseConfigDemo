# `GKCustomNavigationBarExtra`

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
  - [5.2、公开 API](#jobs-toc-heading-8)
  - [5.3、源码入口](#jobs-toc-heading-9)
  - [5.4、默认安装边界](#jobs-toc-heading-10)
  - [5.5、系统框架](#jobs-toc-heading-11)
  - [5.6、Pod 依赖](#jobs-toc-heading-12)
- [六、引用方式](#jobs-toc-heading-13)
- [七、资源说明](#jobs-toc-heading-14)
- [八、验证方式](#jobs-toc-heading-15)
- [九、风险说明](#jobs-toc-heading-16)
- [十、明暗主题契约](#jobs-toc-heading-17)
- [十一、架构脉络与关键设计](#jobs-toc-heading-18)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-19)
  - [11.2、运行脉络](#jobs-toc-heading-20)
  - [11.3、关键设计与边界](#jobs-toc-heading-21)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-22)
- [十二、目录计数与安装边界](#jobs-toc-heading-23)
- [十三、本轮单元验证](#jobs-toc-heading-24)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：178（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**导航栏组合标题**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/GKCustomNavigationBarExtra/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

用视图模型把主标题和副标题装配到 GKNavigationBar 的标题区域。

**适用环境**　`GKCustomNavigationBarExtra 1.0.0` · `iOS 12.0 及以上`　[GKCustomNavigationBarExtra.podspec](./GKCustomNavigationBarExtra.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[GKNavigationBar](https://github.com/QuintGao/GKNavigationBar)、[MJExtension](https://github.com/CoderMJLee/MJExtension)、[MJRefresh](https://github.com/CoderMJLee/MJRefresh)、[MJRefreshExtra](../MJRefreshExtra@Pods/.官网/index.html)、[ReactiveObjC](https://github.com/ReactiveCocoa/ReactiveObjC)、[TABAnimated](https://github.com/tigerAndBull/TABAnimated)、[XZMRefresh](https://github.com/xiezhongmin/XZMRefresh)、[XYColorOC](https://github.com/RayJiang16/XYColor)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsDeviceInfo](../JobsDeviceInfo@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsOCRuntimeKits](../JobsOCRuntimeKits@Pods/.官网/index.html)、[JobsRichTextUtils](../JobsRichTextUtils@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'GKCustomNavigationBarExtra', :path => './JobsOCModules/GKCustomNavigationBarExtra@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:GKCustomNavigationBarExtra
```

**调用示例**　在已接入 GKNavigationBar 的控制器中使用。需要两行标题时再给模型设置 bySubTextModel。iPad 分屏时按当前窗口宽高判断布局方向，离窗后使用视图自身尺寸。

```objc
#import <GKCustomNavigationBarExtra/GKCustomNavigationBarExtra.h>

self.gk_navTitleViewBy(jobsMakeViewModel(^(__kindof UIViewModel *model) {
    model.byTextModel(jobsMakeTextModel(^(__kindof UITextModel *text) {
        text.byText(@"订单详情");
    }));
}));
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["GKCustomNavigationBarExtra"]
  P --> A["gk_navTitleViewBy"]
  A --> B["生成标题标签"]
  P -.-> D["Masonry · GKNavigationBar 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["标题文本"] --> B["gk_navTitleViewBy"] --> C["生成标题标签"] --> D["更新导航栏"]
```

**数据库与版本**　内部辅助分类可读取本地文件和清理 SDWebImage 缓存，界面状态仅在内存中维护，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | GKCustomNavigationBarExtra.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | GKCustomNavigationBarExtra.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/GKCustomNavigationBarExtra@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-31 · iPad Air 13 英寸（M4）模拟器 · iOS 27.3 · Xcode 27.3 · Debug。XCTest 通过 1 项，失败 0，跳过 0。验证空模型不会创建空白导航标题。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「生成标题标签 → 更新导航栏」。** |
<!-- /component-guide -->

> 这份自述用于记录 `GKCustomNavigationBarExtra` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `GKCustomNavigationBarExtra` |
| Pod 类型 | 本地扩展 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | 为 GKNavigationBar 补充标题按钮与主标题 / 副标题 titleView。 |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/GKCustomNavigationBarExtra@Pods/GKCustomNavigationBarExtra.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `GKNavigationBar` 已提供通用 `gk_navTitleView`，但没有主标题 / 副标题的语义化组件；本 Pod 在不修改第三方源码的前提下补齐该能力。
- 为导航标题按钮、图片标题和上下两层文字标题提供 Jobs DSL 入口。
- 当 `GKCustomNavigationBarExtra` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
GKCustomNavigationBarExtra@Pods/
├── GKCustomNavigationBarExtra.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── GKCustomNavigationBarExtra.h  # 根入口头文件
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，2 个文件
├── Support/  # 内部支援，68 个文件
└── LICENSE  # 许可证文件
```

- `GKCustomNavigationBarExtra.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 2 个文件，其中源码 / 头文件 2 个；按 Jobs 规范，它是 `GKCustomNavigationBarExtra` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 68 个文件，其中源码 / 头文件 66 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `GKCustomNavigationBarExtra.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、公开 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `gk_navTitleBtnBy(UIButtonModel *)`：创建并配置导航栏标题按钮。
- `gk_navTitleViewBy(UIViewModel *)`：以 `textModel` 作为主标题、`subTextModel` 作为副标题，创建上下结构的 `titleView` 并同步写入 `gk_navTitleView`。
- `gk_navMainTitleLab` / `gk_navSubTitleLab`：允许调用方继续调整两层标签；默认均为单行、居中、可缩放，并使用裁剪而非尾部省略号。
- `jobsConfigureGKScrollingTitleWithModel:configureLabel:` 用完整主标题建立单行标题区，并将标签交给调用方配置。Masonry Demo 传入 `JobsOCUILabelScrolling` 的连续模式，只有主标题超出宽度时才滚动。

```objc
self.gk_navTitleViewBy(jobsMakeViewModel(^(__kindof UIViewModel * _Nullable data) {
    data
        .byTextModel(jobsMakeTextModel(^(__kindof UITextModel * _Nullable textModel) {
            textModel
                .byText(@"JobsOCExcel")
                .byFont(UIFontWeightSemiboldSize(15));
        }))
        .bySubTextModel(jobsMakeTextModel(^(__kindof UITextModel * _Nullable textModel) {
            textModel
                .byText(@"任意冻结列与四种文字策略")
                .byFont(UIFontWeightRegularSize(11));
        }));
}));
```

`JobsByOCPods` 的统一页面跳转链路会测量来自 `UIViewModel.textModel` 的 Demo 标题：短标题保持 GK 单行标题；长标题优先按 `｜`、`：`、`@`、括号、有效空格等语义边界拆成上下两层，其次选择靠近中点的语言词边界，最后才按完整字符居中拆分。页面已经设置自定义 `titleView` 时不会覆盖。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `GKCustomNavigationBarExtra.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `AudioToolbox`
- `CoreText`
- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">5.6、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Masonry`
- `GKNavigationBar`
- `MJExtension`
- `MJRefresh`
- `MJRefreshExtra`
- `ReactiveObjC`
- `TABAnimated`
- `XZMRefresh`
- `XYColorOC`
- `JobsBaseUI`
- `JobsBlock`
- `JobsOCDSL`
- `JobsDeviceInfo`
- `JobsLanMgr`
- `JobsMakes`
- `JobsModelDSL`
- `JobsOCDefs`
- `JobsOCProtocols`
- `JobsOCRuntimeKits`
- `JobsRichTextUtils`
- `JobsStringUtils`

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<GKCustomNavigationBarExtra/GKCustomNavigationBarExtra.h>)
#import <GKCustomNavigationBarExtra/GKCustomNavigationBarExtra.h>
#else
#import "GKCustomNavigationBarExtra.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `GKCustomNavigationBarExtra.h` 不是最终公开入口，请先修正 `GKCustomNavigationBarExtra.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `GKCustomNavigationBarExtra` 后，优先按风险从低到高验证：

```shell
ruby -c GKCustomNavigationBarExtra.podspec
```

```shell
pod lib lint GKCustomNavigationBarExtra.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十、明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsSystemBackgroundColor` / `JobsSecondarySystemBackgroundColor`，正文、说明和占位文字使用 `JobsLabelColor` / `JobsSecondaryLabelColor` / `JobsPlaceholderTextColor`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer`、CoreText 或自绘上下文时，需要在主题通知或 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在 GKNavigationBar 的 titleView 接口之上组织 Jobs 标题按钮和主副标题组合。UIViewController 分类保存相关模型与视图，将 UIButtonModel 或 UIViewModel 翻译为导航栏标题区域。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供标题模型 → 创建/更新标题按钮或双 Label 视图 → 写入 gk_navTitleView → 由导航栏承载展示。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 主标题来自 textModel，副标题来自 subTextModel；不能把两者压成一个无法分别配置的字符串。
- 标题按钮的布局依赖实际承载关系，源码特别区分了父控件与 gk_navigationBar，修改时需要保留这层关系。
- 本库负责标题区域，不能把整个导航控制器、转场或业务路由职责并入。

### <span id="jobs-toc-heading-22" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从 gk_navTitleBtnBy、gk_navTitleViewBy 进入，再看关联视图和模型的 getter/setter；先重建模型到标题视图的映射，再处理布局。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [GKCustomNavigationBarExtra.h](<./GKCustomNavigationBarExtra.h>)
- [Core/UIViewController+GKCustomNavigationBar/UIViewController+GKCustomNavigationBar.h](<./Core/UIViewController+GKCustomNavigationBar/UIViewController+GKCustomNavigationBar.h>)

依赖与编译入口：[GKCustomNavigationBarExtra.podspec](<./GKCustomNavigationBarExtra.podspec>)。其中根级依赖声明包括 `Masonry`、`GKNavigationBar`、`MJExtension`、`MJRefresh`、`MJRefreshExtra`、`ReactiveObjC`、`TABAnimated`、`XZMRefresh`、`XYColorOC`、`JobsBaseUI`、`JobsBlock`、`JobsOCDSL`、`JobsDeviceInfo`、`JobsLanMgr`、`JobsMakes`、`JobsModelDSL`、`JobsOCDefs`、`JobsOCProtocols`、`JobsOCRuntimeKits`、`JobsRichTextUtils`、`JobsStringUtils`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 68 | 66 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod GKCustomNavigationBarExtra
```

`Stability` 测试入口为 `GKCustomNavigationBarExtra-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
