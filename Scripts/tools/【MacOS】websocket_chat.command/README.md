# WebSocket 局域网终端

![Jobs 出品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、启动](#jobs-toc-heading-2)
- [二、手机和终端互发消息](#jobs-toc-heading-3)
- [三、体检与移植](#jobs-toc-heading-4)

</details>
<!-- jobs-toc:end -->

## 🔥 <span id="前言">前言</span>

> 当前总行数：15（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、启动</span><!-- jobs-toc:heading-end -->

在 Finder 双击 `【MacOS】websocket_chat.command`。从本工程根目录也可以运行以下命令。

```sh
"./Scripts/tools/【MacOS】websocket_chat.command/【MacOS】websocket_chat.command"
```

按回车后，脚本通过运行版本命令检查已有的 Dart SDK。找不到可用 SDK 时，输入大写 `YES` 才会下载并校验官方稳定版独立 SDK，安装到 `~/Library/Application Support/JobsWebSocketChat/SDKs/`。仅中国大陆出口优先使用 CFUG 归档，版本和 SHA-256 来自官方。境外和地区未知时只在官方地址间重试，连续 20 秒低于 64 KiB/s 时尝试备用线路。直接回车可取消。该目录中的健康 SDK 可被其他工程的联调工具复用。[Dart SDK 下载说明](https://dart.dev/get-dart/archive)

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、手机和终端互发消息</span><!-- jobs-toc:heading-end -->

- 让 iPhone 和 Mac 连入可互访的同一 Wi‑Fi。确认终端打印的地址为 `ws://192.168.1.15:8765`，在「功能实验室 → 数据、网络与文本 → WebSocket 双向通信」直接点「连接」。本 Demo 固定使用上述地址。首次出现 iOS 的本地网络权限提示时点「允许」。
- 等待手机显示「已连接」，输入文字后点「发送」，Mac 终端应显示收到的内容。再在 Mac 终端输入一行并回车，手机操作日志应显示收到的内容。
- 手机点「断开」结束当前连接。关闭运行终端或按 `Ctrl+C`，服务随即结束。

默认监听 `8765`。在 macOS 上，新实例会结束同一端口上归属可核实的本工具旧实例，待端口释放后使用原端口启动。若无法核实占用进程的归属，终端会报告冲突并退出。使用可配置地址的其他客户端时，可在命令末尾传入其他端口，例如 `8766`。

```sh
"./Scripts/tools/【MacOS】websocket_chat.command/【MacOS】websocket_chat.command" 8766
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、体检与移植</span><!-- jobs-toc:heading-end -->

只检查 Dart 是否可用时，使用 `--check`。

```sh
"./Scripts/tools/【MacOS】websocket_chat.command/【MacOS】websocket_chat.command" --check
```

独立克隆工程时保留工具目录结构，启动器会按自身位置寻找相邻的 `websocket_chat.dart`。其他平台已有 Dart SDK 时，可在工具目录运行 `dart websocket_chat.dart`。

若手机连不上，先核对终端本次打印的 IP 和端口，以及手机的本地网络授权。可在同一部 iPhone 的 Safari 打开 `http://192.168.1.15:8765/`。看到 `WebSocket upgrade required.` 时，表示手机已能访问 Mac 端口，接下来回到 Demo 验证 WebSocket 握手。macOS 防火墙提示允许 Dart 接收入站连接时，按需允许。工具使用明文 `ws://`，用于可信局域网内的临时联调。[Apple 本地网络权限说明](https://developer.apple.com/documentation/technotes/tn3179-understanding-local-network-privacy)
