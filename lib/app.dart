import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gift_box/core/app_scope.dart';
import 'package:gift_box/core/theme/app_colors.dart';
import 'package:gift_box/core/theme/app_theme.dart';
import 'package:gift_box/l10n/app_localizations.dart';
import 'package:gift_box/screens/auth/auth_gate.dart';
import 'package:gift_box/services/giftbox_api.dart';
import 'package:gift_box/services/push_notification_service.dart';
import 'package:gift_box/services/token_storage.dart';
import 'package:gift_box/state/app_controller.dart';

class GiftBoxApp extends StatefulWidget {
  const GiftBoxApp({super.key, this.api});

  final GiftBoxApi? api;

  @override
  State<GiftBoxApp> createState() => _GiftBoxAppState();
}

class _GiftBoxAppState extends State<GiftBoxApp> {
  late final AppController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AppController(api: widget.api);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_controller.restoreSession());
      unawaited(_bootstrapServices());
    });
  }

  Future<void> _bootstrapServices() async {
    try {
      await TokenStorage.init().timeout(const Duration(seconds: 6));
    } catch (_) {}

    try {
      await PushNotificationService.instance.init();
      if (mounted) {
        _controller.bindPushNotifications();
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: _controller,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'GiftBox',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.darkTheme,
            locale: _controller.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            builder: (context, child) {
              return ColoredBox(
                color: AppColors.background,
                child: child ?? const SizedBox.shrink(),
              );
            },
            home: const AuthGate(),
          );
        },
      ),
    );
  }
}
