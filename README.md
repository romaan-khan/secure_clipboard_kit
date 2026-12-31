# secure_clipboard_kit

[![pub package](https://img.shields.io/pub/v/secure_clipboard_kit.svg)](https://pub.dev/packages/secure_clipboard_kit) [![pub points](https://img.shields.io/pub/points/secure_clipboard_kit)](https://pub.dev/packages/secure_clipboard_kit/score) [![likes](https://img.shields.io/pub/likes/secure_clipboard_kit)](https://pub.dev/packages/secure_clipboard_kit)

**Copy secrets that erase themselves — safely.**

## Why

Users copy OTPs, account numbers and passwords. That text then sits on the clipboard forever, readable by other apps and synced to other devices. Naively clearing after a delay erases whatever the user copied next.

## Features

- Auto-clears after a timeout (default 30s)
- **Only** clears if the clipboard still holds your exact value — never erases the user's next copy
- New copy cancels the previous pending clear
- `clearNow()` and `dispose()` for explicit control
- Injectable backend for testing
- Zero dependencies beyond Flutter

## Installation

```yaml
dependencies:
  secure_clipboard_kit: ^0.1.1
```

```bash
flutter pub add secure_clipboard_kit
```

## Usage

```dart
import 'package:secure_clipboard_kit/secure_clipboard_kit.dart';

final clipboard = SecureClipboard(
  clearAfter: const Duration(seconds: 30),
);

await clipboard.copy(otpCode); // gone in 30s, unless user copies something else
print(clipboard.pendingClear); // true

await clipboard.clearNow();    // clear immediately
clipboard.dispose();           // cancel pending clear on screen exit
```

## API

| API | Description |
| --- | --- |
| `SecureClipboard` | `clearAfter` (30s), optional `backend`; `copy(text)`, `clearNow()`, `dispose()`, `pendingClear` |
| `ClipboardBackend` | Interface: `setText`, `getText` — fake it in tests |
| `FlutterClipboardBackend` | Default backend using Flutter's `Clipboard` service |

## How it works

Copying schedules a timer. When it fires, the clipboard is read back and cleared only on an exact match with the copied value. That single check is the difference between a security feature and an annoyance that deletes the user's next copy.

## Example

See [`example/example.dart`](example/example.dart) for a runnable minimal example.

## Contributing

Issues and pull requests are welcome on [GitHub](https://github.com/romaan-khan/secure_clipboard_kit).

## License

MIT © Romaan Ahmad Khan
