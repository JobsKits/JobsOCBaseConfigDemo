# `JobsOCTimer`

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
  - [6.1、基础用法](#jobs-toc-heading-13)
- [七、资源说明](#jobs-toc-heading-14)
- [八、验证方式](#jobs-toc-heading-15)
- [九、风险说明](#jobs-toc-heading-16)
- [十、系统计时机制对比与选型](#jobs-toc-heading-17)
  - [10.1、先统一概念](#jobs-toc-heading-18)
  - [10.2、四种内核怎么选](#jobs-toc-heading-19)
  - [10.3、经常被误当成 Timer 的 API](#jobs-toc-heading-20)
  - [10.4、场景决策顺序](#jobs-toc-heading-21)
  - [10.5、正确性底线](#jobs-toc-heading-22)
- [十一、架构脉络与关键设计](#jobs-toc-heading-23)
  - [11.1、设计目的与职责划分](#jobs-toc-heading-24)
  - [11.2、运行脉络](#jobs-toc-heading-25)
  - [11.3、关键设计与边界](#jobs-toc-heading-26)
  - [11.4、阅读与重建顺序](#jobs-toc-heading-27)
- [十二、目录计数与安装边界](#jobs-toc-heading-28)
- [十三、本轮单元验证](#jobs-toc-heading-29)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：215（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**多内核计时器**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCTimer/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

用统一的计时接口实现倒计时、周期刷新或逐帧更新，支持切换定时内核。

**适用环境**　`JobsOCTimer 1.0.0` · `iOS 12.0 及以上`　[JobsOCTimer.podspec](./JobsOCTimer.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[WHToast](https://github.com/remember17/WHToast)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[WHToastExtra](../WHToastExtra@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCTimer', :path => './JobsOCModules/JobsOCTimer@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCTimer
```

**调用示例**　示例在主线程启动十秒倒计时。宿主应持有 timer，在退出时调用 timer.jobsStop() 释放调度资源。

```objc
#import <JobsOCTimer/JobsOCTimer.h>

JobsTimer *timer = [JobsTimer new];
timer.byTimerType(JobsTimerTypeNSTimer)
     .byTimerStyle(TimerStyle_anticlockwise)
     .byTimeInterval(1)
     .byStartTime(10)
     .byOnTick(^(CGFloat time) {
         NSLog(@"剩余 %.0f 秒", time);
     });
timer.start();
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCTimer"]
  P --> A["JobsTimer"]
  A --> B["按指定内核调度"]
  P -.-> D["WHToast · SDWebImage 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["设置间隔与起始值"] --> B["JobsTimer"] --> C["按指定内核调度"] --> D["触发计时回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCTimer.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCTimer.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCTimer@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsOCTimer` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。
补充描述：JobsOCTimer provides timer utilities and related helpers.


## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCTimer` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Timer utilities for Jobs. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsOCTimer@Pods/JobsOCTimer.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 作为 Jobs 项目内的独立能力 Pod，向 App 或其它 Pod 提供 `JobsOCTimer` 相关能力。
- 当 `JobsOCTimer` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCTimer@Pods/
├── JobsOCTimer.podspec  # Pod 描述文件
├── JobsOCTimer.h  # 根聚合头文件
├── README.md  # 当前自述
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，2 个文件
├── Support/  # 内部支援，6 个文件
└── LICENSE  # 许可证文件
```

- `JobsOCTimer.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 2 个文件，其中源码 / 头文件 2 个；按 Jobs 规范，它是 `JobsOCTimer` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 6 个文件，其中源码 / 头文件 6 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- `Support/UIKit/NSObject/NSObject+Queue` 的主队列延时诊断只保留 `JobsLog` 与 `PrintRetainCount` 控制台输出，不通过 Toast 干扰 App 页面。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCTimer.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCTimer.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `WHToast`
- `SDWebImage`
- `JobsBlock`
- `JobsOCDefs`
- `JobsStringUtils`
- `JobsOCProtocols`
- `JobsLanMgr`
- `JobsMakes`
- `WHToastExtra`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<JobsOCTimer/JobsOCTimer.h>)
#import <JobsOCTimer/JobsOCTimer.h>
#else
#import "JobsOCTimer.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- `JobsOCTimer.h` 是统一公开入口；调用方不绕开聚合头引用 `Core` 内部子头。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">6.1、基础用法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
@jobs_weakify(self)
JobsTimer *timer = jobsMakeTimer(^(JobsTimer * _Nullable timer) {
    timer.byTimerType(JobsTimerTypeNSTimer)
    .byTimerStyle(TimerStyle_anticlockwise)
    .byTimeInterval(1)
    .byStartTime(10)
    .byQueue(dispatch_get_main_queue())
    .byPauseInBackground(YES)
    .byAutoManageAppState(YES)
    .byOnTick(^(CGFloat time) {
        @jobs_strongify(self)
        // 刷新倒计时 UI
    })
    .byOnFinish(^(JobsTimer * _Nullable timer) {
        @jobs_strongify(self)
        // 倒计时结束
    });
});
timer.start();
```

`NSTimer`、`DisplayLink`、`RunLoop` 内核必须在主线程创建和操作；GCD 内核允许跨线程生命周期调用。四种内核都在首次完整间隔后触发，`DisplayLink` 会按 `timeInterval` 节流，并以常数时间跳过错过的节拍。非有限或小于等于 `0` 的 `timeInterval` 统一回退到 `1` 秒。

`byPauseInBackground(YES)` 与 `byAutoManageAppState(YES)` 启用后，应用失去活跃态即自动暂停，重新活跃时只恢复自动暂停项。公共 `pause` 会撤销自动恢复资格，公共 `resume` 会立即复核当前应用状态，因此 inactive→active 不会漏恢复，手动恢复也不会让 Timer 在后台继续运行。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `JobsOCTimer` 后，优先按风险从低到高验证：

```shell
ruby -c JobsOCTimer.podspec
```

```shell
pod lib lint JobsOCTimer.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- `JobsTimer` 回调快照不要在 `stateLock` 持有期间读取带锁 getter，避免 tick / fireOnce 首次回调时自锁卡住。
- `JobsTimer` 的 GCD 内核在 `pause` / `resume` 时会切换 generation token，恢复前必须重新绑定 `dispatch_source` 的 event handler 到新 token，并重置下一次触发时间，避免恢复后 tick 被旧 token 校验拦截。
- `NSTimer` 与 `CADisplayLink` 通过弱代理回调，`CFRunLoopTimer` 使用弱捕获 block；不要改回强 target 或未托管裸指针，否则会重新引入生命周期风险。
- 一次性或倒计时终态先失效底层引擎，再在同一回调队列按 `tick`、`finish` 顺序派发；重复 timer 的排队回调执行前会再次校验 generation。
- 应用状态暂停必须走独立的自动暂停路径；不要在通知回调里先写标记再调用公共 `pause`，否则手动 / 自动暂停语义会互相覆盖。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。
- `JobsOCBaseConfigDemoTests` 覆盖 inactive→active 自动恢复和手动暂停不被误恢复。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">十、系统计时机制对比与选型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.1、先统一概念 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

日常所说的“iOS 系统 Timer”并不都属于 UIKit：

- `NSTimer` 位于 [**Foundation**](https://developer.apple.com/documentation/foundation/nstimer)。
- `DispatchSourceTimer / dispatch_source_t` Timer 位于 [**Dispatch**](https://developer.apple.com/documentation/dispatch/dispatchsourcetimer)。
- `CADisplayLink` 位于 [**QuartzCore**](https://developer.apple.com/documentation/quartzcore/cadisplaylink)。
- `CFRunLoopTimerRef` 位于 [**Core Foundation**](https://developer.apple.com/documentation/corefoundation/cfrunlooptimer)，并与 `NSTimer` toll-free bridged。

四套 API 对应四种调度模型。它们都不是硬实时机制，也都不会赋予 App 后台保活能力。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">10.2、四种内核怎么选 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 系统机制 | 调度模型 | 优势 | 代价与风险 | 推荐场景 | `JobsTimerType` |
| ---- | ---- | ---- | ---- | ---- | ---- |
| `NSTimer` | 依赖指定线程的 RunLoop 与 Mode | API 简单；适合 UI 低频刷新；支持 `tolerance` 节能 | RunLoop 忙或 Mode 不匹配会延后；不是实时计时器；需处理失效与引用关系 | 轮播、验证码、普通 UI 倒计时 | `JobsTimerTypeNSTimer` |
| `DispatchSourceTimer`（GCD Timer） | 在指定 Dispatch Queue 上投递事件，不依赖 RunLoop | 可选择串行/并发队列；适合非 UI 调度；leeway 可平衡功耗 | suspend/resume/cancel 状态必须配平；仍受 QoS、系统负载和队列阻塞影响 | 心跳、轮询、缓存清理、工作队列节拍 | `JobsTimerTypeGCD` |
| `CADisplayLink` | 跟随显示刷新周期回调 | 与屏幕刷新协调；提供时间戳；适配高刷屏 | 实际帧率会受硬件、低电量、温控和主线程负载影响；不适合业务倒计时 | 逐帧动画、进度绘制、视觉插值 | `JobsTimerTypeDisplayLink` |
| `CFRunLoopTimerRef` | Core Foundation 级 RunLoop Timer | 可显式控制 RunLoop、Mode、下一次触发时间与上下文 | C API 更冗长；所有权与线程亲和更容易出错；仍受 RunLoop 延迟 | 基础设施、精细 RunLoop 集成或 C/CF 互操作 | `JobsTimerTypeRunLoop` |

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.3、经常被误当成 Timer 的 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| API | 适合 | 不适合 |
| ---- | ---- | ---- |
| `dispatch_after` | 一次性延迟执行 | 重复、暂停、恢复、统一生命周期管理 |
| `performSelector:withObject:afterDelay:` | 当前 RunLoop 上的一次性延迟消息 | 跨队列调度、重复任务、复杂取消治理 |
| `BGTaskScheduler` | 由系统择机执行后台刷新或维护任务 | 秒级准点触发、常驻后台 Timer |

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">10.4、场景决策顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1. 回调必须跟屏幕刷新同步，选择 `JobsTimerTypeDisplayLink`。
2. 必须脱离 RunLoop，或需要在工作队列执行，选择 `JobsTimerTypeGCD`。
3. 只是主线程低频 UI 刷新，选择 `JobsTimerTypeNSTimer`，并使用 common Mode。
4. 需要直接控制 RunLoop Timer 或进行 Core Foundation 互操作，选择 `JobsTimerTypeRunLoop`。
5. 只有一次延迟动作，使用 `dispatch_after` 等一次性 API，不创建重复 Timer。
6. App 被系统挂起后仍需工作，改用匹配业务资格的后台系统机制；四种 Timer 都不是后台保活方案。

### <span id="jobs-toc-heading-22" data-jobs-toc="v2">10.5、正确性底线 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- GCD Timer 只是避开 RunLoop Mode 影响，不等于硬实时；队列阻塞、QoS、系统负载和 leeway 都可能带来延迟。
- 倒计时以绝对 `endAt` 为时间真值，每次 tick 重新计算剩余时间，不把 tick 次数当时间。
- 动画按 `timestamp` / `targetTimestamp` 或单调时钟计算进度，不假设 DisplayLink 每帧必到。
- 可接受少量延迟的重复任务设置合理 `tolerance` / leeway，减少无意义唤醒。
- 单个局部 Timer 使用 `JobsTimer`；需要 identifier 去重、列表复用、Scope、前后台策略或批量治理时使用 `JobsOCTimerMgr`。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-24" data-jobs-toc="v2">11.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以统一 JobsTimer/TimerProtocol 管理不同计时内核，提供间隔、倒计时、队列、RunLoop 模式、tick/finish 和前后台策略。系统内核负责调度，封装负责状态、时间参数与生命周期。

### <span id="jobs-toc-heading-25" data-jobs-toc="v2">11.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择内核和计时方式 → 配置回调/时间参数 → start → tick 或暂停/恢复 → finish/stop 清理底层对象。

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
stateDiagram-v2
    [*] --> 待启动
    待启动 --> 运行: start
    运行 --> 暂停: pause
    暂停 --> 运行: resume
    运行 --> 已停止: stop
    暂停 --> 已停止: stop
    已停止 --> [*]
    note right of 已停止
        旧代回调失效
        底层资源清理
    end note
```

### <span id="jobs-toc-heading-26" data-jobs-toc="v2">11.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- GCD Timer 不受 RunLoop Mode 影响，但仍受队列阻塞和系统调度影响，不是硬实时或后台保活。
- 倒计时应以绝对结束时间计算剩余量，动画按真实时间推进，不能把 tick 次数当时间真值。
- 手动暂停与系统前后台自动暂停需要区分，避免恢复时错误唤醒本来手动暂停的任务。

### <span id="jobs-toc-heading-27" data-jobs-toc="v2">11.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看状态/内核和公开配置，再看各内核创建、暂停、恢复、停止与代理清理；需要多任务治理时再进入 Manager。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCTimer.h](<./JobsOCTimer.h>)
- [Core/JobsTimer/JobsTimer.h](<./Core/JobsTimer/JobsTimer.h>)

依赖与编译入口：[JobsOCTimer.podspec](<./JobsOCTimer.podspec>)。其中根级依赖声明包括 `WHToast`、`SDWebImage`、`JobsBlock`、`JobsOCDefs`、`JobsStringUtils`、`JobsOCProtocols`、`JobsLanMgr`、`JobsMakes`、`WHToastExtra`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-28" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 6 | 6 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-29" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 已配置独立 Stability 测试；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCTimer
```

`Stability` 测试入口为 `JobsOCTimer-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
