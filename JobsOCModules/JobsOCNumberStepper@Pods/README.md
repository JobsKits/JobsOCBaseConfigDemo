# <span id="前言">JobsOCNumberStepper</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、能力](#jobs-toc-heading-2)
- [二、使用](#jobs-toc-heading-3)
- [三、架构脉络与关键设计](#jobs-toc-heading-4)
  - [3.1、设计目的与职责划分](#jobs-toc-heading-5)
  - [3.2、运行脉络](#jobs-toc-heading-6)
  - [3.3、关键设计与边界](#jobs-toc-heading-7)
  - [3.4、阅读与重建顺序](#jobs-toc-heading-8)
- [四、链式配置与整数边界](#jobs-toc-heading-9)
- [五、目录计数与安装边界](#jobs-toc-heading-10)
- [六、本轮单元验证](#jobs-toc-heading-11)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：91（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**有界整数步进器**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCNumberStepper/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在购物车或设置表单中按固定步长增减数量，并限制可选范围。

**适用环境**　`JobsOCNumberStepper 1.0.0` · `iOS 12.0 及以上`　[JobsOCNumberStepper.podspec](./JobsOCNumberStepper.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[Masonry](https://github.com/SnapKit/Masonry)、[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCNumberStepper', :path => './JobsOCModules/JobsOCNumberStepper@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCNumberStepper
```

**调用示例**　示例允许 1 到 8 之间的整数。程序主动改值时用 setValue:sendActions: 选择是否通知监听者。

```objc
#import <JobsOCNumberStepper/JobsOCNumberStepperHeader.h>

JobsOCNumberStepper *stepper = [JobsOCNumberStepper new];
[stepper configureWithValue:4
                minimumValue:@1
                maximumValue:@8
                   stepValue:1];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCNumberStepper"]
  P --> A["JobsOCNumberStepper"]
  A --> B["按步长增减并限制范围"]
  P -.-> D["Masonry · JobsBaseUI 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["初始值与上下界"] --> B["JobsOCNumberStepper"] --> C["按步长增减并限制范围"] --> D["更新数量"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCNumberStepper.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCNumberStepper.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCNumberStepper@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

`JobsOCNumberStepper` 是 Jobs Objective-C 工程使用的整数步进输入控件，统一封装“减号按钮 + 数字输入框 + 加号按钮”。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 输入框只接受合法整数。
- 下限与上限均可独立省略。
- 到达下限时减号按钮自动禁用并置灰；到达上限时加号按钮自动禁用并置灰。
- 点击按钮或输入有效值后，通过 `UIControlEventValueChanged` 对外通知。
- 设置值与修改边界时会自动收敛到当前有效区间。
- 减号、输入框、加号采用无间隙连体布局；输入框保留完整描边，仅减号左侧与加号右侧保留外圆角。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsOCNumberStepper *stepper = JobsOCNumberStepper.new;
[stepper configureWithValue:4
               minimumValue:@4
               maximumValue:@8
                   stepValue:1];
stepper.onJobsChange(^(__kindof UIControl * _Nullable control) {
    JobsOCNumberStepper *stepper = (JobsOCNumberStepper *)control;
    JobsLog(@"当前值：%ld",(long)stepper.value);
});
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将减号、整数输入框和加号封装为一个 UIControl，统一管理当前值、可选上下界和步长。按钮点击与文本输入最终进入同一数值收敛和界面更新流程。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

点击加减或输入整数 → 校验并收敛到有效区间 → 更新文字与按钮禁用态 → 按要求发送 ValueChanged。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">3.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 上下界均可独立省略，不能把 nil 当成零。
- 程序设置值可以选择是否发送事件，避免业务回写造成循环通知。
- 达到边界后按钮禁用状态必须与当前值同步。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">3.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 value/边界/步长，再看输入解析与 setValue:sendActions:；重建时先统一状态更新，再做连体外观。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsOCNumberStepper/JobsOCNumberStepper.h](<./Core/JobsOCNumberStepper/JobsOCNumberStepper.h>)
- [JobsOCNumberStepperHeader.h](<./JobsOCNumberStepperHeader.h>)

依赖与编译入口：[JobsOCNumberStepper.podspec](<./JobsOCNumberStepper.podspec>)。其中根级依赖声明包括 `Masonry`、`JobsBaseUI`、`JobsMakes`、`JobsOCDSL`、`JobsOCDefs`、`JobsBlock`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">四、链式配置与整数边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`byValue`、`byMinimumValue`、`byMaximumValue`、`byStepValue` 与配置方法共用校验入口。设置数值同步文本与按钮可用状态，越界值夹紧；上下限颠倒时归一化为从小到大。非有限 NSNumber 边界视为未设置，步长小于等于 0 使用 1。

程序配置默认不发送 valueChanged；用户增减和编辑仅在实际值变化时发送。整数端点的加减先检查溢出。保留按钮或文本事件回调时，控件已经释放则直接结束。

回归测试位于 `Tests/JobsOCNumberStepperStabilityTests/`。在包含该 Pod 的 XCTest 宿主中运行，覆盖以上生命周期和边界合同；源码编译通过不能替代这些行为断言。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCNumberStepper
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCNumberStepper --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
