import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Minimal local file logger. Nothing is ever sent off the device; the log
/// can be viewed and shared by the user from Settings → About.
class AppLogger {
  AppLogger._(this._file);

  static AppLogger? _instance;

  static AppLogger? get instance => _instance;

  final File _file;
  static const int _maxBytes = 256 * 1024;

  File get file => _file;

  static Future<AppLogger> init(Directory dir) async {
    final logDir = Directory('${dir.path}/logs');
    if (!logDir.existsSync()) logDir.createSync(recursive: true);
    return _instance = AppLogger._(File('${logDir.path}/app.log'));
  }

  void info(String message) => _write('INFO', message);

  void error(Object error, [StackTrace? stack, String? context]) => _write(
    'ERROR',
    '${context == null ? '' : '$context: '}$error\n${stack ?? ''}',
  );

  void _write(String level, String message) {
    final line = '${DateTime.now().toIso8601String()} [$level] $message\n';
    if (kDebugMode) debugPrint(line.trimRight());
    try {
      if (_file.existsSync() && _file.lengthSync() > _maxBytes) {
        final old = File('${_file.path}.1');
        if (old.existsSync()) old.deleteSync();
        _file.renameSync(old.path);
      }
      _file.writeAsStringSync(line, mode: FileMode.append, flush: true);
    } on FileSystemException {
      // Logging must never crash the app.
    }
  }

  Future<String> read() async {
    if (!_file.existsSync()) return '';
    return await _file.readAsString();
  }

  Future<void> clear() async {
    if (_file.existsSync()) await _file.writeAsString('');
  }
}
