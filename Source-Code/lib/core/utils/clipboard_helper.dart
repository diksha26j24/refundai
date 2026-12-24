import 'package:flutter/services.dart';

/// Copies text to the clipboard with graceful failure handling.
Future<bool> copyTextToClipboard(String text) async {
  try {
    await Clipboard.setData(ClipboardData(text: text));
    return true;
  } catch (_) {
    return false;
  }
}
