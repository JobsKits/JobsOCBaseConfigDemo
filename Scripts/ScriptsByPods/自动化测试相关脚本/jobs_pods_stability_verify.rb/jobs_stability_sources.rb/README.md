# `jobs_stability_sources.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、用途与依赖](#jobs-toc-heading-2)
- [二、运行与验证](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

共享源码枚举，区分原始输入与构建时重建的环境图标，供 runner 和结果回填使用。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 脚本使用 [**Ruby**](https://www.ruby-lang.org) 标准库，在 [**MacOS**](https://www.apple.com/macos/) 上运行时也保留原文件名。
- 由上一级验收 runner 和结果回填脚本加载 `JobsStabilitySources`，枚举源码并计算验收指纹；没有独立业务命令行入口。
- 源码目录从调用方传入的工程根目录解析。
- [JobsMobileDB 数据库包](../../../../../JobsOCModules/JobsMobileDB@Pods/Frameworks/JobsMobileDBCore.xcframework/)的 `Info.plist` 和真机、模拟器两个切片的静态库、公开头、模块映射均参与指纹计算。任一文件变化或缺失后，旧验收结果失效。[隔离回归](../Tests/source_fingerprint_regression.rb/README.md)逐项核对这 7 个输入。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行：

```shell
ruby -c './jobs_stability_sources.rb'
```

本目录与脚本同名并保留 `.rb` 后缀。复制时保留所属工具的完整目录及相对依赖；本说明不替代上级工具对输入、输出和副作用的约定。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
