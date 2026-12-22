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

> 当前总行数：11（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

`JobsOCVoicePlayback` 提供语音波形、会话播放控制条和系统麦克风录音。宿主在 UIKit 主线程调用，并负责媒体权限与临时录音生命周期。音频会话与引擎启动在后台串行处理。

## 一、<span id="voice-playback-usage">接入与操作</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 引入 `JobsOCVoicePlayback.h`。将 `JobsOCVoicePlaybackBar` 约束到导航栏下方。初始隐藏，传给 `playLocalAudio:title:error:` 已获权的本地音频。
- 点击倍速调用 `cycleRate`，按 1×、2×、3×、5× 循环。`seekToPosition:` 按原音频时刻定位，暂停时保持暂停。使用 AVAudioEngine 与 AVAudioUnitTimePitch 分离速度和音高。同步校验通过后异步准备音频，异步失败通过 `onError` 回调。`stop` 和系统中断均释放播放。
- `samplesForLocalAudio:` 从本地音频提取波形。`JobsOCVoiceWaveformView.onSeek` 提供预览、确认和取消状态。拖动与辅助功能调位共用此入口。`onUpdate` 回传播放位置、总时长与状态。
- `startRecordingToURL:completion:` 请求麦克风权限并写入宿主指定的空临时路径。`finishRecordingPreservingFile:` 停止录音，完成且有效时交还文件。宿主须在删除语音与离页时回收已交接的文件。
- 示例和验收见[语音消息与倍速播放需求](../../项目相关报告.md/语音消息与倍速播放需求.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
