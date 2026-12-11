import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_theme.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/l10n/app_localizations.dart';
import 'package:fread/routing/router.dart';

class FreadApp extends StatefulWidget {
  const FreadApp({super.key});

  @override
  State<FreadApp> createState() => _FreadAppState();
}

class _FreadAppState extends State<FreadApp> {
  late final RouterConfig<Object> _routerConfig;

  @override
  void initState() {
    super.initState();
    _routerConfig = getIt<AppRouter>().config();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppSettingsCubit>(
          create: (_) => getIt<AppSettingsCubit>(),
        ),
        BlocProvider<ReaderSettingsCubit>(
          create: (_) => getIt<ReaderSettingsCubit>(),
        ),
        BlocProvider<LibraryCubit>(create: (_) => getIt<LibraryCubit>()),
        BlocProvider<MirrorCubit>(create: (_) => getIt<MirrorCubit>()),
        BlocProvider<ShareIntakeCubit>(
          create: (_) => getIt<ShareIntakeCubit>(),
        ),
      ],
      child: OrientationBuilder(
        builder: (context, orientation) {
          return ScreenUtilInit(
            designSize: orientation == Orientation.portrait
                ? const Size(375, 812)
                : const Size(812, 375),
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, _) {
              return BlocBuilder<AppSettingsCubit, AppSettingsState>(
                builder: (context, state) {
                  final settings = state.when(
                    initial: (settings) => settings,
                    loading: (settings) => settings,
                    ready: (settings) => settings,
                    failure: (_, settings) => settings,
                  );
                  final locale = _resolveLocale(settings.localeCode);
                  return AnnotatedRegion<SystemUiOverlayStyle>(
                    value: const SystemUiOverlayStyle(
                      statusBarColor: Colors.transparent,
                      statusBarIconBrightness: Brightness.light,
                      statusBarBrightness: Brightness.dark,
                      systemNavigationBarColor: AppColors.background,
                      systemNavigationBarIconBrightness: Brightness.light,
                    ),
                    child: MaterialApp.router(
                      title: AppConfig.appName,
                      debugShowCheckedModeBanner: false,
                      theme: AppTheme.dark,
                      darkTheme: AppTheme.dark,
                      themeMode: ThemeMode.dark,
                      locale: locale,
                      localeResolutionCallback: (deviceLocale, supported) {
                        if (locale != null) return locale;
                        if (deviceLocale != null) {
                          for (final candidate in supported) {
                            if (candidate.languageCode ==
                                deviceLocale.languageCode) {
                              return candidate;
                            }
                          }
                        }
                        return const Locale('id');
                      },
                      localizationsDelegates:
                          AppLocalizations.localizationsDelegates,
                      supportedLocales: AppLocalizations.supportedLocales,
                      routerConfig: _routerConfig,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Locale? _resolveLocale(String code) {
    if (code == 'en') return const Locale('en');
    if (code == 'id') return const Locale('id');
    // 'system' or empty follows the platform locale (fallback 'id').
    return null;
  }
}
