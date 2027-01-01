# <span id="前言">JobsAvatarInitials</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、头像文字和底色](#behavior)
- [二、工程接入](#integration)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：42（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**昵称首字符头像**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsAvatarInitials/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

从昵称提取完整字符和稳定配色，为未上传照片的用户生成文字头像。

**适用环境**　`JobsAvatarInitials 0.1.0` · `iOS 12.0 及以上`　[JobsAvatarInitials.podspec](./JobsAvatarInitials.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAvatarInitials', :path => './JobsOCModules/JobsAvatarInitials@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsAvatarInitials
```

**调用示例**　label 是承载头像的 UILabel。空昵称显示井号，组合表情保持完整，圆角与字号由宿主设置。

```objc
#import <JobsAvatarInitials/JobsAvatarInitials.h>

NSString *name = @"林溪";
label.text = [JobsAvatarInitials textForName:name];
label.backgroundColor = [JobsAvatarInitials backgroundColorForName:name];
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAvatarInitials"]
  P --> A["JobsAvatarInitials"]
  A --> B["字符分段与归一化散列"]
```

**关键流程图**

```mermaid
flowchart LR
  A["用户昵称"] --> B["JobsAvatarInitials"] --> C["字符分段与归一化散列"] --> D["头像文字和底色"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAvatarInitials.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsAvatarInitials.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsAvatarInitials@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

## 一、<span id="behavior">头像文字和底色</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

去掉昵称首尾空白后，取第一个完整字符。英文字母显示大写，保留汉字、数字、旗帜和组合 Emoji。大写转换会产生多个字符时显示原字符。空昵称显示 `#`。

先对完整昵称做 Unicode NFKC 归一化，再以 `en_US_POSIX` 转小写，对 UTF-8 字节计算 32 位 FNV-1a。哈希映射到十种固定底色，空昵称取第十色。调用方可显示白字，并按界面配置头像尺寸与圆角。

## 二、<span id="integration">工程接入</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在宿主 `Podfile.deps` 声明 `pod 'JobsAvatarInitials', :path => './JobsOCModules/JobsAvatarInitials@Pods', :testspecs => ['Stability']`。导入 `<JobsAvatarInitials/JobsAvatarInitials.h>` 后，使用 `textForName:` 和 `backgroundColorForName:`。

安装依赖后，运行 `JobsAvatarInitials-Unit-Stability` XCTest target。 [测试源码](./Tests/JobsAvatarInitialsTests.m)

<a id="🔚" href="#前言">返回首页</a>
