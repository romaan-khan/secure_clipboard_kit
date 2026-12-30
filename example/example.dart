import 'package:flutter/material.dart';
import 'package:secure_clipboard_kit/secure_clipboard_kit.dart';

void main() => runApp(
      MaterialApp(
        home: Scaffold(
          body: ElevatedButton(
            onPressed: () => SecureClipboard().copy('123456'),
            child: const Text('Copy OTP'),
          ),
        ),
      ),
    );
