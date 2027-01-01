# `JobsBluetooth` 低功耗蓝牙通信原理与接口说明

![封面](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [前言](#%E5%89%8D%E8%A8%80)
- [一、BLE 通信原理与模块范围](#jobs-toc-heading-2)
  - [1.1、低功耗机制与设备角色](#ble-basics)
  - [1.2、GATT 数据模型与 ATT 属性访问](#ble-gatt)
  - [1.3、特征写入确认与应用层应答](#ble-reply)
- [二、架构](#jobs-toc-heading-6)
- [三、模拟扫描与真实设备接入](#ble-quick-start)
- [四、线程与生命周期](#jobs-toc-heading-8)
- [五、权限配置](#jobs-toc-heading-9)
- [六、扩展设备协议](#jobs-toc-heading-10)
- [七、Demo 覆盖](#jobs-toc-heading-11)
- [八、架构脉络与关键设计](#jobs-toc-heading-12)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-13)
  - [8.2、运行脉络](#jobs-toc-heading-14)
  - [8.3、关键设计与边界](#jobs-toc-heading-15)
  - [8.4、实现分析与源码索引](#jobs-toc-heading-16)
- [九、运行合同与失败边界](#jobs-toc-heading-17)
- [十、目录计数与安装边界](#jobs-toc-heading-18)
- [十一、单元验证与复现方法](#jobs-toc-heading-19)

</details>
<!-- jobs-toc:end -->

---

## <span id="前言">前言</span>

> 当前总行数：167（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**蓝牙命令与连接管理**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsBluetooth/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

按设备协议描述蓝牙命令的数据、超时与重试策略，可配合模拟传输验证交互。

**适用环境**　`JobsBluetooth 1.0.0` · `iOS 12.0 及以上`　[JobsBluetooth.podspec](./JobsBluetooth.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsBluetooth', :path => './JobsOCModules/JobsBluetooth@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsBluetooth
```

**调用示例**　payload 为设备协议要求的 NSData。示例只构造命令，实际通信还需设置设备配置、蓝牙权限和连接。

```objc
#import <JobsBluetooth/JobsBluetooth.h>

JobsBluetoothCommand *command = JobsBluetoothCommand.new
    .byIdentifier(@"readStatus")
    .byPayload(payload)
    .byTimeout(3)
    .byRetryCount(1);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsBluetooth"]
  P --> A["JobsBluetoothCommand"]
  A --> B["设置超时与重试次数"]
  P -.-> D["JobsOCDefs · JobsBlock"]
```

**关键流程图**

```mermaid
flowchart LR
  A["设备协议载荷"] --> B["JobsBluetoothCommand"] --> C["设置超时与重试次数"] --> D["待发送命令"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsBluetooth.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsBluetooth.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsBluetooth@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsBluetooth` 基于 [**iOS**](https://developer.apple.com/ios/) 的 [**Core Bluetooth**](https://developer.apple.com/documentation/corebluetooth) 框架，实现[**低功耗蓝牙（BLE）**](https://www.bluetooth.com/bluetooth-le-primer/)中心设备的数据通信。本地 Pod 负责扫描、连接和数据收发，宿主通过链式 DSL 配置设备协议。下文介绍 [BLE 通信原理](#ble-basics)、[模拟扫描示例](#ble-quick-start)与[模块架构](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、BLE 通信原理与模块范围 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 每个 `JobsBluetoothManager` 可以发现多台外设，同一时刻仅维护一个连接。连接后支持发现服务和特征、读写数据、订阅通知和断开连接。
- `JobsBluetoothProfile` 配置服务、特征和编解码策略。`JobsBluetoothCommand` 描述待发数据、优先级、超时、重试和应答匹配规则。
- `JobsBluetoothMockTransport` 默认开启，可在模拟器上验证扫描和回调。与真实外设的互操作性需单独验证。
- 本模块的范围限于 BLE 数据通信，不涉及[**经典蓝牙**](https://www.bluetooth.com/learn-about-bluetooth/tech-overview/)通用接口、音频路由或 [**External Accessory**](https://developer.apple.com/documentation/externalaccessory) 配件会话。

### 1.1、<span id="ble-basics">低功耗机制与设备角色</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**低功耗蓝牙**（Bluetooth Low Energy，**BLE**）是蓝牙核心规范 4.0 引入的近距离无线通信技术。以环境温度传感器为例，设备可以周期性地传输测量值，在两次通信事件之间让射频收发器进入休眠状态，从而降低平均功耗。缩短广播间隔通常有助于更快地发现设备，同时也会增加广播次数。实际功耗还受连接间隔、数据量和硬件设计影响。

经典蓝牙（BR/EDR）常用于耳机、音箱等持续传输音频的场景。BLE 常用于可穿戴设备、环境监测和近距离控制。两者的应用范围存在交集，设备选型需要核对其支持的传输方式和服务。

[**通用访问规范（GAP）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/generic-access-profile.html)定义设备发现与建立连接时的角色。在本例中，传感器作为**外设**（Peripheral）发送可连接广播，手机作为**中心设备**（Central）扫描并发起连接。在 [**Core Bluetooth 的对象模型**](https://developer.apple.com/library/archive/documentation/NetworkingInternetWeb/Conceptual/CoreBluetooth_concepts/CoreBluetoothOverview/CoreBluetoothOverview.html)中，`CBCentralManager` 管理扫描和连接，`CBPeripheral` 代表远端设备。手机若要作为外设发布服务并广播，需使用 `CBPeripheralManager`，该角色超出本模块范围。

### 1.2、<span id="ble-gatt">GATT 数据模型与 ATT 属性访问</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**通用属性配置文件（GATT）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/generic-attribute-profile--gatt-.html)规定数据的组织方式和访问过程。[**属性协议（ATT）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/attribute-protocol--att-.html)负责传递请求、响应、命令、通知等消息。GATT 的客户端与服务端角色独立于 GAP 的连接角色。本例中，手机作为 GATT 客户端访问数据，传感器作为 GATT 服务端提供数据。

**服务**（`CBService`）将相关功能分组。每个**特征**（`CBCharacteristic`）包含一个值及其支持的操作，例如读取、写入或通知。特征还可包含**描述符**（`CBDescriptor`），用于补充说明或配置特征的行为。

服务和特征通过通用唯一标识符（UUID）区分类型。同型号的多台设备可以使用相同的服务和特征 UUID。应用从扫描结果中选择具体设备时，使用的是外设标识符 `peripheral.identifier`。

下表沿用示例工程中的 UUID，以虚构的温度监测服务说明配置方法。实际设备的映射以其服务表为准。

| UUID | 属性类型与操作 | 温度监测示例 | `JobsBluetoothProfile` 配置 |
| --- | --- | --- | --- |
| `FFF0` | 服务（Service） | 组织温度监测相关特征 | `byServiceUUIDStrings` |
| `FFF1` | 特征写入（Write） | 设置上报周期 | `byWriteUUIDString` |
| `FFF2` | 特征通知（Notify） | 订阅后接收执行结果和周期读数 | `byNotifyUUIDString` |
| `FFF3` | 特征读取（Read） | 主动获取当前温度 | `byReadUUIDString` |

### 1.3、<span id="ble-reply">特征写入确认与应用层应答</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

本例将温度上报周期设为 5 秒。应用先订阅 `FFF2`，再向 `FFF1` 写入命令，以便接收传感器返回的执行结果。下图假定设备支持本地配置、授权已完成且采用带响应写入。

```mermaid
sequenceDiagram
    participant App as 手机应用
    participant Sensor as 环境温度传感器
    Sensor-->>App: 广播服务 UUID FFF0
    App->>Sensor: 建立连接，发现服务和特征
    App->>Sensor: 订阅 FFF2
    Sensor-->>App: 订阅成功
    App->>Sensor: 写入 FFF1（10 2A 05）
    Sensor-->>App: ATT 写响应，确认特征已写入
    Sensor-->>App: FFF2 通知（90 2A 00），确认设置成功
```

**ATT 写入确认**取决于[写入方式](https://developer.apple.com/documentation/corebluetooth/cbperipheral/writevalue%28_%3Afor%3Atype%3A%29)。带响应写入（`withResponse`）的成功回调确认特征值已写入。无响应写入（`withoutResponse`）没有逐次写入确认，应用无法仅凭本地提交判断外设是否收到数据。

**应用层的执行结果**由设备协议定义。下表以十六进制表示各字节。命令码、请求号和状态码均为示例协议的约定。

| 消息 | 字节序列 | 字段含义 |
| --- | --- | --- |
| 设置请求 | `10 2A 05` | `10` 表示设置周期，`2A` 为请求号，`05` 表示 5 秒 |
| 成功应答 | `90 2A 00` | `90` 表示设置结果，`2A` 对应原请求，`00` 表示成功 |
| 拒绝应答 | `90 2A 01` | 同一请求的应答，`01` 表示设备拒绝该设置 |

校验帧长和格式后，`responseMatcher` 可根据应答类型 `90` 和请求号 `2A` 识别对应消息，再由业务层解析状态码。若仅匹配成功状态，明确的拒绝应答也可能被误判为超时。周期性温度读数即使通过同一特征上报，也不应结束当前命令。

BLE 规范定义数据传输过程。具体命令、帧格式、字节序、鉴权及重试条件由相应的标准服务规范或设备协议规定。示例工程的 Mock 模拟扫描和数据回显，未实现上述温度监测协议。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">二、架构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

流程图见[架构脉络与关键设计](#jobs-architecture-diagram-1)。

## 三、<span id="ble-quick-start">模拟扫描与真实设备接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

以下示例使用默认的模拟传输。宿主应在异步操作期间持有 `manager` 的强引用。扫描日志应列出 `Jobs Sensor`、`Jobs Light` 和 `Jobs OTA` 三台模拟设备。

```objc
JobsBluetoothProfile *profile = JobsBluetoothProfile.new
    .byIdentifier(@"jobs.sensor")
    .byServiceUUIDStrings(@[@"FFF0"])
    .byWriteUUIDString(@"FFF1")
    .byNotifyUUIDString(@"FFF2")
    .byReadUUIDString(@"FFF3")
    .byScanTimeout(10)
    .byMaximumReconnectCount(3);

JobsBluetoothManager *manager = [JobsBluetoothManager.alloc initWithProfile:profile]
    .byMockTransport(JobsBluetoothMockTransport.new.byEnabled(YES))
    .onPeripheralDiscovered(^(JobsBluetoothPeripheral *peripheral) {
        NSLog(@"%@ %@", peripheral.name, peripheral.identifier);
    })
    .onLog(^(NSString *message) {
        NSLog(@"%@", message);
    });

manager.startScan();
```

**真实设备接入**需将 `byEnabled(YES)` 改为 `byEnabled(NO)`，按外设服务表替换示例 UUID。若设备不支持主动读取，应省略 `byReadUUIDString`。若同一特征支持多种操作，可为相应操作配置同一个 UUID。

- 扫描前应确认宿主的蓝牙授权状态及系统蓝牙状态。若首次扫描时蓝牙尚未就绪，应在蓝牙可用后重新扫描。按服务过滤时，广播中缺少目标服务 UUID 可能导致扫描结果为空。
- 在 `onPeripheralDiscovered` 的扫描结果中选定设备后，调用 `manager.connectIdentifier(peripheral.identifier)`。配置了通知特征时，管理器默认发起订阅，订阅成功后进入 `JobsBluetoothStateReady`。
- 就绪后可调用 `manager.read()` 读取已配置的读特征，通过 `onDataReceived` 接收读值和通知。发送命令前先按设备协议编码 `payload`，需要确认执行结果时配置 [`responseMatcher`](#ble-reply)。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、线程与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [**CoreBluetooth**](https://developer.apple.com/documentation/corebluetooth) 回调由 Manager 收口，业务层不直接持有 `CBPeripheral`。
- 业务回调默认投递到主队列，也可以通过 `byCallbackQueue` 指定。
- 断开后由业务层决定是否重连。仅配置 `maximumReconnectCount` 不会触发自动重连。
- 配置 DSL 返回当前主对象；扫描、连接、发送等终止动作不伪造链式返回值。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、权限配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- App 的 `Info.plist` 至少配置 `NSBluetoothAlwaysUsageDescription`。
- 兼容旧系统时同时配置 `NSBluetoothPeripheralUsageDescription`。
- 需要后台 BLE 时，由宿主 App 在 Background Modes 中启用 `bluetooth-central`。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">六、扩展设备协议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- UUID 和连接策略写入 `JobsBluetoothProfile`。
- 业务对象转字节写入 Encoder。
- Notify 字节转业务对象写入 Decoder。
- 管理器按当前写入方式允许的最大长度分片。厂商规定的帧头、序号、CRC、加密和接收端组包由协议层处理，命令通过 `responseMatcher` 匹配应答。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">七、Demo 覆盖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Demo 提供权限、扫描、过滤、RSSI、连接、服务发现、Read、Write、Notify、MTU、分包、命令队列、超时、重试、Profile、Codec、Mock、诊断和 DSL 等入口。多设备、重连、前后台、校验、握手、录制回放、OTA 和未知协议等条目用于展示接入思路，不能据此判断设备协议已实现。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节说明设备配置、连接管理、命令调度与模拟传输之间的关系。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 Manager 组织 BLE 扫描、单个当前连接、服务特征发现、读写和通知，Profile 描述 UUID 与编解码入口，Command 保存 payload 及扩展参数，MockTransport 提供模拟广播与数据回显。应用层协议由宿主实现。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置 Profile → 扫描并连接 → 发现服务和特征 → 按需订阅通知 → 命令排队写入 → 按配置等待业务应答。读值和通知另经 `onDataReceived` 交给业务层。

<a id="jobs-architecture-diagram-1"></a>

管理器根据传输配置选择真实设备或模拟设备。

```mermaid
flowchart TD
    A["业务与 Demo"] --> B["Device Profile"]
    B --> C["Command 与 Codec"]
    C --> D["JobsBluetoothManager 状态机"]
    D --> E["CoreBluetooth Transport"]
    D --> F["Mock Transport"]
```

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Manager 按 `priority` 调度等待中的命令，同一时刻只执行一条。`timeout` 和 `retryCount` 控制应答超时与重试，只有重复执行安全的命令才应开启重试。
- 真实发送按 MTU 分包并等待所需写 ACK；配置 responseMatcher 时还需匹配业务响应。未配置 matcher 的空数据成功只表示全部写入完成；无响应写入仅表示系统发送队列接受，不承诺外设确认。Notify 保留独立的数据回调。
- Manager 保存多台已发现外设的记录，每个实例仅维护一个 `connectedPeripheral`。
- Ready 表示所需特征和通知订阅已就绪。业务握手和鉴权由宿主按协议完成。Mock 回显和注入 ACK 测试不能替代真实外设互操作验收。
- 业务层负责重连决策和设备协议。对接新设备时，先核对服务表，再验证分片、超时及重复命令的处理。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">8.4、实现分析与源码索引 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

分析实现时，可从 Profile、Command 和状态定义入手，沿 Manager 的扫描、连接、发送与通知回调追踪数据，再对照 MockTransport 的行为。扩展协议时需明确命令完成条件和错误处理方式。

下列源码路径均相对于本文档所在目录。

- [JobsBluetooth.h](<./JobsBluetooth.h>)
- [Core/JobsBluetoothManager/JobsBluetoothManager.h](<./Core/JobsBluetoothManager/JobsBluetoothManager.h>)
- [Core/JobsBluetoothCommand/JobsBluetoothCommand.h](<./Core/JobsBluetoothCommand/JobsBluetoothCommand.h>)
- [Core/JobsBluetoothMockTransport/JobsBluetoothMockTransport.h](<./Core/JobsBluetoothMockTransport/JobsBluetoothMockTransport.h>)
- [Core/JobsBluetoothPeripheral/JobsBluetoothPeripheral.h](<./Core/JobsBluetoothPeripheral/JobsBluetoothPeripheral.h>)

依赖与编译入口：[JobsBluetooth.podspec](<./JobsBluetooth.podspec>)。其中根级依赖声明包括 `JobsOCDefs`、`JobsBlock`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">九、运行合同与失败边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 公共扫描/连接/读写入口收口到主队列；scan 与 connect timeout 按当前 generation 生效。服务发现等待全部所需特征和通知订阅完成后才进入 Ready；断开、失败、换外设清理特征并取消在途命令。
- 命令快照按优先级进入有界队列（最多 128 等待项），单条在途；按最大 GATT 长度分包，withResponse 等待 ACK，withoutResponse 尊重发送流控。没有 responseMatcher 的完成仅表示写入被接受；有 matcher 则等待匹配业务响应。
- timeout 非法/非正回退 5 秒，最长 3600 秒；retryCount 最多 8，只有明确幂等协议可以使用。ACK 超时断开以隔离迟到 ACK；连接或取消使每条命令只完成一次。自动重连策略由业务调用方决定，Profile.maximumReconnectCount 不代表引擎已自动重连。
- 业务 decoder 错误向命令传播；Mock 使用相同排队/匹配/超时路径。Stability 注入外设 IO，检查首次连接、ACK 错误恰好一次、旧外设 ACK 隔离、分包等待及匹配响应不得早于最后 ACK；不初始化 CBCentralManager。真实射频、各设备 MTU、服务顺序及协议幂等仍须真机验证。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 12 | 12 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 1 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 4 | 4 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级命名资源 bundle：`JobsBluetoothPrivacy.bundle`；已有运行资源保持各自 bundle 查找合同。

隐私声明入口：[Resource/PrivacyInfo.xcprivacy](<./Resource/PrivacyInfo.xcprivacy>)，通过 `JobsBluetoothPrivacy.bundle` 安装。声明类别与理由按该文件记录：

| API 类别 | 理由标识 | 当前代码用途 |
| --- | --- | --- | --- |

当前 `NSPrivacyAccessedAPITypes` 为空；该文件保留本 Pod 的不跟踪及无采集条目声明。

该文件记录当前 Pod 使用的 API 类别；宿主仍需按自身实际调用和数据行为维护自己的声明。最终产物是否包含该命名 bundle，随独立 Pod 与主工程资源验收一起核对。

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">十一、单元验证与复现方法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsBluetooth
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsBluetooth --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">返回前言</a>
