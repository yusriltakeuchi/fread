import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/app_settings_cubit.dart';
import 'package:fread/application/cubits/library_cubit.dart';
import 'package:fread/application/cubits/mirror_cubit.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share_intake_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_theme.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/l10n/app_localizations.dart';
import 'package:fread/routing/router.dart';

final AppRouter _router = AppRouter();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const FreadApp());
}

class FreadApp extends StatelessWidget {
  const FreadApp({super.key});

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
      child: BlocBuilder<AppSettingsCubit, AppSettingsState>(
        builder: (context, state) {
          final settings = state.when(
            initial: (settings) => settings,
            loading: (settings) => settings,
            ready: (settings) => settings,
            failure: (_, settings) => settings,
          );
          return MaterialApp.router(
            title: AppConfig.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark,
            darkTheme: AppTheme.dark,
            themeMode: ThemeMode.dark,
            locale: Locale(settings.localeCode == 'en' ? 'en' : 'id'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: _router.config(),
          );
        },
      ),
    );
  }
}
