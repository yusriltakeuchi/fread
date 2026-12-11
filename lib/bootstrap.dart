import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fread/app.dart';
import 'package:fread/config/env_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/injection/injector.dart';

bool _licensesRegistered = false;

Future<void> bootstrap(Flavor flavor) async {
  EnvConfig.currentFlavor = flavor;

  await runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        AppLog.e('FlutterError', details.exception, details.stack);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        AppLog.e('PlatformDispatcher error', error, stack);
        return true;
      };

      _registerFontLicenses();

      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: AppColors.background,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );

      await configureDependencies();
      runApp(const FreadApp());
    },
    (error, stack) {
      AppLog.e('Uncaught zone error', error, stack);
    },
  );
}

void _registerFontLicenses() {
  if (_licensesRegistered) return;
  _licensesRegistered = true;

  final fontAssets = <String, String>{
    'Space Grotesk (SIL OFL 1.1)': Assets.licenses.oFLSpaceGrotesk,
    'Space Mono (SIL OFL 1.1)': Assets.licenses.oFLSpaceMono,
    'Literata (SIL OFL 1.1)': Assets.licenses.oFLLiterata,
    'Ubuntu Font Family (Ubuntu Font Licence 1.0)': Assets.licenses.uFLUbuntu,
  };

  LicenseRegistry.addLicense(() async* {
    for (final entry in fontAssets.entries) {
      try {
        final text = await rootBundle.loadString(entry.value);
        yield LicenseEntryWithLineBreaks([entry.key], text);
      } catch (error) {
        AppLog.d('Font license asset skipped: ${entry.value} ($error)');
      }
    }
  });
}
