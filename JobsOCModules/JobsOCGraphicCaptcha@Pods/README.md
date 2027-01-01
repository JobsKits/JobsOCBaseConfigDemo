# `JobsOCGraphicCaptcha`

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
- [五、引用方式](#jobs-toc-heading-6)
- [六、依赖关系](#jobs-toc-heading-7)
- [七、验证方式](#jobs-toc-heading-8)
- [八、架构脉络与关键设计](#jobs-toc-heading-9)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [8.2、运行脉络](#jobs-toc-heading-11)
  - [8.3、关键设计与边界](#jobs-toc-heading-12)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-13)
- [九、目录计数与安装边界](#jobs-toc-heading-14)
- [十、本轮单元验证](#jobs-toc-heading-15)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：124（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**图形验证码**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCGraphicCaptcha/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

按指定字符组生成验证码，支持数字、字母和中文等多种字符组合。

**适用环境**　`JobsOCGraphicCaptcha 1.0.0` · `iOS 12.0 及以上`　[JobsOCGraphicCaptcha.podspec](./JobsOCGraphicCaptcha.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsOCDefs](../JobsOCDefs@Pods/.官网/index.html)、[JobsBlock](../JobsBlock@Pods/.官网/index.html)、[JobsModel](../JobsModel@Pods/.官网/index.html)、[JobsModelDSL](../JobsModelDSL@Pods/.官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCGraphicCaptcha', :path => './JobsOCModules/JobsOCGraphicCaptcha@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCGraphicCaptcha
```

**调用示例**　示例生成四位数字。高风险业务由服务端签发并校验挑战，客户端展示仅用于交互。

```objc
#import <JobsOCGraphicCaptcha/JobsOCGraphicCaptchaHeader.h>

JobsOCGraphicCaptchaConfig *config = JobsOCGraphicCaptchaConfig.numberConfig();
config.byLength(4);
NSString *code = JobsOCGraphicCaptchaGenerator.randomTextByConfig(config);
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCGraphicCaptcha"]
  P --> A["JobsOCGraphicCaptchaConfig"]
  A --> B["随机抽取字符"]
  P -.-> D["JobsOCDefs · JobsBlock 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["字符集与长度"] --> B["JobsOCGraphicCaptchaConfig"] --> C["随机抽取字符"] --> D["返回待绘制文本"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCGraphicCaptcha.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsOCGraphicCaptcha.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCGraphicCaptcha@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

> `JobsOCGraphicCaptcha` 是 Jobs 本地 [**CocoaPods**](https://cocoapods.org/) 体系里的图形验证码 Pod，负责字符池、随机验证码文本、大小写校验策略和验证码绘制视图。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsOCGraphicCaptcha` |
| Pod 类型 | 自建本地 Pod |
| 版本 | `1.0.0` |
| 平台 | `ios 12.0` |
| 摘要 | Graphic captcha generator and view for Jobs projects. |
| podspec | `JobsOCModules/JobsOCGraphicCaptcha@Pods/JobsOCGraphicCaptcha.podspec` |
| source | `{ :path => '.' }` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 注册、登录、找回密码等页面需要本地图形验证码时使用。
- 支持单独数字、单独汉字、单独英文、英文大小写敏感 / 不敏感、以及数字 / 英文 / 汉字混合模式。
- 两两混合：大写英文 + 小写英文、大写英文 + 数字、小写英文 + 数字、大写英文 + 汉字、小写英文 + 汉字、汉字 + 数字。
- 三三混合：大写英文 + 小写英文 + 数字、大写英文 + 小写英文 + 汉字、大写英文 + 数字 + 汉字、小写英文 + 数字 + 汉字。
- 全部混合：大写英文 + 小写英文 + 数字 + 汉字。
- 混合模式由 `characterUnits` 明确指定具体组合，`mixedGroupCount` 记录参与混合的类别数；生成时会保证每个被选中的字符组至少出现一次，不再临时随机决定是哪一种组合。
- `customCharacterGroups` 支持把业务语义字符池作为独立分组传入。例如认证组件把英文大小写合并成一个“英文组”，因此“数字 + 英文”仍按两类组合处理。
- 默认验证码长度为 `4`，可通过 `JobsOCGraphicCaptchaConfig.length` 手动调整。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsOCGraphicCaptcha@Pods/
├── JobsOCGraphicCaptcha.podspec
├── JobsOCGraphicCaptchaHeader.h
├── JobsPodspecKit.rb
├── LICENSE
├── README.md
└── Core/  # 公开入口与核心实现，8 个文件
    ├── JobsOCGraphicCaptchaConfig/
    │   ├── JobsOCGraphicCaptchaConfig.h
    │   └── JobsOCGraphicCaptchaConfig.m
    ├── JobsOCGraphicCaptchaGenerator/
    │   ├── JobsOCGraphicCaptchaGenerator.h
    │   └── JobsOCGraphicCaptchaGenerator.m
    ├── JobsOCGraphicCaptchaView/
        ├── JobsOCGraphicCaptchaView.h
        └── JobsOCGraphicCaptchaView.m
    └── JobsOCGraphicCaptchaView+DSL/
        ├── JobsOCGraphicCaptchaView+DSL.h
        └── JobsOCGraphicCaptchaView+DSL.m
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsOCGraphicCaptchaConfig`：配置验证码长度、字符单元、混合类别数、大小写校验策略、自定义字符池和自定义字符组；内置 `simplifiedChineseConfig`、`traditionalChineseConfig`、`twoMixedConfig`、`threeMixedConfig`、`fourMixedConfig`、`fullMixedConfig`，`chineseConfig` 保持为简繁体合集。
- `JobsOCGraphicCaptchaGenerator`：提供数字、小写英文、大写英文、简体汉字、繁体汉字五个独立字符池，并生成随机文本；单个 / 两两 / 三三 / 四四 / 全部混合分别有 `5 / 10 / 10 / 5 / 1` 种组合，补位字符只从已选类别中产生。
- `JobsOCGraphicCaptchaView`：绘制验证码文本、干扰线和噪点，支持点击刷新和输入校验；随机 HSB 颜色通过 `jobsMakeCor2` + `JobsCorModel` DSL 生成。
- `JobsOCGraphicCaptchaView+DSL`：为自建视图提供 `byFont(...)`，调用方不再直接写 `font =`。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```objc
#if __has_include(<JobsOCGraphicCaptcha/JobsOCGraphicCaptchaHeader.h>)
#import <JobsOCGraphicCaptcha/JobsOCGraphicCaptchaHeader.h>
#else
#import "JobsOCGraphicCaptchaHeader.h"
#endif
```

```objc
JobsOCGraphicCaptchaView *captchaView = JobsOCGraphicCaptchaView.new;
captchaView.byFont(UIFontWeightSemiboldSize(16));
JobsOCGraphicCaptchaConfig *config = JobsOCGraphicCaptchaConfig.fourMixedConfig();
captchaView.config = config;
captchaView.refreshCaptcha();
BOOL passed = captchaView.validateInput(@"A8汉語");
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、依赖关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 系统框架：`Foundation`、`UIKit`、`QuartzCore`
- 本地 Pod：`JobsOCDefs`、`JobsBlock`、`JobsModel`、`JobsModelDSL`

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsOCGraphicCaptcha.podspec
```

```shell
pod install --no-repo-update
```

- 改动 `Core`、podspec、依赖或公开头后，需要重新执行 [**CocoaPods**](https://cocoapods.org/) 集成验证。
- `simplifiedChineseCharacters` 与 `traditionalChineseCharacters` 分别维护常用简体、繁体字符；兼容入口 `chineseCharacters` 和 `JobsOCGraphicCaptchaCharacterUnitChinese` 会合并两者。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把字符配置、验证码生成和图形显示分成三层。Config 决定长度、大小写及字符分组，Generator 生成待验证内容，View 负责展示与刷新，DSL 提供便捷配置。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择字符集与长度 → 生成验证码 → 绘制显示 → 接收输入并按配置比较 → 需要时刷新。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 简体与繁体字符池独立维护，兼容中文入口会合并两者。
- 混合字符组与自定义字符组不等同于简单字符拼接，重建时需明确抽样规则。
- 本地验证码展示不能替代服务端验证与防滥用策略。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Config 与字符单元，再看 Generator，最后连接 View；重建时先保证生成和比较使用同一规则。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsOCGraphicCaptchaConfig/JobsOCGraphicCaptchaConfig.h](<./Core/JobsOCGraphicCaptchaConfig/JobsOCGraphicCaptchaConfig.h>)
- [Core/JobsOCGraphicCaptchaView+DSL/JobsOCGraphicCaptchaView+DSL.h](<./Core/JobsOCGraphicCaptchaView+DSL/JobsOCGraphicCaptchaView+DSL.h>)
- [Core/JobsOCGraphicCaptchaView/JobsOCGraphicCaptchaView.h](<./Core/JobsOCGraphicCaptchaView/JobsOCGraphicCaptchaView.h>)
- [JobsOCGraphicCaptchaHeader.h](<./JobsOCGraphicCaptchaHeader.h>)
- [Core/JobsOCGraphicCaptchaGenerator/JobsOCGraphicCaptchaGenerator.h](<./Core/JobsOCGraphicCaptchaGenerator/JobsOCGraphicCaptchaGenerator.h>)

依赖与编译入口：[JobsOCGraphicCaptcha.podspec](<./JobsOCGraphicCaptcha.podspec>)。其中根级依赖声明包括 `JobsOCDefs`、`JobsBlock`、`JobsModel`、`JobsModelDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">九、目录计数与安装边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

计数递归扫描当前目录内的普通文件，排除 `.DS_Store` / `._*`；源码与头文件计入 `.h`、`.m`、`.mm`、`.c`、`.cc`、`.cpp`、`.hpp`、`.swift`。资源目录中的目录、资源编译结果和文件大小不计入文件数，文件存在不代表必然打包。

| 目录 | 实际文件 | 源码 / 头文件 | 安装边界 |
| --- | --- | --- | --- |
| `Core/` | 8 | 8 | 公共入口与核心实现；公开 / 私有头由 podspec 指定 |
| `Support/`（无目录） | 0 | 0 | 仅供当前 Pod 内部实现，按实际 subspec / private header 映射 |
| `Resource/`（无目录） | 0 | 0 | 非代码资源；按 resources / resource_bundles 和排除规则安装 |
| `Tests/`（无目录） | 0 | 0 | 只由独立测试目标或回归 harness 使用，不进入生产 source_files |

`Core` 的物理目录不等于所有头文件均公开；`Support` 和测试 fixture 不作为 App 或其它 Pod 的稳定消费入口。根聚合头与 `public_header_files` 是外部引用依据。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">十、本轮单元验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前结果：**Debug / Release 单 Pod 编译已完成；本 Pod 无独立 Stability 回归；整体验收记录见根 [JobsOCModules升级实施与编译验证.md](<../../.项目相关报告/JobsOCModules升级实施与编译验证.md>)**。生产源码、测试源码、资源与工程配置的指纹一致且命令真实退出成功，才可复用对应验证记录。

该 Pod 维持既有内核，纳入统一逐 Pod 和主工程编译；没有以新增代码数量作为升级验收依据。

从本 README 所在目录回到工程根目录，再运行该 Pod 的 Debug / Release 单元编译：

```shell
cd ../..
ruby Scripts/ScriptsByPods/自动化测试相关脚本/jobs_pods_stability_verify.rb/jobs_pods_stability_verify.rb \
  --phase pods --pod JobsOCGraphicCaptcha
```

当前没有 `Stability` test_spec；单独 Pod 的编译覆盖不能等同于行为测试通过，集成场景由宿主验收。

运行前应已安装工程依赖；runner 的 `--phase pods` 默认分别编译 Debug / Release，`--phase tests` 默认运行 Debug（JobsOCSnowflake 默认 Debug / Release），并将命令、源码指纹、日志和退出码保存到工程 `work/JobsPodsStability/`。如需固定输出目录，使用 runner 的 `--output`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
