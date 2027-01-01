# `UIBaseTextFieldDSL`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、适用场景](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、公开能力](#jobs-toc-heading-4)
- [四、依赖关系](#jobs-toc-heading-5)
- [五、引用方式](#jobs-toc-heading-6)
- [六、验证方式](#jobs-toc-heading-7)
- [七、风险说明](#jobs-toc-heading-8)
- [八、架构脉络与关键设计](#jobs-toc-heading-9)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [8.2、运行脉络](#jobs-toc-heading-11)
  - [8.3、关键设计与边界](#jobs-toc-heading-12)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-13)
- [九、逃逸 Block 的生命周期](#jobs-toc-heading-14)
- [十、目录计数与安装边界](#jobs-toc-heading-15)
- [十一、本轮单元验证](#jobs-toc-heading-16)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：95（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**自定义输入框链式样式**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/UIBaseTextFieldDSL/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

给 JobsBaseUI 的多种输入框补充配置方法，集中处理边框、占位文字与清除按钮。

**适用环境**　`UIBaseTextFieldDSL 1.0.0` · `iOS 12.0 及以上`　[UIBaseTextFieldDSL.podspec](./UIBaseTextFieldDSL.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'UIBaseTextFieldDSL', :path => './JobsOCModules/UIBaseTextFieldDSL@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:UIBaseTextFieldDSL
```

**调用示例**　示例的三个方法属于 ZYTextField 分类，其他输入框使用各自对应的扩展。

```objc
#import <UIBaseTextFieldDSL/UIBaseTextFieldDSL.h>

ZYTextField *field = [ZYTextField new];
field.byZYTextFieldCornerRadius(8)
     .byZYTextFieldBorderWidth(1)
     .byZYTextFieldBorderColor(UIColor.grayColor);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["UIBaseTextFieldDSL"]
  P --> A["UIBaseTextFieldDSL"]
  A --> B["设置圆角与描边"]
  P -.-> D["JobsBaseUI · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["ZYTextField 实例"] --> B["UIBaseTextFieldDSL"] --> C["设置圆角与描边"] --> D["返回已配置输入框"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | UIBaseTextFieldDSL.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | UIBaseTextFieldDSL.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/UIBaseTextFieldDSL@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `UIBaseTextFieldDSL` 是从 `JobsOCDSL/Core/ThirdParty/UIBaseTextField+DSL` 独立出来的本地 Pod，专门承接 `JobsBaseUI` 文本框族的链式 DSL。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 为 `CJTextField`、`HQTextField`、`ZYTextField`、`JobsMagicTextField`、`JobsTextField` 提供 Jobs 风格链式调用入口。
- 依赖 `JobsBaseUI`，不再把 `JobsBaseUI` 特有文本框 DSL 混在 `JobsOCDSL` 里。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
UIBaseTextFieldDSL@Pods/
├── Core/  # 公开入口与核心实现，2 个文件
│   ├── UIBaseTextField+DSL.h
│   └── UIBaseTextField+DSL.m
├── LICENSE
├── README.md
├── UIBaseTextFieldDSL.h
├── UIBaseTextFieldDSL.podspec
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIBaseTextFieldDSL.h` 是根入口头文件。
- `Core/UIBaseTextField+DSL.h` 暴露文本框族分类方法。
- `Core/UIBaseTextField+DSL.m` 承接分类实现。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、依赖关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBaseUI`：提供文本框族主类。
- `JobsBlock`：提供 DSL Block typedef。
- `JobsOCDefs`：提供 Jobs 宏和基础定义。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<UIBaseTextFieldDSL/UIBaseTextFieldDSL.h>)
#import <UIBaseTextFieldDSL/UIBaseTextFieldDSL.h>
#else
#import "UIBaseTextFieldDSL.h"
#endif
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c UIBaseTextFieldDSL.podspec
```

```shell
pod lib lint UIBaseTextFieldDSL.podspec --allow-warnings --verbose
```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本 Pod 依赖 `JobsBaseUI`，不要让 `JobsBaseUI` 反向依赖本 Pod。
- `JobsOCDSL` 不再直接包含这组源码，使用方如需文本框族 DSL，应通过 Pod 依赖加载本 Pod。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将 JobsBaseUI 的具体输入框 DSL 从通用 JobsOCDSL 中分离。CJTextField、HQTextField、ZYTextField、JobsMagicTextField 各有专属配置，分类把这些配置接回对应输入框类型。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

创建具体输入框 → 配置该类型的专属能力 → 接续通用视图配置 → 挂载与接收输入。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 独立 Pod 是为了隔离对 JobsBaseUI 的依赖，不应为了复用而反向把具体输入框类型拉回通用 DSL。
- 删除代理、警告显示、清除按钮、文字/占位区域和占位动画是不同输入框的能力，不能假设每个子类都支持全部入口。
- 返回类型应保留具体输入框，避免链式调用中途失去子类能力。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先按分类所属类型阅读，再核对对应 JobsBaseUI 实现；重建时先有具体输入框，再添加 DSL 门面。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [UIBaseTextFieldDSL.h](<./UIBaseTextFieldDSL.h>)
- [Core/UIBaseTextField+DSL/UIBaseTextField+DSL.h](<./Core/UIBaseTextField+DSL/UIBaseTextField+DSL.h>)

依赖与编译入口：[UIBaseTextFieldDSL.podspec](<./UIBaseTextFieldDSL.podspec>)。其中根级依赖声明包括 `JobsBaseUI`、`JobsBlock`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、逃逸 Block 的生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

公开链式动作在宿主释放后返回 nil，再保留和执行已取出的 Block 不会调用 nil receiver 返回的二级 Block。

回归源码：`Tests/UIBaseTextFieldDSLStabilityTests/`；包含宿主释放后执行保留动作的 XCTest 断言。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十一、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod UIBaseTextFieldDSL
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod UIBaseTextFieldDSL --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
