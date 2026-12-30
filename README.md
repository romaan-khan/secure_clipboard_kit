# secure_clipboard_kit

Copy sensitive text in Flutter with automatic clipboard clearing after a timeout, only if the clipboard still holds your value.

## Install

```yaml
dependencies:
  secure_clipboard_kit: ^0.1.0
```

## Usage

```dart
await SecureClipboard(clearAfter: Duration(seconds: 30)).copy(otp);
```

## License

MIT © Romaan Ahmad Khan
