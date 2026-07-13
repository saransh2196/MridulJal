import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

/// Base URL for the AdonisJS API. The Android emulator can't reach the host
/// machine via `localhost` — it must use the special `10.0.2.2` alias.
String get apiBaseUrl {
  if (kIsWeb) return 'http://localhost:3333/api/v1';
  if (Platform.isAndroid) return 'http://10.0.2.2:3333/api/v1';
  return 'http://localhost:3333/api/v1';
}
