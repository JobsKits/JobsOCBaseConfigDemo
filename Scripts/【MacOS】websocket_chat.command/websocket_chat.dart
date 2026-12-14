import 'dart:async';
import 'dart:convert';
import 'dart:ffi' as ffi;
import 'dart:io';

const defaultPort = 8765;
const earlierChatDigest =
    '5f593ad100f45bb292dfcad23949a9f7043495bb1251730f725bcfdfd899982f';

bool portIsInUse(SocketException error) {
  // dart:io reports the platform's native address-in-use error number.
  final code = error.osError?.errorCode;
  return (Platform.isMacOS && code == 48) ||
      (Platform.isLinux && code == 98) ||
      (Platform.isWindows && code == 10048);
}

String socketErrorDescription(SocketException error) {
  final osError = error.osError;
  return osError == null
      ? error.message
      : '${osError.message}（错误码 ${osError.errorCode}）';
}

Future<List<int>> listenerPIDs(int port) async {
  final result = await Process.run('/usr/sbin/lsof', [
    '-nP',
    '-a',
    '-i4TCP:$port',
    '-sTCP:LISTEN',
    '-Fp',
  ]);
  if (result.exitCode != 0) return [];
  return const LineSplitter()
      .convert(result.stdout as String)
      .where((line) => line.startsWith('p'))
      .map((line) => int.tryParse(line.substring(1)))
      .whereType<int>()
      .toSet()
      .toList();
}

Future<String?> processIdentity(int processID) async {
  final result = await Process.run(
    '/bin/ps',
    [
      '-ww',
      '-p',
      '$processID',
      '-o',
      'uid=',
      '-o',
      'lstart=',
      '-o',
      'command=',
    ],
    environment: {'LC_ALL': 'en_US.UTF-8'},
  );
  return result.exitCode == 0 ? (result.stdout as String).trim() : null;
}

Future<bool> hasDartExecutable(int processID, String executable) async {
  final expected = await File(executable).resolveSymbolicLinks();
  final mappings = await Process.run('/usr/sbin/lsof', [
    '-a',
    '-p',
    '$processID',
    '-d',
    'txt',
    '-Fn',
  ]);
  return mappings.exitCode == 0 &&
      const LineSplitter()
          .convert(mappings.stdout as String)
          .contains('n$expected');
}

Future<bool> isChatProcess(
  int processID,
  String identity,
  String userID,
) async {
  // ps reports UID, English startup date and command on one line.
  final process = RegExp(
    r'^(\d+)\s+\S+\s+\S+\s+\d+\s+\d\d:\d\d:\d\d\s+\d{4}\s+(.+)$',
  ).firstMatch(identity);
  if (process?.group(1) != userID) return false;

  // The launcher execs Dart with the absolute path of the adjacent Dart file.
  final command = RegExp(
    r'^(/[^\n]*?/dart(?:vm)?) (?:--resolved_executable_name=/[^\n]*?/dart --executable_name=/[^\n]*?/dart )?(?:--disable-dart-dev )?(/[^\n]*/websocket_chat\.dart)(?: \d+)?$',
  ).firstMatch(process!.group(2)!);
  if (command == null) return false;

  final source = File(command.group(2)!);
  try {
    if (!await hasDartExecutable(processID, command.group(1)!)) return false;
    final candidate = await source.resolveSymbolicLinks();
    final current = await File(Platform.script.toFilePath())
        .resolveSymbolicLinks();
    if (candidate == current) return true;
    if (!candidate.endsWith(
      '/【MacOS】websocket_chat.command/websocket_chat.dart',
    )) {
      return false;
    }
    final result = await Process.run('/usr/bin/shasum', [
      '-a',
      '256',
      candidate,
      current,
    ]);
    if (result.exitCode != 0) return false;
    final hashes = const LineSplitter()
        .convert(result.stdout as String)
        .map((line) => line.split(' ').first)
        .toList();
    return hashes.length == 2 &&
        (hashes.first == hashes.last || hashes.first == earlierChatDigest);
  } on FileSystemException {
    return false;
  }
}

