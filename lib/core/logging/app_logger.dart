import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

/// Application-wide logger
///
/// Provides consistent logging throughout the app.
/// In debug mode, logs to console. In release, can be configured
/// to send to analytics/crash reporting services.
///
/// Usage:
/// ```dart
/// AppLogger.info('User logged in');
/// AppLogger.error('Failed to fetch data', error, stackTrace);
/// AppLogger.debug('Processing item: $item');
/// ```
class AppLogger {
  AppLogger._();

  static bool _enabled = true;

  /// Enable or disable logging
  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  /// Log informational message
  static void info(String message, {String? tag}) {
    if (!_enabled) return;
    _log('INFO', message, tag: tag);
  }

  /// Log debug message (only in debug mode)
  static void debug(String message, {String? tag}) {
    if (!_enabled || kReleaseMode) return;
    _log('DEBUG', message, tag: tag);
  }

  /// Log warning message
  static void warning(String message, {String? tag, Object? error}) {
    if (!_enabled) return;
    _log('WARNING', message, tag: tag, error: error);
  }

  /// Log error message
  static void error(String message, {String? tag, Object? error, StackTrace? stackTrace}) {
    if (!_enabled) return;
    _log('ERROR', message, tag: tag, error: error, stackTrace: stackTrace);

    // In production, send to crash reporting service
    if (kReleaseMode) {
      _reportToCrashlytics(message, error, stackTrace);
    }
  }

  /// Log a method call (useful for debugging)
  static void methodCall(String className, String methodName, {Map<String, dynamic>? params}) {
    if (!_enabled || kReleaseMode) return;

    final paramsStr = params != null ? ' with ${params.keys.join(', ')}' : '';
    _log('METHOD', '$className.$methodName()$paramsStr');
  }

  /// Log repository operation
  static void repository(String repoName, String operation, {dynamic id}) {
    if (!_enabled || kReleaseMode) return;

    final idStr = id != null ? ' [id: $id]' : '';
    _log('REPO', '$repoName.$operation()$idStr');
  }

  /// Log use case execution
  static void useCase(String useCaseName, {Map<String, dynamic>? params}) {
    if (!_enabled || kReleaseMode) return;

    final paramsStr = params != null ? ' with ${params.keys.join(', ')}' : '';
    _log('USE_CASE', '$useCaseName.execute()$paramsStr');
  }

  /// Log performance timing
  static void timing(String operation, Duration duration) {
    if (!_enabled) return;
    _log('TIMING', '$operation completed in ${duration.inMilliseconds}ms');
  }

  /// Internal log method
  static void _log(
    String level,
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final timestamp = DateTime.now().toIso8601String();
    final tagStr = tag != null ? '[$tag] ' : '';
    final logMessage = '[$timestamp] [$level] $tagStr$message';

    if (kDebugMode) {
      developer.log(logMessage, name: 'Wistiq', error: error, stackTrace: stackTrace);
    }

    // Print to console for easier debugging
    if (kDebugMode) {
      // ignore: avoid_print
      print(logMessage);
      if (error != null) {
        // ignore: avoid_print
        print('  Error: $error');
      }
      if (stackTrace != null) {
        // ignore: avoid_print
        print('  StackTrace: $stackTrace');
      }
    }
  }

  /// Report to crash reporting service (e.g., Firebase Crashlytics)
  static void _reportToCrashlytics(String message, Object? error, StackTrace? stackTrace) {
    // TODO: Integrate with Firebase Crashlytics
    // FirebaseCrashlytics.instance.recordError(
    //   error ?? Exception(message),
    //   stackTrace,
    //   reason: message,
    // );
  }
}

/// Mixin for classes that need logging
mixin Loggable {
  String get logTag => runtimeType.toString();

  void logInfo(String message) => AppLogger.info(message, tag: logTag);
  void logDebug(String message) => AppLogger.debug(message, tag: logTag);
  void logWarning(String message, {Object? error}) =>
      AppLogger.warning(message, tag: logTag, error: error);
  void logError(String message, {Object? error, StackTrace? stackTrace}) =>
      AppLogger.error(message, tag: logTag, error: error, stackTrace: stackTrace);
}

/// Stopwatch utility for performance logging
class PerformanceTimer {
  final String operation;
  final Stopwatch _stopwatch;

  PerformanceTimer(this.operation) : _stopwatch = Stopwatch()..start();

  /// Stop and log the duration
  void stop() {
    _stopwatch.stop();
    AppLogger.timing(operation, _stopwatch.elapsed);
  }

  /// Get elapsed time without stopping
  Duration get elapsed => _stopwatch.elapsed;
}
