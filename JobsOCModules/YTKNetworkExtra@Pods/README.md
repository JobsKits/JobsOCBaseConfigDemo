# `YTKNetworkExtra`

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
- [十、架构脉络与关键设计](#jobs-toc-heading-16)
  - [10.1、设计目的与职责划分](#jobs-toc-heading-17)
  - [10.2、运行脉络](#jobs-toc-heading-18)
  - [10.3、关键设计与边界](#jobs-toc-heading-19)
  - [10.4、阅读与重建顺序](#jobs-toc-heading-20)
- [十一、运行合同与失败边界](#jobs-toc-heading-21)
- [十二、目录计数与安装边界](#jobs-toc-heading-22)
- [十三、本轮单元验证](#jobs-toc-heading-23)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：150（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**网络请求与参数过滤**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/YTKNetworkExtra/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

扩展 YTKNetwork 的请求封装和 URL 参数处理，为多个请求统一附加公共查询参数。

**适用环境**　`YTKNetworkExtra 1.0.0` · `iOS 12.0 及以上`　[YTKNetworkExtra.podspec](./YTKNetworkExtra.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[YTKNetwork](https://github.com/kanyun-inc/YTKNetwork)、[MJExtension](https://github.com/CoderMJLee/MJExtension)、[AFNetworking](https://github.com/AFNetworking/AFNetworking)、[WHToastExtra](../WHToastExtra@Pods/.官网/index.html)、[JobsTimeUtils](../JobsTimeUtils@Pods/.官网/index.html)、[JobsOCProtocols](../JobsOCProtocols@Pods/.官网/index.html)、[JobsStringUtils](../JobsStringUtils@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'YTKNetworkExtra', :path => './JobsOCModules/YTKNetworkExtra@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:YTKNetworkExtra
```

**调用示例**　request 为现有 YTKBaseRequest。示例只处理 URL，不发送请求，公共查询参数中应避免敏感信息。

```objc
#import <YTKNetworkExtra/YTKNetworkExtra.h>

YTKUrlArgumentsFilter *filter = YTKUrlArgumentsFilter.filterWithArguments(@{@"lang": @"zh"});
NSString *url = [filter filterUrl:@"/articles?page=1" withRequest:request];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["YTKNetworkExtra"]
  P --> A["YTKUrlArgumentsFilter"]
  A --> B["编码并拼接查询参数"]
  P -.-> D["JobsModelDSL · JobsMakes 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["公共参数与原始链接"] --> B["YTKUrlArgumentsFilter"] --> C["编码并拼接查询参数"] --> D["返回处理后的链接"]
```

**数据库与版本**　请求缓存遵循系统 URL 协议策略，缓存是否落盘由会话和响应头决定，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | YTKNetworkExtra.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | YTKNetworkExtra.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/YTKNetworkExtra@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `YTKNetworkExtra` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

补充描述：YTKNetworkExtra is a local Objective-C extension library that provides base request classes, request parameter helpers, upload request support, and response model mapping on top of YTKNetwork.

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `YTKNetworkExtra` |
| Pod 类型 | 本地扩展 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | YTKNetwork extra request helpers for Jobs projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/YTKNetworkExtra@Pods/YTKNetworkExtra.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 为 `YTKNetwork` 或同名上游能力提供 Jobs 项目内的分类、桥接、资源或边界适配。
- 当 `YTKNetworkExtra` 的 `Core`、`Support`、资源、依赖或公开头文件发生变化时，同步更新本 README，避免后续排查只看源码不看边界。
- 参与本地 Pods 拆分时，先确认能力归属，再决定放入当前 Pod、迁移到 `Support`，还是下沉为更基础的公共 Pod。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
YTKNetworkExtra@Pods/
├── YTKNetworkExtra.podspec  # Pod 描述文件
├── README.md  # 当前自述
├── YTKNetworkExtra.h  # 根入口头文件
├── JobsPodspecKit.rb  # 本地 podspec 基座
├── Core/  # 公开入口与核心实现，17 个文件
├── Support/  # 内部支援，12 个文件
└── LICENSE  # 许可证文件
```

- `YTKNetworkExtra.podspec` 是当前 Pod 的 [**CocoaPods**](https://cocoapods.org/) 描述入口。
- `README.md` 是当前文件，负责说明用途、边界、依赖、资源和风险。
- 若目录中存在 `JobsPodspecKit.rb`，说明该 Pod 使用 Jobs 本地 podspec 基座动态映射 `Support`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 当前包含 17 个文件，其中源码 / 头文件 17 个；按 Jobs 规范，它是 `YTKNetworkExtra` 对外公开 API 和核心实现的边界。
- `Support` 当前包含 12 个文件，其中源码 / 头文件 12 个；它只服务当前 Pod 内部实现，不建议被 App 层或其它 Pod 直接引用。
- `Core` 里需要暴露给外部的头文件应进入 `public_header_files`；实现细节、兼容代码、内部分类优先放在 `Support`。
- 不要用互相依赖或扩大 `HEADER_SEARCH_PATHS` 掩盖边界问题，必要时把公共能力下沉到更底层 Pod。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `YTKNetworkExtra.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `YTKNetworkExtra.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsModelDSL`
- `JobsMakes`
- `JobsBlock`
- `JobsOCDefs`
- `JobsOCDSL`
- `YTKNetwork`
- `MJExtension`
- `AFNetworking`
- `WHToastExtra`
- `JobsTimeUtils`
- `JobsOCProtocols`
- `JobsStringUtils`
- `JobsLanMgr`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

推荐在 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码里使用保护性引用，优先走 [**CocoaPods**](https://cocoapods.org/) 生成的公共头映射：

```objc
#if __has_include(<YTKNetworkExtra/YTKNetworkExtra.h>)
#import <YTKNetworkExtra/YTKNetworkExtra.h>
#else
#import "YTKNetworkExtra.h"
#endif
```

- 自建 Pod 对外优先引用公共入口头，不要绕开聚合头直接引用 `Support` 内部子头。
- 如果 `YTKNetworkExtra.h` 不是最终公开入口，请先修正 `YTKNetworkExtra.podspec` 的 `public_header_files` 和入口头设计，再修改调用方。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前目录扫描到资源类文件 0 个，`Resource` 目录文件 0 个。
- podspec 资源声明如下：

- podspec 未显式声明 `resources`，如新增图片、xib、bundle、json、plist 等资源，需要同步补齐。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

修改 `YTKNetworkExtra` 后，优先按风险从低到高验证：

```shell
ruby -c YTKNetworkExtra.podspec
```

```shell
pod lib lint YTKNetworkExtra.podspec --allow-warnings --verbose
```

```shell
pod install --no-repo-update
```

- 如果本机 [**Ruby**](https://www.ruby-lang.org) / [**CocoaPods**](https://cocoapods.org/) 环境不适合实际执行，至少保留未执行声明，并检查 `.官网/Dependencies/graph.json` 里的依赖链路。
- 增删依赖后重点排查循环引用、公开头暴露和 `Support` 泄漏。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只有 podspec 指定的公开头进入外部 API 边界；新增 import 时要确认不会把私有实现细节暴露给外部。
- `Support` 只服务当前 Pod；App 层或其它 Pod 不应依赖 `Support/**/*.h` 的搜索路径命中。
- 第三方手动托管 Pod 要保留上游来源信息，只做本地托管适配，不抹掉作者、homepage 和 license。
- 执行 `pod install` 成功后，核对 `.官网/Dependencies/graph.json` 中的声明与锁定关系。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 BaseRequest 和 BaseUploadFileRequest 为基础组织 Jobs 的网络适配。请求参数 / 请求头属于请求层，NSObject 分类负责标准响应解析，批量与链式请求由 YTKNetwork 协调。页面负责自身加载状态。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

构造请求参数和请求头 → 发起普通 / 上传 / 批量请求 → 处理网络结果 → 解析 msg、code、data → 回调业务。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Body 参数与 URL 参数入口有明确区别，现有注释特别限制了两种初始化后的混接；重建时应按请求方法保留语义。
- 网络成功与业务 code 成功不能混为一谈；响应模型转换与原始响应应有清晰边界。
- 普通、批量和链式请求均不提供自动加载动画附件；调用页面应在成功、失败和取消路径结束自身加载状态。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先重建 BaseRequest 的参数与响应约定，再做上传和响应模型转换，最后核对批量 / 链式适配。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [YTKNetworkExtra.h](<./YTKNetworkExtra.h>)
- [Core/BaseRequest/BaseRequest.h](<./Core/BaseRequest/BaseRequest.h>)
- [Core/JobsResponseModel+YTKNetwork/JobsResponseModel+YTKNetwork.h](<./Core/JobsResponseModel+YTKNetwork/JobsResponseModel+YTKNetwork.h>)
- [Core/BaseUploadFileRequest/BaseUploadFileRequest.h](<./Core/BaseUploadFileRequest/BaseUploadFileRequest.h>)
- [Core/NSObject+YTKNetwork/NSObject+YTKNetwork.h](<./Core/NSObject+YTKNetwork/NSObject+YTKNetwork.h>)

依赖与编译入口：[YTKNetworkExtra.podspec](<./YTKNetworkExtra.podspec>)。其中根级依赖声明包括 `JobsModelDSL`、`JobsMakes`、`JobsBlock`、`JobsOCDefs`、`JobsOCDSL`、`YTKNetwork`、`MJExtension`、`AFNetworking`、`WHToastExtra`、`JobsTimeUtils`、`JobsOCProtocols`、`JobsStringUtils`、`JobsLanMgr`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十一、运行合同与失败边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 请求头与参数 getter 的功能 Block 在弱引用提升并判空后，通过 `self->_customHTTPHeader` / `self->_parameters` 访问可变缓存，保留原有配置回调及可变副本语义。

- 原始请求 helper 使用 YTK 最终 URL、requestTimeoutInterval 与 allowsCellularAccess；配置 Block 可以继续显式覆写最终请求属性。请求参数和 header 保存为独立可变副本，避免 copy 将 NSMutableDictionary 变成不可变字典。
- `responseModel` 绑定当前 `responseObject`，请求对象复用后重新生成；手动设置模型仅对当前响应有效。Header 日志不输出 Authorization 等完整内容。

- BaseRequest 默认缓存关闭；每次构造 header 才读取当前 doorModel.token，显式 Authorization 优先，避免复用 request 后发送旧账户 token。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 17 | 17 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 12 | 12 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-23" data-jobs-toc="v2">十三、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

历史结果：**清理动画附件之前的 Debug / Release 单 Pod 编译见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)；本 Pod 已配置独立 Stability 测试**。源码或公开头变化后，旧指纹对应的记录不能作为当前编译结果，需刷新安装映射并重新验证。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod YTKNetworkExtra
```

`Stability` 测试入口为 `YTKNetworkExtra-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
