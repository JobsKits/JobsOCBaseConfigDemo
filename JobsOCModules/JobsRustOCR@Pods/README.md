# JobsRustOCR Apple 桥接层

![Language Rust](https://img.shields.io/badge/language-Rust-0f766e) ![Type OCR SDK](https://img.shields.io/badge/type-OCR%20SDK-475569)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、公开接口](#api)
- [二、构建与资源](#packaging)
- [三、线程、取消与像素边界](#lifecycle)
- [四、当前验证](#validation)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：72（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**离线图片文字识别**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsRustOCR/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

将图片交给本地 Rust 和 ONNX Runtime 推理，返回文字、行坐标及版面数据。

**适用环境**　`JobsRustOCR 0.1.0` · `iOS 15.1 及以上`　[JobsRustOCR.podspec](./JobsRustOCR.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsRustOCR', :path => './JobsOCModules/JobsRustOCR@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsRustOCR
```

**调用示例**　imageData 为不超过 64 MiB 的图片数据。源码接入先按本包 Scripts 说明构建 Rust 核心，并检查模型资源。

```objc
#import <JobsRustOCR/JobsRustOCR.h>

[JobsRustOCR recognizeImageData:imageData completion:^(NSDictionary *result, NSError *error) {
    if (error) {
        NSLog(@"%@", error.localizedDescription);
        return;
    }
    NSLog(@"返回 %lu 个结果字段", (unsigned long)result.count);
}];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsRustOCR"]
  P --> A["JobsRustOCR"]
  A --> B["Rust 离线推理"]
```

**关键流程图**

```mermaid
flowchart LR
  A["图片编码数据"] --> B["JobsRustOCR"] --> C["Rust 离线推理"] --> D["主队列返回字典或错误"]
```

**数据库与版本**　从随包资源读取离线模型和样本，识别结果是否落盘由宿主决定，不独立建业务库。

**工程评分 · 接入就绪度 70/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsRustOCR.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsRustOCR.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsRustOCR@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

为 iOS 与 MacOS 提供同一套 [**Rust**](https://www.rust-lang.org/) OCR 核心的薄桥接。核心流程灵感与模型来自 [**Indra OCR**](https://github.com/datalab-to/indra)，推理由 [**ONNX Runtime**](https://onnxruntime.ai/) 的 C API 执行。运行时不调用系统文字识别或远程服务。

## 一、<span id="api">公开接口</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| Objective-C | Swift | 行为 |
| --- | --- | --- |
| `+coreVersion` | `coreVersion()` | 返回实际 Rust 核心版本 |
| `+sampleImage` | `sampleImage()` | 从资源包读取样本；缺失返回 nil |
| `+imageFromData:` | `image(from:)` | ImageIO 解码并处理 EXIF 方向，最长边2400 |
| `+recognizeImage:completion:` | `recognize(image:completion:)` | UIImage／NSImage 进入同一 RGBA 与推理流程 |
| `+recognizeImageData:completion:` | `recognize(data:completion:)` | 后台解码编码图片，拒绝空数据或超过64 MiB输入 |
| `+cancel` | `cancel()` | 合作取消正在运行及排队请求；回调返回取消错误 |

完成回调总在主队列；成功返回核心 JSON 对应的字典，包含文字、行坐标、置信度、版面、Markdown、耗时及引擎版本。失败返回 `com.jobs.ocr` 域 NSError，不生成替代识别结果。

## 二、<span id="packaging">构建与资源</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

本 SDK 自建核心按源码交付：[Rust源码与测试](./Source/JobsOCR/README.md)、[本地编译入口与依赖](./Scripts/README.md)。首次使用和每次修改源码后，先执行 `/bin/zsh ./Scripts/BuildRustOCR.command --yes`，再安装 Pod／构建宿主；自建 `.a` 和生成缓存不入仓。`PackageManifest.plist` 标明源码交付，生成摘要由构建器单独记录。下方旧预编译验收只对应其当时构建，不替代本批源码构建结果。

- 源目录维护桥接源码和 podspec；交付包另含 `Frameworks/JobsOCRCore.xcframework`，由同一 Rust 静态库与 ORT 静态库组成，框架由核心构建步骤产生。
- `Resource/JobsRustOCRResources.bundle/Models` 必须至少有 `meta.json`、`det.onnx`、`rec.onnx`；正式完整语言包与逐文件哈希由核心工程的模型清单维护。
- 从 Swift Package Manager 接入时，优先在模块 bundle 中查找内嵌的 `JobsRustOCRResources.bundle`。类所在 bundle 和 App 主 bundle 继续作为资源查找入口，图片与模型均在本地读取。
- `sample.png` 取自 Indra 指定的韩文扫描样本，原数据集为 FinePDFs、许可 ODC-BY 1.0；准确来源与许可说明见包内 `SAMPLE-SOURCE.txt`。模型许可不由本桥接层代码许可替代。
- ORT Apple 配对包为1.24.2，官方最低要求 iOS15.1／MacOS14.0，使用 C API17。链接 `c++`，并依平台链接 UIKit／AppKit、ImageIO、CoreGraphics。CocoaPods 弱链接 CoreML，iOS SwiftPM 产品在最低支持版本 iOS15.1 上直接链接 CoreML。
- 本地 Pod 以 `JobsRustOCR.podspec` 装配。直接集成主工程时，源码、私有头、静态框架、资源 bundle 与链接选项必须同时加入；仅复制公开头不能执行 OCR。
- 采用 Swift Package Manager 时，将本目录作为本地包引入并链接 `JobsRustOCR` 产品。仍先执行本页顶部的 Rust 核心构建步骤，生成清单引用的本地 XCFramework。
- 自有源包使用真实根级 `Core/`、`Support/`、`Resource/`；公开类位于 `Core/JobsRustOCR`，私有头由 `JobsPodspecKitForJobsRustOCR` 映射 `Support/JobsRustOCRPrivate`，资源 bundle 整包复制。
- 资源 bundle 的 `ThirdPartyLicenses/` 同时携带代码 LICENSE／NOTICE、模型、ORT 和 Rust 传递依赖原始许可，保证 Pod 或主工程直接集成的最终 App 也带有原许可。

## 三、<span id="lifecycle">线程、取消与像素边界</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 单一后台串行队列复用核心引擎；从 UIKit 传入图片时，调用方应保持图片内容不变。编码数据跨队列前复制为快照。
- 通过白色底板将图片转为 RGBA8，最长边2400，行跨度为宽度乘4；单个标准化像素缓冲最多约23 MB，不代表整个模型推理的峰值内存。
- UIImage 的八种方向由 UIKit 绘制校正；文件 EXIF 方向由 ImageIO 缩略解码校正。输出尺寸与坐标属于标准化图像，不直接表示原始相机像素坐标。
- 取消是合作式，不强杀推理线程；排队请求和已产生但尚未送达主线程的旧结果均检查取消代际。宿主页面仍应按自己的请求代际隔离界面状态。
- Rust 所有的 JSON 字符串由 `@finally` 精确释放一次。缺少模型、运行时不匹配、图片读取失败及核心错误均返回 NSError。

## 四、<span id="validation">当前验证</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在隔离副本中，使用 SwiftPM 打包并完成 iOS 模拟器编译，产物包含模型和样本。复用同一桥接源码的 macOS SwiftPM 验证程序识别包内样本并输出 35 行。

MacOS14 与 arm64 iOS15.1 模拟器目标的实际 Clang Objective-C++ 语法检查通过；原生像素 probe 已验证行字节与 EXIF6 方向处理。最终共享 SDK 已在 MacOS Demo、Swift UIKit 与 SwiftUI 的 arm64 iOS 模拟器宿主完成真实样本识别，均输出35行；这是指定韩文样本的连通性与行为证据，不是全语言精度评估。

iOS 真机、x86_64 运行、其它方向／极端图片、取消竞争以及各宿主完整十语／三主题交互仍需分别验收。本接口处理单张图片，多页文档由宿主逐页组织。

`Stability` 测试入口为 `JobsRustOCR-Unit-Stability`。在工作区选择该 scheme 后运行 Test。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
