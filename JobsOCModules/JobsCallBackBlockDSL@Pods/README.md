# <span id="前言">JobsCallBackBlockDSL</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、用途](#jobs-toc-heading-2)
- [二、使用](#jobs-toc-heading-3)
- [三、目录](#jobs-toc-heading-4)
- [四、依赖](#jobs-toc-heading-5)
- [五、约束](#jobs-toc-heading-6)
- [六、架构脉络与关键设计](#jobs-toc-heading-7)
  - [6.1、设计目的与职责划分](#jobs-toc-heading-8)
  - [6.2、运行脉络](#jobs-toc-heading-9)
  - [6.3、关键设计与边界](#jobs-toc-heading-10)
  - [6.4、阅读与重建顺序](#jobs-toc-heading-11)
- [七、回调实现归属与生命周期](#jobs-toc-heading-12)
- [八、目录计数与安装边界](#jobs-toc-heading-13)
- [九、本轮单元验证](#jobs-toc-heading-14)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：92（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**对象回调链式配置**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsCallBackBlockDSL/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

用链式方法把字符串、手势等不同签名的回调绑定到对象，再由事件源触发。

**适用环境**　`JobsCallBackBlockDSL 1.0.0` · `iOS 12.0 及以上`　[JobsCallBackBlockDSL.podspec](./JobsCallBackBlockDSL.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsCallBackBlockDSL', :path => './JobsOCModules/JobsCallBackBlockDSL@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsCallBackBlockDSL
```

**调用示例**　label 是页面中的 UILabel。回调由 source 持有，若需引用 source 本身要避免形成循环引用。

```objc
#import <JobsCallBackBlockDSL/JobsCallBackBlockDSL.h>

NSObject *source = [NSObject new];
source.byStringBlock(^(__kindof NSString *text) {
    label.text = text;
});
if (source.stringBlock) {
    source.stringBlock(@"已完成");
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsCallBackBlockDSL"]
  P --> A["byStringBlock"]
  A --> B["保存到 NSObject 关联属性"]
  P -.-> D["JobsBlock · JobsOCDefs"]
```

**关键流程图**

```mermaid
flowchart LR
  A["绑定字符串回调"] --> B["byStringBlock"] --> C["保存到 NSObject 关联属性"] --> D["事件触发更新标签"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsCallBackBlockDSL.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsCallBackBlockDSL.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsCallBackBlockDSL@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

`JobsCallBackBlockDSL` 是 `JobsBlock/NSObject+CallBackInfoByBlock` 的链式语法二次封装。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock` 继续负责 Block typedef、关联对象属性和 `actionXxxBlock:` 存取逻辑。
- `JobsCallBackBlockDSL` 只负责 `byXxxBlock(...)` 点语法链式调用，让 callback 配置可以并入 Jobs DSL 的“一链到底”风格。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#import <JobsCallBackBlockDSL/JobsCallBackBlockDSL.h>

object
    .byObjBlock(^(id data) {
        JobsLog(@"%@", data);
    })
    .byRetObjBlock(^id(id data) {
        return data;
    });
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsCallBackBlockDSL.h`：聚合入口。
- `Core/NSObject+CallBackInfoByBlock+DSL`：`NSObject` callback block DSL 分类。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock`
- `JobsOCDefs`

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、约束 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- DSL Block 必须返回当前 `NSObject`，保证链式语法可以继续。
- 不在本 Pod 内重复定义 Block 类型；新增可复用 typedef 统一放入 `JobsBlock`。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">6.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

为 JobsBlock 中 NSObject 的回调属性增加链式设置入口。byVoidBlock、byObjBlock、byStringBlock 及基本类型回调负责保存不同签名的回调，事件触发仍由对象或业务流程负责。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">6.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选定回调签名 → 通过 byXxxBlock 设置 → 返回当前对象继续配置 → 在真实事件发生时调用保存的回调。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">6.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 设置回调和触发回调必须分开；不能把配置方法写成马上执行闭包。
- 参数和返回类型必须与底层回调属性一致，数字类型不能随意全部折叠为 id。
- 被保存的回调仍需要由使用方明确捕获对象的策略。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">6.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读底层回调属性，再对照本库同名 DSL 的赋值与返回；重建时先有回调存储，再加配置层。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsCallBackBlockDSL.h](<./JobsCallBackBlockDSL.h>)
- [Core/NSObject+CallBackInfoByBlock+DSL/NSObject+CallBackInfoByBlock+DSL.h](<./Core/NSObject+CallBackInfoByBlock+DSL/NSObject+CallBackInfoByBlock+DSL.h>)

依赖与编译入口：[JobsCallBackBlockDSL.podspec](<./JobsCallBackBlockDSL.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsOCDefs`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、回调实现归属与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`NSObject.byObjBlock` 的唯一声明与实现属于 `JobsBlock/NSObject+CallBackInfoByBlock`；本库通过依赖头继续提供该调用入口，不再重复实现同一 selector。其他回调 setter 保存 owner 的 weak 引用，owner 释放后返回 nil，不继续调用底层 Block getter。

[生命周期与归属回归](<./Tests/JobsCallbackLifecycleTests/JobsCallbackLifecycleTests.m>) 验证保存 setter 后释放 owner，以及通过唯一 `byObjBlock` 写入并调用对象回调。回调本身仍由使用方决定捕获策略。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 2 | 2 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsCallBackBlockDSL
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsCallBackBlockDSL --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