Future<int?> stopEarlierChat(int port) async {
  final listeners = await listenerPIDs(port);
  if (listeners.length != 1 || listeners.single == pid) return null;
  final earlierPID = listeners.single;
  final user = await Process.run('/usr/bin/id', ['-u']);
  final identity = await processIdentity(earlierPID);
  if (user.exitCode != 0 ||
      identity == null ||
      !await isChatProcess(
        earlierPID,
        identity,
        (user.stdout as String).trim(),
      )) {
    return null;
  }
  final latestListeners = await listenerPIDs(port);
  if (latestListeners.length != 1 ||
      latestListeners.single != earlierPID ||
      await processIdentity(earlierPID) != identity ||
      !Process.killPid(earlierPID, ProcessSignal.sigterm)) {
    return null;
  }
  stdout.writeln('正在结束占用端口 $port 的上一轮互聊（PID $earlierPID）。');
  return earlierPID;
}

Future<bool> processIsRunning(int processID) async {
  final result = await Process.run('/bin/ps', [
    '-p',
    '$processID',
    '-o',
    'stat=',
  ]);
  final state = (result.stdout as String).trim();
  return result.exitCode == 0 && state.isNotEmpty && !state.startsWith('Z');
}

Future<HttpServer?> bindServer(int port) async {
  final int? earlierPID;
  try {
    return await HttpServer.bind(InternetAddress.anyIPv4, port);
  } on SocketException catch (error) {
    if (!portIsInUse(error)) {
      stderr.writeln('无法监听 IPv4 端口 $port：${socketErrorDescription(error)}');
      return null;
    }
    earlierPID = Platform.isMacOS ? await stopEarlierChat(port) : null;
    if (earlierPID == null) {
      stderr.writeln('端口 $port 已被占用，无法确认监听进程属于本互聊工具。');
      stderr.writeln('请在原终端退出服务，或在命令末尾明确指定其他端口。');
      return null;
    }
  }

  final timer = Stopwatch()..start();
  const retryDelay = Duration(milliseconds: 75);
  while (timer.elapsed < const Duration(seconds: 3)) {
    if (await processIsRunning(earlierPID)) {
      await Future<void>.delayed(retryDelay);
      continue;
    }
    try {
      final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
      stdout.writeln('已接管端口 $port。');
      return server;
    } on SocketException catch (error) {
      if (!portIsInUse(error)) {
        stderr.writeln('无法监听 IPv4 端口 $port：${socketErrorDescription(error)}');
        return null;
      }
      await Future<void>.delayed(retryDelay);
    }
  }
  stderr.writeln('端口 $port 的旧实例尚未退出或端口尚未释放，请核对后重试。');
  return null;
}

Future<HttpServer?> openServer(int port) async {
  if (!Platform.isMacOS) return bindServer(port);
  try {
    final result = await Process.run('/usr/bin/getconf', [
      'DARWIN_USER_TEMP_DIR',
    ]);
    final tempDirectory = (result.stdout as String).trim();
    if (result.exitCode != 0 || !tempDirectory.startsWith('/')) {
      stderr.writeln('无法确定当前账户的临时目录，未启动互聊服务。');
      return null;
    }
    // Keep the lock inode so concurrent starts always lock the same file.
    final lock = await File('$tempDirectory/jobs-websocket-chat-$port.lock')
        .open(mode: FileMode.append);
    try {
      await lock.lock(FileLock.blockingExclusive);
      return await bindServer(port);
    } finally {
      await lock.close();
    }
  } on IOException catch (error) {
    stderr.writeln('无法完成端口 $port 启动检查：$error');
    return null;
  }
}

