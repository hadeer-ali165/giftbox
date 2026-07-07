import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:gift_box/app.dart';
import 'package:gift_box/core/theme/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    debugPrint(details.exceptionAsString());
  };

  ErrorWidget.builder = (details) {
    return Material(
      color: AppColors.background,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            details.exceptionAsString(),
            style: const TextStyle(color: AppColors.textPrimary),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  };

  runApp(const GiftBoxApp());
}
