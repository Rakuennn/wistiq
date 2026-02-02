import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final class AppProviderObserver extends ProviderObserver {
  @override
  void didUpdateProvider(ProviderObserverContext context, Object? previousValue, Object? newValue) {
    log('''
{
  "provider": "${context.provider}",
  "previousValue": "$previousValue"
  "currentValue": "$newValue",
}''');
  }
}
