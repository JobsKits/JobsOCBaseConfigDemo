# `JobsOCCountryCodeCtrl`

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
- [十一、目录计数与安装边界](#jobs-toc-heading-21)
- [十二、本轮单元验证](#jobs-toc-heading-22)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：149（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**国家与电话区号**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCCountryCodeCtrl/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

在注册或绑定手机号时选择国家，把国家名、旗帜和区号格式化为表单文案。

**适用环境**　`JobsOCCountryCodeCtrl 1.0.0` · `iOS 12.0 及以上`　[JobsOCCountryCodeCtrl.podspec](./JobsOCCountryCodeCtrl.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsByOCPods](../JobsByOCPods@Pods/.官网/index.html)、[JobsOCDSL](../JobsOCDSL@Pods/.官网/index.html)、[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsLanMgr](../JobsLanMgr@Pods/.官网/index.html)、[XYColorOC](https://github.com/RayJiang16/XYColor)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCCountryCodeCtrl', :path => './JobsOCModules/JobsOCCountryCodeCtrl@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCCountryCodeCtrl
```

**调用示例**　示例把选中的名称和区号写入已有 UILabel。提交表单时单独保留原始区号，避免解析展示文案。

```objc
#import <JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlHeader.h>

NSString *text = [JobsOCCountryCodeCtrl jobs_countryCodeTextByCountryName:@"中国"
                                                                     code:@"+86"];
label.text = text;
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCCountryCodeCtrl"]
  P --> A["JobsOCCountryCodeCtrl"]
  A --> B["组合国旗与国家文本"]
  P -.-> D["JobsBlock · JobsByOCPods 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["国家与区号"] --> B["JobsOCCountryCodeCtrl"] --> C["组合国旗与国家文本"] --> D["回填手机号表单"]
```

**数据库与版本**　从随包资源读取国旗与区号信息，所选结果交给宿主，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCCountryCodeCtrl.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCCountryCodeCtrl.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCCountryCodeCtrl@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> 这份自述用于记录 `JobsOCCountryCodeCtrl` 在 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的职责边界、目录结构、依赖关系和验证方式。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCCountryCodeCtrl` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Country code selector controller for Jobs Objective-C projects. |
| 首页 | [组件官网](./.官网/index.html) |
| 许可证 | `MIT / LICENSE` |
| 作者 | `Jobs / lg295060456@gmail.com` |
| podspec | `JobsOCModules/JobsOCCountryCodeCtrl@Pods/JobsOCCountryCodeCtrl.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 独立提供国家 / 地区代码选择控制器，供 Demo 或业务控制器 push / present 使用。
- 从 `JobsOCTools` 中拆出国家代码选择能力，减少工具集合 Pod 的 UI 职责堆叠。
- 需要按国家名称首字母分组展示国家代码，并通过 delegate 或 block 回传选择结果。
- 页面的导航区、分组列表、索引和主副文案统一使用 iOS 语义色，跟随系统浅色 / 深色外观。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCCountryCodeCtrl@Pods/
├── JobsOCCountryCodeCtrl.podspec
├── JobsOCCountryCodeCtrlHeader.h  # 根聚合头文件
├── JobsPodspecKit.rb
├── README.md
├── LICENSE
├── Core/  # 公开入口与核心实现，4 个文件
│   └── JobsOCCountryCodeCtrl/
│       ├── JobsOCCountryCodeCtrl.h
│       ├── JobsOCCountryCodeCtrl.m
│       ├── JobsOCCountryCodeCtrlDelegate.h
│       └── JobsOCCountryCodeCtrl.md
└── Resource/  # 非代码资源，3 个文件
    └── JobsOCCountryCodeCtrl/
        ├── JobsOCCountryCodeCtrlTaiwanBlueSkyWhiteSun.png
        ├── sortedNameCH.plist
        └── sortedNameEN.plist
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、`Core` / `Support` 边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 放 `JobsOCCountryCodeCtrl` 的公开头、协议和实现。
- `Resource` 放国家代码 plist 与中国台湾旗帜 PNG，统一由 podspec 作为资源收录。
- 当前没有 `Support` 内部支撑文件；后续若补兼容分类或内部工具，优先放入 `Support`，不要扩大公开头依赖。
- `JobsOCCountryCodeCtrl.h` 是核心类公开头，调用方优先引用它，不直接依赖内部目录结构。

Swift Package 构建优先从模块资源包读取国家代码 plist 与旗帜图片。CocoaPods 构建沿用组件与宿主 Bundle 查找。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、公开能力与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、公开头文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCCountryCodeCtrlHeader.h`
- `Core/**/*.h`

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、源码入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCCountryCodeCtrlHeader.h`
- `Core/**/*.{h,m,mm}`

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、默认安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core` 通过 Pod 根级 `source_files` 直接映射真实磁盘目录，不再创建虚拟 `Core` subspec，避免 [**Xcode**](https://developer.apple.com/xcode) 的 Development Pods 出现 `Core/Core`。
- `Support` 仅在真实目录存在时按 podspec 映射；`Resource` 与 `Core` 平级承载非代码资源。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、系统框架 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Foundation`
- `UIKit`

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.5、Pod 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsBlock`
- `JobsByOCPods`
- `JobsOCDSL`
- `JobsOCDefs`
- `JobsLanMgr`
- `XYColorOC`

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlHeader.h>)
#import <JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlHeader.h>
#else
#import "JobsOCCountryCodeCtrlHeader.h"
#endif
```

选择结果可以通过 `JobsOCCountryCodeCtrlDelegate` 或 `controller.byCountryCodeBlock(block)` 回传；`countryCodeBlock` 属性本身保留原 getter / setter ABI，Jobs 调用统一走返回当前控制器的 Block 门面。

回填普通字符串文案时可使用 `+[JobsOCCountryCodeCtrl jobs_countryCodeTextByCountryName:code:]`，非中国台湾地区格式为 `旗子 国家 / 地区名 +区号`。
需要在 UI 内展示中国台湾青天白日旗图片时，使用 `+[JobsOCCountryCodeCtrl jobs_countryCodeAttributedTextByCountryName:code:font:textColor:]` 或 `+[JobsOCCountryCodeCtrl jobs_countryNameAttributedTextByCountryName:font:textColor:]`。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">七、资源说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `sortedNameCH.plist`：中文国家 / 地区代码数据。
- `sortedNameEN.plist`：英文国家 / 地区代码数据。
- `JobsOCCountryCodeCtrlTaiwanBlueSkyWhiteSun.png`：中国台湾展示用青天白日旗 PNG。
- podspec 通过 `spec.resources` 收录 `Resource/**/*`，控制器读取时兼容 main bundle 与 CocoaPods bundle。
- 控制器通过 `JobsLanMgr` 选择国家列表：中文使用 `sortedNameCH`，其它语言使用 `sortedNameEN` 作为缺省回退，避免非中文界面混入中文国家名。
- 页面标题与默认返回按钮均通过 `JobsLanMgr` 取当前 App 语言文案。
- 背景、导航标题、返回按钮、Cell 主副文案、分隔线和右侧索引均使用系统语义色。
- 旗子优先通过国家 / 地区名映射到 ISO 3166-1 Alpha-2 后生成 emoji；`中国台湾` / `台湾` / `Taiwan` 固定走内置 PNG 富文本附件，不再使用 `TW` emoji。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">八、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCCountryCodeCtrl.podspec
```

```shell
pod install --no-repo-update
```

- 修改依赖后检查 `.官网/Dependencies/graph.json`，重点确认没有形成循环依赖。
- 若只改源码和 podspec，至少执行 Ruby 语法检查并扫描 OC `};return` 收口残留。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">九、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 列表索引回调的功能 Block 在弱引用提升并判空后，通过 `self->_tableView` 比较来源，避免调用懒加载 getter 或隐式捕获原始 `self`。

- `JobsOCCountryCodeCtrl` 类名和 Pod 名一致；不要在其它 Pod 里继续编译同职责的国家代码选择控制器。
- plist 是运行时必要资源，移动目录或改资源声明后必须验证选择页能正常显示国家列表。
- `countryCodeDelegate` 和 `countryCodeBlock` 是公开回调边界；Block typedef 统一收口在 `JobsBlock`。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从本地 plist 读取国家/地区及电话区号，组织选择列表，并提供名称、旗帜和区号文字的格式化入口。delegate 与 Block 是选择结果的两种公开回传方式。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

加载资源列表 → 整理名称/旗帜/区号显示 → 用户选择条目 → 将国家与代码回传宿主。

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 国家代码、电话区号和显示名称不是同一种数据，不能混用。
- plist 是运行时必要资源，仅重建控制器而没有数据文件不能得到完整列表。
- 旗帜与富文本展示包含特定资源/格式化分支，不能用简单拼接替代所有情况。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先看资源读取，再看公开格式化入口与选择回调；重建时先确认可用的数据来源和资源包。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrl.h](<./Core/JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrl.h>)
- [Core/JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlDelegate/JobsOCCountryCodeCtrlDelegate.h](<./Core/JobsOCCountryCodeCtrl/JobsOCCountryCodeCtrlDelegate/JobsOCCountryCodeCtrlDelegate.h>)
- [JobsOCCountryCodeCtrlHeader.h](<./JobsOCCountryCodeCtrlHeader.h>)

依赖与编译入口：[JobsOCCountryCodeCtrl.podspec](<./JobsOCCountryCodeCtrl.podspec>)。其中根级依赖声明包括 `JobsBlock`、`JobsByOCPods`、`JobsOCDSL`、`JobsOCDefs`、`JobsLanMgr`、`XYColorOC`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">十一、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 4 | 3 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/` | 3 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

根级资源直接复制映射：`Resource/**/*.{png,jpg,jpeg,gif,webp,svg,pdf,json,plist,bundle,xib,nib,storyboard,xcassets,strings,stringsdict,ttf,otf,mp3,mp4,wav,caf,aiff,xcprivacy}`。

## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十二、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCCountryCodeCtrl
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
