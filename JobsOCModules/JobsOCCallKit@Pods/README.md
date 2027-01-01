# JobsOCCallKit

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、接入与职责](#usage)
- [二、验证范围](#tests)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：45（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**系统来电接入**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCallKit/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

把 VoIP 邀请上报给 CallKit，由宿主处理接听、挂断和媒体会话。

**适用环境**　`JobsOCCallKit 1.0.0` · `iOS 16.6 及以上`　[JobsOCCallKit.podspec](./JobsOCCallKit.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCCallKit', :path => './JobsOCModules/JobsOCCallKit@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCCallKit
```

**调用示例**　宿主遵守 JobsOCCallHost 并强持有唯一的 callCenter。示例只用于模拟，真实推送需开启注册、推送权限和 VoIP 后台模式。

```objc
#import <JobsOCCallKit/JobsOCCallKit.h>

self.callCenter = [[JobsOCCallCenter alloc] initWithHost:self
                                         registerForVoIP:NO];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCCallKit"]
  P --> A["JobsOCCallCenter"]
  A --> B["按通话 UUID 上报"]
  P -.-> D["JobsOCDefs · JobsBlock"]
```

**关键流程图**

```mermaid
flowchart LR
  A["VoIP 邀请"] --> B["JobsOCCallCenter"] --> C["按通话 UUID 上报"] --> D["宿主处理系统动作"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCCallKit.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCCallKit.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCCallKit@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

应用通过一个主线程通话中心连接 [**CallKit**](https://developer.apple.com/documentation/callkit) 和 [**PushKit**](https://developer.apple.com/documentation/pushkit)，由宿主决定来电授权、接听、挂断和媒体处理。

## 一、<span id="usage">接入与职责</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 引入 [JobsOCCallKit.h](./JobsOCCallKit.h)。[公开协议和中心](./Core/JobsOCCallCenter/JobsOCCallCenter.h)通过弱引用通知宿主。宿主在应用启动时强持有唯一实例，先准备信令和授权上下文，再调用 `[[JobsOCCallCenter alloc] initWithHost:self registerForVoIP:YES]`。仅模拟来电传 `NO`。退出时调用 `center.stopCallCenter()`，重新登录建立新实例。依赖和最低系统见 [podspec](./JobsOCCallKit.podspec)，无资源包。
- 真机宿主需配置 Push Notifications、Background Modes 的 Voice over IP 和匹配的签名描述文件。宿主将 `didChangeToken:` 收到的令牌绑定当前账号、环境和设备，失效或退出时解除注册。只用 VoIP 通道发送真实来电邀请，普通聊天另走普通通知。
- `decodePush:` 同步读取本地载荷并返回 [JobsOCIncomingCall](./Core/JobsOCIncomingCall/JobsOCIncomingCall.h)。前台信令使用同一 UUID 调用 `reportIncomingCall:completion:`。禁止等待网络后才上报。接到[必须上报的通知](https://developer.apple.com/documentation/pushkit/pkvoippushmetadata/mustreport)时立即调用系统接口，重复 UUID 不重复触发业务响铃。无效、已终止或忙线的必报通知做匿名上报，成功后结束。可忽略的通知只完成回调。详见 [Apple 来电说明](https://developer.apple.com/documentation/pushkit/responding-to-voip-notifications-from-pushkit)。
- `didReport:error:` 只表示系统上报结果。宿主处理 `answer:completion:` 和 `end:completion:` 时按信令结果回调一次。挂断优先，超时或重置后忽略迟到结果。`audioSession:active:` 通知媒体引擎启停，`didTerminate:` 释放本次媒体和业务工作。对端挂断、取消、超时或其他设备接听时传 `JobsOCCallEndReason` 中对应原因调用 `endCall:reason:`。
- 单实例只允许一路来电，在内存保存最近 128 个终态 UUID。冷启动后的过期与撤权判断、跨设备首答仲裁、重连和推送令牌续订由宿主负责。不会把消息、联系人、令牌或音频写入组件文件。

## 二、<span id="tests">验证范围</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[示例页面](../../JobsOCBaseConfigDemo/业务逻辑/Demo@功能列表/Section@系统能力与多媒体/Demo@JobsOCCallKit/JobsOCCallDemoVC/JobsOCCallDemoVC.m)提供「模拟 VoIP 载荷」「测试过期载荷」「模拟系统来电」。本地验证和真实推送共享解码入口。过期测试在上报前拒绝，其余模拟最多持续 30 秒，不注册推送或录音。运行 `JobsOCCallKit` scheme 下的 [Stability 测试](./Tests/JobsOCCallKitStabilityTests/JobsOCCallKitStabilityTests.m)核对同步上报、重复来电、挂断抢占、迟到与无效通知。单元测试采用内存上报器。签名真机另验锁屏接听、冷启、弱网、重复邀请、拒接与实际音频路由。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
