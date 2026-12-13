import 'dart:ui';

import 'package:elearning_mobile/app.dart';
import 'package:elearning_mobile/app/logger/app_logger.dart';
import 'package:elearning_mobile/app/logger/app_provider_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  FlutterError.onError = (details) {
    AppLogger.error(details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.error(error, stack);
    return true;
  };
  runApp(
    ProviderScope(
      retry: (_, _) => null,
      observers: [AppProviderObserver()],
      child: const App(),
    ),
  );
}
