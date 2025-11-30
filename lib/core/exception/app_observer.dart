import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wistiq_project/core/exception/crash_reporting_service.dart';
import 'package:wistiq_project/core/exception/global_error_service.dart';

final class AppObserver extends ProviderObserver {
  @override
  void didUpdateProvider(ProviderObserverContext context, Object? previousValue, Object? newValue) {
    if (newValue is AsyncError) {
      CrashReportingService().logError(newValue.error, newValue.stackTrace);
      // Show user-friendly message
      GlobalErrorService().showMessage(newValue.error.toString());
    }
  }
}

final class Logger extends ProviderObserver {
  @override
  void didUpdateProvider(ProviderObserverContext context, Object? previousValue, Object? newValue) {
    log('''
{
  "provider": "${context.provider}",
  "newValue": "$newValue",
  "mutation": "${context.mutation}"
}''');
  }
}
