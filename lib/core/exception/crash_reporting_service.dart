import 'package:flutter/foundation.dart';
import 'dart:developer' as dev;

class CrashReportingService {
  static final CrashReportingService _instance = CrashReportingService._internal();

  factory CrashReportingService() {
    return _instance;
  }

  CrashReportingService._internal();

  Future<void> init() async {}

  void logError(dynamic error, StackTrace? stackTrace) {
    if (kDebugMode) {
      dev.log(
        'Caught error: $error',
        error: error,
        stackTrace: stackTrace,
        name: 'CrashReportingService',
      );
    }
  }

  void logFlutterError(FlutterErrorDetails details) {
    if (kDebugMode) {
      FlutterError.dumpErrorToConsole(details);
    }
  }
}
