import 'dart:io';
import 'dart:convert';
import 'dart:async';
import 'chat_server.dart';
void main() {
  int clientCount = 0;
  late StreamSubscription sub;

  startServer();
  sub = stdin
      .transform(utf8.decoder)
      .transform(const LineSplitter())
      .listen((input) async {
    if (clientCount >= 3) return;

    clientCount++;
    print('Starting client $clientCount');

    await Process.start('cmd', [
      '/c',
      'start',
      'cmd',
      '/k',
      'dart bin/client.dart'
    ]);

    if (clientCount == 3) {
      print('Max clients reached. Stopping input...');

      await sub.cancel();   // stop taking input
      // exit(0);              // 🔥 kill program
    }
  });

  print('Press Enter to spawn clients...');
}