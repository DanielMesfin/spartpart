import 'dart:developer' as developer;

class LoggerService {
  static void info(String message, {String? name}) {
    developer.log(message, name: name ?? 'AppLogger', level: 800);
  }

  static void debug(String message, {String? name}) {
    developer.log(message, name: name ?? 'AppLogger', level: 500);
  }

  static void warning(String message, {String? name}) {
    developer.log(message, name: name ?? 'AppLogger', level: 900);
  }

  static void error(String message, {String? name, dynamic error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: name ?? 'AppLogger',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }
}
