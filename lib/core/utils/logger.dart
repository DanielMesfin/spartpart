import 'dart:developer' as developer;

class Logger {
  static void d(String message, {String? tag}) {
    developer.log(
      message,
      name: tag ?? 'SparePart',
      level: 0,
      time: DateTime.now(),
    );
  }

  static void i(String message, {String? tag}) {
    developer.log(
      message,
      name: tag ?? 'SparePart',
      level: 1,
      time: DateTime.now(),
    );
  }

  static void w(String message, {String? tag, dynamic error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: tag ?? 'SparePart',
      level: 2,
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void e(
    String message, {
    String? tag,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: tag ?? 'SparePart',
      level: 3,
      time: DateTime.now(),
      error: error,
      stackTrace: stackTrace,
    );
  }
}
