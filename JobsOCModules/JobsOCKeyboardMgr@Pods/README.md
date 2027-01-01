# JobsOCKeyboardMgr

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、职责边界](#jobs-toc-heading-2)
  - [1.1、核心对象](#jobs-toc-heading-3)
  - [1.2、目录结构](#jobs-toc-heading-4)
- [二、推荐写法](#jobs-toc-heading-5)
  - [2.1、页面配置](#jobs-toc-heading-6)
  - [2.2、页面清理](#jobs-toc-heading-7)
- [三、配置说明](#jobs-toc-heading-8)
  - [3.1、视图与生命周期](#jobs-toc-heading-9)
  - [3.2、输入流与附属视图](#jobs-toc-heading-10)
- [四、设计边界](#jobs-toc-heading-11)
  - [4.1、当前默认策略](#jobs-toc-heading-12)
  - [4.2、后续扩展方向](#jobs-toc-heading-13)
- [五、验证方式](#jobs-toc-heading-14)
  - [5.1、轻量验证](#jobs-toc-heading-15)
  - [5.2、工程验证](#jobs-toc-heading-16)
- [六、架构脉络与关键设计](#jobs-toc-heading-17)
  - [6.1、设计目的与职责划分](#jobs-toc-heading-18)
  - [6.2、运行脉络](#jobs-toc-heading-19)
  - [6.3、关键设计与边界](#jobs-toc-heading-20)
  - [6.4、阅读与重建顺序](#jobs-toc-heading-21)
- [七、逃逸 Block 的生命周期](#jobs-toc-heading-22)
- [八、目录计数与安装边界](#jobs-toc-heading-23)
- [九、本轮单元验证](#jobs-toc-heading-24)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：133（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**键盘避让**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCKeyboardMgr/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

根据键盘和当前输入框的重叠区域调整表单位置，保留输入框下方的可见间距。

**适用环境**　`JobsOCKeyboardMgr 1.0.0` · `iOS 12.0 及以上`　[JobsOCKeyboardMgr.podspec](./JobsOCKeyboardMgr.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCKeyboardMgr', :path => './JobsOCModules/JobsOCKeyboardMgr@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCKeyboardMgr
```

**调用示例**　contentView 是控制器中需要随键盘移动的内容区域。页面退出时调用 JobsOCKeyboardMgr.sharedManager.clearConfigByOwner(self)。

```objc
#import <JobsOCKeyboardMgr/JobsOCKeyboardMgr.h>

JobsOCKeyboardConfig *config = [JobsOCKeyboardConfig new];
config.byOwner(self)
      .byTargetView(self.contentView)
      .byTriggerScopeView(self.view)
      .byContainerView(self.view)
      .byExtraSpacing(12);
JobsOCKeyboardMgr.sharedManager.byConfig(config).start();
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCKeyboardMgr"]
  P --> A["JobsOCKeyboardMgr"]
  A --> B["计算键盘遮挡区域"]
  P -.-> D["JobsBlock · JobsOCDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["输入框获得焦点"] --> B["JobsOCKeyboardMgr"] --> C["计算键盘遮挡区域"] --> D["移动表单视图"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCKeyboardMgr.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCKeyboardMgr.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCKeyboardMgr@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCKeyboardMgr` 是 Jobs [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 项目里的键盘遮挡处理本地 Pod，用来保证当前激活的输入控件不会被软键盘或 `inputAccessoryView` 遮挡。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、职责边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-3" data-jobs-toc="v2">1.1、核心对象 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCKeyboardConfig`：描述目标视图、触发输入控件、触发查找范围、容器、附属视图、输入流和生命周期 owner。
- `jobsMakeOCKeyboardConfig`：定义在 `Core/JobsOCKeyboardConfig` 并由本 Pod 聚合头导出，不再借道 `JobsMakes`。
- `JobsOCKeyboardCalculator`：基于系统键盘通知和当前 config 计算遮挡区域、触发控件 frame、位移值和动画参数。
- `JobsOCKeyboardResult`：承接计算结果，业务可通过 `resultBlock` 自定义处理。
- `JobsOCKeyboardMgr`：监听键盘通知，缓存最新键盘 frame，应用 transform 位移，处理可选的回车流转和空白收键盘。

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.2、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCKeyboardMgr@Pods/
├── JobsOCKeyboardMgr.h
├── JobsOCKeyboardMgr.podspec
├── Core/  # 公开入口与核心实现，7 个文件
│   ├── JobsOCKeyboardCalculator/
│   ├── JobsOCKeyboardConfig/
│   ├── JobsOCKeyboardMgr/
│   └── JobsOCKeyboardResult/
├── README.md
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">二、推荐写法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">2.1、页面配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
JobsOCKeyboardMgr.sharedManager
    .byConfig(jobsMakeOCKeyboardConfig(^(__kindof JobsOCKeyboardConfig * _Nullable data) {
        data.byOwner(self)
            .byTargetView(self.contentView)
            .byTriggerScopeView(self.view)
            .byContainerView(self.view)
            .byInputFields(@[self.accountTF,self.passwordTF,self.codeTF])
            .byExtraSpacing(JobsWidth(16))
            .byTopSpacing(JobsWidth(12))
            .byShouldFlowByReturnKey(YES)
            .byShouldResignOnTouchOutside(YES)
            .byAccessoryPolicy(JobsOCKeyboardAccessoryPolicyAuto);
    }));
```

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">2.2、页面清理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

页面退出时按 owner 清理，避免旧页面误清掉新页面配置：

```objc
JobsOCKeyboardMgr.sharedManager.clearConfigByOwner(self);
```

App 启动后全局开启监听：

```objc
JobsOCKeyboardMgr.sharedManager.start();
```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">三、配置说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">3.1、视图与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `byOwner`：当前配置归属对象。多页面快速切换时，`clearConfigByOwner:` 只清理同一 owner 的配置。
- `byTargetView`：必填，真正要被移动的小窗、表单卡片或父视图。
- `byTriggerView`：可选，当前正在编辑、需要避让的输入控件。
- `byTriggerScopeView`：可选，自动查找 first responder 的范围；不传时默认在 `targetView` 内查找。
- `byContainerView`：可选，键盘 frame 坐标转换容器；不传时优先用 `targetView.window`。
- `byFollowViews`：跟随目标视图一起位移的视图，例如 logo、客服按钮。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">3.2、输入流与附属视图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `byInputFields`：按顺序声明输入框，用于软键盘 Return 跳转下一个输入框。
- `byShouldFlowByReturnKey`：开启后通过 `UIControlEventEditingDidEndOnExit` 做输入框流转，不抢业务 delegate。
- `byShouldResignOnTouchOutside`：开启后给容器加点击手势，点空白区域收起键盘，且不拦截 `UIControl` 点击。
- `byAccessoryPolicy`：控制 `inputAccessoryView` 是否纳入遮挡区域。
- `byResultBlock`：只想拿计算结果时可配合 `JobsOCKeyboardApplyModeNone` 自己处理位移。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">四、设计边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">4.1、当前默认策略 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认位移方式是 `transform`，适合表单卡片、小窗、登录注册面板。
- 框架会在键盘隐藏、无需位移或 restore 后清理 transform 基准缓存，降低业务后续动画被旧基准覆盖的风险。
- 键盘通知到达时会先缓存最新键盘 frame；即使 config 稍后才设置，也能基于最新键盘状态重新计算。
- 本 Pod 直接依赖 `JobsBlock`、`JobsOCDSL`、`JobsOCDefs`；输入框回车流转的 target / action 通过 `byRemoveTarget` / `byAddTarget` 收口。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">4.2、后续扩展方向 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `UIScrollView` 的 `contentInset` / `scrollRectToVisible` 不是当前默认模式；这类场景可先用 `resultBlock` 自定义，后续再扩展新的 `applyMode`。
- 如果输入控件被更深层业务组件包裹，优先由业务组件暴露真实 `UITextField` 后再传入 `byInputFields`。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">五、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">5.1、轻量验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```bash
git diff --check -- JobsOCModules/JobsOCKeyboardMgr@Pods
rg -n -U "\\}\\n\\s*return\\b|\\}return\\b" JobsOCModules/JobsOCKeyboardMgr@Pods --glob "*.m" --glob "*.mm"
```

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">5.2、工程验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

输入框回车流转事件使用 `offJobsEvent(...).onJobsEvent(...)` 成对重绑，销毁或切换配置时用 `offJobsEvent(...)` 解绑，避免重复回调。

涉及 Pod 依赖或公开头变更后，再按工程需要执行 `pod install --no-repo-update` 和对应 scheme 编译。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">六、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">6.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将键盘跟随拆成 Config、Calculator、Result 和 Manager。配置指定 owner、跟随视图与输入框，计算器根据键盘/视图位置得到结果，管理器观察事件并应用布局或通知调用方。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">6.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

绑定配置与输入框 → 接收键盘通知 → 统一坐标计算遮挡 → 生成位移结果 → 应用跟随或交给回调 → 隐藏/解绑时恢复。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">6.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 真实 UITextField 需要被明确传入，深层业务包装不能只传外壳视图。
- 计算结果与直接修改界面是不同模式，应按 applyMode 理解。
- 回车流转使用成对解绑/重绑，重复配置不能叠加相同回调。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">6.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看 Config，再看 Calculator 的坐标与相交计算，最后看 Manager 的通知、应用与清理路径。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCKeyboardMgr.h](<./JobsOCKeyboardMgr.h>)
- [Core/JobsOCKeyboardMgr/JobsOCKeyboardMgr.m](<./Core/JobsOCKeyboardMgr/JobsOCKeyboardMgr.m>)
- [Core/JobsOCKeyboardConfig/JobsOCKeyboardConfig.h](<./Core/JobsOCKeyboardConfig/JobsOCKeyboardConfig.h>)
- [Core/JobsOCKeyboardCalculator/JobsOCKeyboardCalculator.h](<./Core/JobsOCKeyboardCalculator/JobsOCKeyboardCalculator.h>)
- [Core/JobsOCKeyboardResult/JobsOCKeyboardResult.h](<./Core/JobsOCKeyboardResult/JobsOCKeyboardResult.h>)

依赖与编译入口：[JobsOCKeyboardMgr.podspec](<./JobsOCKeyboardMgr.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDSL`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">七、逃逸 Block 的生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

公开链式动作在宿主释放后返回 nil，再保留和执行已取出的 Block 不会调用 nil receiver 返回的二级 Block。

回归源码：`Tests/JobsOCKeyboardMgrStabilityTests/`；包含宿主释放后执行保留动作的 XCTest 断言。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">八、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 7 | 7 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">九、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCKeyboardMgr
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCKeyboardMgr --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