Future<void> main(List<String> args) async {
  const usage = '用法：dart websocket_chat.dart [端口 1–65535]';
  if (args.length == 1 && (args.first == '--help' || args.first == '-h')) {
    stdout.writeln(usage);
    return;
  }
  final port = args.isEmpty ? defaultPort : int.tryParse(args.first);
  if (args.length > 1 || port == null || port < 1 || port > 65535) {
    stderr.writeln(usage);
    exitCode = 64;
    return;
  }

  final server = await openServer(port);
  if (server == null) {
    exitCode = 1;
    return;
  }

  stdout.writeln('WebSocket 已监听 IPv4 端口 ${server.port}。');
  try {
    final interfaces = await NetworkInterface.list(
      type: InternetAddressType.IPv4,
    );
    if (interfaces.isEmpty) {
      stdout.writeln('未检测到局域网 IPv4 地址，请检查电脑的 Wi-Fi 连接。');
    }
    for (final interface in interfaces) {
      for (final address in interface.addresses) {
        stdout.writeln(
          '手机连接地址（${interface.name}）：ws://${address.address}:${server.port}',
        );
      }
    }
  } on SocketException {
    stdout.writeln('请在系统设置里查看 Wi-Fi 的 IP 地址。');
  }
  const terminalNotice = '关闭此运行终端，服务将结束';
  final environment = Platform.environment;
  final terminal = environment['TERM'] ?? '';
  final showColor =
      stdout.hasTerminal &&
      terminal.isNotEmpty &&
      terminal != 'dumb' &&
      !environment.containsKey('NO_COLOR') &&
      environment['PLAIN_OUTPUT'] != '1';
  stdout.writeln(
    showColor ? '\x1b[1;31m$terminalNotice\x1b[0m' : terminalNotice,
  );
  stdout.writeln('输入一行文字后回车发送，按 Ctrl+C 结束。');

  final clients = <WebSocket>{};
  var stopping = false;
  Timer? parentWatch;

  Future<void> stop(int status) async {
    if (stopping) {
      return;
    }
    stopping = true;
    parentWatch?.cancel();
    try {
      await Future.wait([
        server.close(force: true),
        for (final client in clients.toList())
          client.close(WebSocketStatus.goingAway),
      ]).timeout(const Duration(seconds: 1));
    } finally {
      // 不让未回应关闭帧的客户端拖住终端退出。
      exit(status);
    }
  }

  void watchStopSignal(ProcessSignal signal) {
    signal.watch().listen((_) => unawaited(stop(128 + signal.signalNumber)));
  }

  watchStopSignal(ProcessSignal.sigint);
  if (!Platform.isWindows) {
    watchStopSignal(ProcessSignal.sighup);
    watchStopSignal(ProcessSignal.sigterm);
  }
  final launcherParent = int.tryParse(
    Platform.environment['JOBS_WEBSOCKET_PARENT_PID'] ?? '',
  );
  if (Platform.isMacOS && launcherParent != null && launcherParent > 1) {
    final getParentPID = ffi.DynamicLibrary.process()
        .lookupFunction<ffi.Int32 Function(), int Function()>('getppid');
    parentWatch = Timer.periodic(const Duration(seconds: 1), (_) {
      if (getParentPID() != launcherParent) {
        unawaited(stop(129));
      }
    });
  }

  // 让手机消息只能作为文本显示，避免控制终端。
  final controlCharacters = RegExp(r'[\x00-\x1f\x7f-\x9f]');
  server.listen((request) async {
    if (!WebSocketTransformer.isUpgradeRequest(request)) {
      request.response.statusCode = HttpStatus.badRequest;
      request.response.write('WebSocket upgrade required.');
      await request.response.close();
      return;
    }

    final address = request.connectionInfo?.remoteAddress.address ?? '手机';
    final WebSocket client;
    try {
      client = await WebSocketTransformer.upgrade(request);
    } on IOException catch (error) {
      stderr.writeln('连接失败（$address）：${error.toString()}');
      return;
    }

    if (stopping) {
      await client.close(WebSocketStatus.goingAway);
      return;
    }
    clients.add(client);
    stdout.writeln('已连接：$address');
    client.listen(
      (message) {
        if (!stopping && message is String) {
          stdout.writeln('[手机] ${message.replaceAll(controlCharacters, '')}');
        }
      },
      onDone: () {
        clients.remove(client);
        if (!stopping) {
          stdout.writeln('已断开：$address');
        }
      },
      onError: (Object error) {
        if (!stopping) {
          stderr.writeln('连接错误（$address）：$error');
        }
      },
    );
  });

  stdin
      .transform(const Utf8Decoder(allowMalformed: true))
      .transform(const LineSplitter())
      .listen(
        (line) {
          if (stopping || line.trim().isEmpty) {
            return;
          }
          final connectedClients = clients.where(
            (client) => client.readyState == WebSocket.open,
          );
          if (connectedClients.isEmpty) {
            stdout.writeln('等待手机连接后再发送。');
            return;
          }
          for (final client in connectedClients) {
            client.add(line);
          }
        },
        onDone: () => unawaited(stop(0)),
        onError: (Object _) => unawaited(stop(0)),
        cancelOnError: true,
      );
}
