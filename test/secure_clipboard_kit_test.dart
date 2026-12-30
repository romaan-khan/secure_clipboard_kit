import 'package:flutter_test/flutter_test.dart';
import 'package:secure_clipboard_kit/secure_clipboard_kit.dart';

class Fake implements ClipboardBackend {
  String? value;
  @override
  Future<void> setText(String t) async => value = t;
  @override
  Future<String?> getText() async => value;
}

void main() {
  test('auto-clears own value only', () async {
    final fake = Fake();
    final clip = SecureClipboard(
      backend: fake,
      clearAfter: const Duration(milliseconds: 30),
    );
    await clip.copy('123456');
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(fake.value, '');
    await clip.copy('secret');
    fake.value = 'user copied this later';
    await Future<void>.delayed(const Duration(milliseconds: 60));
    expect(fake.value, 'user copied this later');
    clip.dispose();
  });
}
