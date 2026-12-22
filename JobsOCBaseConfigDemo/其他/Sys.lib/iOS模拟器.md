# 📱iOS模拟器

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

## 🔥 <span id="前言">前言</span>

> 当前总行数：10（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

这里记录旧版 iOS 模拟器配件的获取方式和终端下载命令。

## 一、<span id="simulator-download">模拟器配件与下载命令</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

* [**📱iOS模拟器（过期）配件下载**](https://github.com/JobsKits/Xcode_Sys_lib)

  ```shell
  git clone https://github.com/JobsKits/Xcode_Sys_lib.git
  ```

* **iOS模拟器下载**@终端

  ```shell
  rm -rf ~/Library/Caches/com.apple.dt.Xcode
  rm -rf ~/Library/Developer/CoreSimulator/Caches
  
  xcodebuild -downloadPlatform iOS --verbose
  ```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>