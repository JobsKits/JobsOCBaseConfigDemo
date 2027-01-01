# JobsOCVoicePlayback

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、接入与操作](#voice-playback-usage)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：47（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**语音波形与倍速播放**　[组件官网](https://jobskits.github.io/JobsOCBaseConfigDemo/byPods/JobsOCModules/JobsOCVoicePlayback/) · [本地官网](./.官网/index.html) · [AI 维护规约](./AGENTS.md)

为会话页面提供本地语音播放、波形定位与倍速控制，并支持麦克风录音。

**适用环境**　`JobsOCVoicePlayback 1.0.0` · `iOS 16.6 及以上`　[JobsOCVoicePlayback.podspec](./JobsOCVoicePlayback.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsBaseUI](../JobsBaseUI@Pods/.官网/index.html)、[JobsMakes](../JobsMakes@Pods/.官网/index.html)、[Masonry](https://github.com/SnapKit/Masonry)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsOCVoicePlayback', :path => './JobsOCModules/JobsOCVoicePlayback@Pods'
```

**Swift Package Manager**　[Package.swift](./Package.swift) · 按本地包路径添加组件，保留仓库中的相对依赖。请勿在同一目标重复引入同名 Pod。

[**Bazel**](https://bazel.build/)　在 OC byPods 工程根目录运行。首次构建先执行 `./bazelw run //:install_ocr`，再执行 `./bazelw run //:prepare`。

```shell
./bazelw build //JobsOCModules:JobsOCVoicePlayback
```

**调用示例**　bar 是已布局的 JobsOCVoicePlaybackBar，fileURL 为可读的本地音频。主线程发起播放，异步错误通过 onError 处理。

```objc
#import <JobsOCVoicePlayback/JobsOCVoicePlayback.h>

NSError *error = nil;
BOOL accepted = [bar playLocalAudio:fileURL title:@"语音消息" error:&error];
if (!accepted) {
    NSLog(@"%@", error.localizedDescription);
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsOCVoicePlayback"]
  P --> A["JobsOCVoicePlaybackBar"]
  A --> B["准备引擎并调整速度"]
  P -.-> D["JobsBaseUI · JobsMakes 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["本地音频文件"] --> B["JobsOCVoicePlaybackBar"] --> C["准备引擎并调整速度"] --> D["更新波形与进度"]
```

**数据库与版本**　语音条读取本地音频，录制时使用文件 URL 并清理自身管理的录音文件，不独立建业务库。

**工程评分 · 接入就绪度 65/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [历史验证记录，不计入本次评分](./.官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsOCVoicePlayback.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsOCVoicePlayback.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsOCModules/JobsOCVoicePlayback@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 验证记录 | 0 / 30 | 当前版本没有匹配的运行证据。 **源码、清单或测试有变化，请重新验证。** |
<!-- /component-guide -->

`JobsOCVoicePlayback` 提供语音波形、会话播放控制条和系统麦克风录音。宿主在 UIKit 主线程调用，并负责媒体权限与临时录音生命周期。音频会话与引擎启动在后台串行处理。

## 一、<span id="voice-playback-usage">接入与操作</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 引入 `JobsOCVoicePlayback.h`。将 `JobsOCVoicePlaybackBar` 约束到导航栏下方。初始隐藏，传给 `playLocalAudio:title:error:` 已获权的本地音频。
- 点击倍速调用 `cycleRate`，按 1×、2×、3×、5× 循环。`seekToPosition:` 按原音频时刻定位，暂停时保持暂停。使用 AVAudioEngine 与 AVAudioUnitTimePitch 分离速度和音高。同步校验通过后异步准备音频，异步失败通过 `onError` 回调。`stop` 和系统中断均释放播放。
- `samplesForLocalAudio:` 从本地音频提取波形。`JobsOCVoiceWaveformView.onSeek` 提供预览、确认和取消状态。拖动与辅助功能调位共用此入口。`onUpdate` 回传播放位置、总时长与状态。
- `startRecordingToURL:completion:` 请求麦克风权限并写入宿主指定的空临时路径。`finishRecordingPreservingFile:` 停止录音，完成且有效时交还文件。宿主须在删除语音与离页时回收已交接的文件。
- 示例和验收见[语音消息与倍速播放需求](../../.项目相关报告/语音消息与倍速播放需求.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
