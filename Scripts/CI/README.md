# Objective-C CI 脚本

![Jobs出品，必属精品](https://picsum.photos/1500/400)

## 🔥 <span id="前言">前言</span>

> 当前总行数：6（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## 一、协议图生成

[协议图生成脚本](./generate_objc_protocol_graph.rb)读取 Objective-C 头文件并生成 Mermaid 图。由[协议图工作流](../../.github/workflows/generate_oc_protocol_graph.yml)调用，执行依赖 Ruby。

在工程根目录运行。

```shell
ruby Scripts/CI/generate_objc_protocol_graph.rb \
  Libs/JobsOCBaseCustomizeUIKitCore/BaseProtocol /tmp/JobsOCProtocolGraph.mmd
```
