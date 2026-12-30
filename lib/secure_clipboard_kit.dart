/// Clipboard that clears itself after copying sensitive text.
library;

import 'dart:async';

import 'package:flutter/services.dart';

abstract interface class ClipboardBackend {
  Future<void> setText(String text);
  Future<String?> getText();
}

class FlutterClipboardBackend implements ClipboardBackend {
  @override
  Future<void> setText(String text) =>
      Clipboard.setData(ClipboardData(text: text));
  @override
  Future<String?> getText() async =>
      (await Clipboard.getData(Clipboard.kTextPlain))?.text;
}

/// Copies [text] and clears it after [clearAfter] — but only if the
/// clipboard still contains that exact value, so we never erase
/// something the user copied afterwards.
class SecureClipboard {
  SecureClipboard({
    ClipboardBackend? backend,
    this.clearAfter = const Duration(seconds: 30),
  }) : backend = backend ?? FlutterClipboardBackend();
  final ClipboardBackend backend;
  final Duration clearAfter;
  Timer? _timer;
  bool get pendingClear => _timer?.isActive ?? false;

  Future<void> copy(String text) async {
    _timer?.cancel();
    await backend.setText(text);
    _timer = Timer(clearAfter, () async {
      if (await backend.getText() == text) await backend.setText('');
    });
  }

  Future<void> clearNow() async {
    _timer?.cancel();
    await backend.setText('');
  }

  void dispose() => _timer?.cancel();
}
