# `JobsOCPatch`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、目录结构](#jobs-toc-heading-4)
- [四、公开能力](#jobs-toc-heading-5)
- [五、风险说明](#jobs-toc-heading-6)
- [六、验证方式](#jobs-toc-heading-7)
- [七、架构脉络与关键设计](#jobs-toc-heading-8)
  - [7.1、设计目的与职责划分](#jobs-toc-heading-9)
  - [7.2、运行脉络](#jobs-toc-heading-10)
  - [7.3、关键设计与边界](#jobs-toc-heading-11)
  - [7.4、阅读与重建顺序](#jobs-toc-heading-12)
- [八、补丁安装和回滚契约](#jobs-toc-heading-13)
- [九、目录计数与安装边界](#jobs-toc-heading-14)
- [十、本轮单元验证](#jobs-toc-heading-15)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：104（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**本地方法补丁管理**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCPatch/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

按标识管理替换实例方法返回值的本地补丁，便于验证临时行为并回滚。

**适用环境**　`JobsOCPatch 1.0.0` · `iOS 12.0 及以上`　[JobsOCPatch.podspec](./JobsOCPatch.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCPatch', :path => './JobsOCModules/JobsOCPatch@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCPatch
```

**调用示例**　示例只查询标识。补丁作用于进程内目标类，测试结束后应按同一标识回滚。

```objc
#import <JobsOCPatch/JobsOCPatch.h>

JobsOCPatchMgr *manager = JobsOCPatchMgr.shared();
BOOL installed = manager.containsPatchByIdentifier(@"demo.title");
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCPatch"]
  P --> A["JobsOCPatchMgr"]
  A --> B["查询当前安装记录"]
  P -.-> D["JobsOCDefs · JobsBlock"]
```

**关键流程图**

```mermaid
flowchart LR
  A["本地补丁标识"] --> B["JobsOCPatchMgr"] --> C["查询当前安装记录"] --> D["返回补丁状态"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCPatch.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCPatch.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCPatch@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsOCPatch` 是 Jobs OC 工程里的本地 Runtime Patch Pod。第一版只支持把指定类的指定实例方法临时替换为本地 payload 返回方法，并提供 rollback 能力。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCPatch` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| podspec | `JobsOCModules/JobsOCPatch@Pods/JobsOCPatch.podspec` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本地 Demo 演示 Objective-C Runtime 热更新思想。
- 页面级临时 patch：进入页面安装，离开页面 rollback。
- 后续可扩展网络补丁、签名校验、白名单 selector 和脚本解释层。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCPatch@Pods/
├── JobsOCPatch.h
├── JobsOCPatch.podspec
├── JobsPodspecKit.rb
├── Core/  # 公开入口与核心实现，4 个文件
│   ├── JobsOCPatchModel.h
│   ├── JobsOCPatchModel.m
│   ├── JobsOCPatchMgr.h
│   └── JobsOCPatchMgr.m
├── LICENSE
├── README.md
├── Support/  # 内部支援，1 个文件
└── Tests/  # 独立回归，2 个文件
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCPatchModel`：描述 patch 的 identifier、target class、selector 和 payload。
- `JobsOCPatchMgr`：安装、回滚、查询 patch。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前能力属于高风险 Runtime 演示能力，不建议提交 App Store。
- 第一版只支持 payload provider，不支持任意 ObjC 消息派发或 JS 脚本执行。
- 调用方必须确保 selector 的返回类型和 payload block 返回类型一致。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCModules/JobsOCPatch@Pods/JobsOCPatch.podspec
pod install --no-repo-update
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">7.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 PatchModel 描述 identifier、目标类、selector 与 payload，由管理器记录原始 IMP、安装替换并提供查询和回滚。当前定位是受限的 Runtime 演示，不是任意脚本执行框架。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">7.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

构造补丁模型 → 安装并保存原实现 → 指定调用返回 payload → 按标识回滚或全部回滚。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">7.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- selector 返回类型必须与 payload Block 一致，不能任意扩展成通用消息派发。
- 标识、目标方法和原始 IMP 的记录关系决定能否准确回滚。
- 现有 README 已明确高风险演示边界，重建时不要扩张为生产热更新承诺。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">7.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看模型与支持的签名，再看安装记录、查询、回滚；保留原实现恢复路径。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsOCPatch.h](<./JobsOCPatch.h>)
- [Core/JobsOCPatchMgr/JobsOCPatchMgr.h](<./Core/JobsOCPatchMgr/JobsOCPatchMgr.h>)
- [Core/JobsOCPatchModel/JobsOCPatchModel.h](<./Core/JobsOCPatchModel/JobsOCPatchModel.h>)

依赖与编译入口：[JobsOCPatch.podspec](<./JobsOCPatch.podspec>)。其中根级依赖声明包括 `JobsOCDefs`、`JobsBlock`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、补丁安装和回滚契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

仅接受没有显式参数、返回普通对象且不属于所有权方法族的实例方法。一个 `class + selector` 只能由一个 identifier 占有，同 identifier 可以更新 payload；继承方法先在目标类建立 override。继承了仍在生效的同类补丁时拒绝继续叠层。

安装、查询与回滚共用进程注册表和串行保护。使用进程生命周期内有效的 C IMP，回滚保留最小 fallback 记录，已取出的补丁 IMP 在回滚后仍能转入原实现。payload 为字典浅拷贝，嵌套可变对象由业务方约束。另一个组件替换 IMP 后，回滚返回 NO，不覆盖外部变更；恢复可控的 IMP 后再重试。

[补丁回归](<./Tests/JobsPatchRollbackTests/JobsPatchRollbackTests.m>) 当前5项：回滚后调用已取出的 IMP；同槽冲突及标量/所有权 ABI 拒绝；已释放 manager 的保存 Block；真实继承/兄弟类隔离、同 identifier 更新和显式 rollbackAll；并行安装/调用/回滚只返回有效原实现或当前 payload。并发时不同 identifier 的同槽竞争允许拒绝，不要求每次安装都成功。运行结果由本 README 的统一验收区块记录。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 4 | 4 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/` | 1 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/` | 2 | 2 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译、Debug Stability 回归已完成；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

生产行为与边界按上述核心契约验收；逐 Pod 编译与独立行为回归分别记录结果。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCPatch
```

当前 podspec 显式提供 `Stability` test_spec。`Tests/` 与测试 fixture 只进入测试目标；真实行为断言通过后再回填结果。指定可用模拟器 UDID：

```shell
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase tests --pod JobsOCPatch --simulator '<UDID>'
```

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
