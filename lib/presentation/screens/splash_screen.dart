import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/app_settings_cubit.dart';
import 'package:fread/application/cubits/mirror_cubit.dart';
import 'package:fread/application/cubits/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share_intake_cubit.dart';
import 'package:fread/application/states/app_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/fread_brand.dart';
import 'package:fread/routing/router.dart';
import 'package:fread/routing/route_args.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  Future<void> _bootstrap() async {
    final settingsCubit = context.read<AppSettingsCubit>();
    final mirrorCubit = context.read<MirrorCubit>();
    final readerCubit = context.read<ReaderSettingsCubit>();
    final shareCubit = context.read<ShareIntakeCubit>();

    // A cold-start share intent usually resolves within a few hundred
    // milliseconds. Do not let a slow platform channel hold the splash:
    // MainScreen listens for a late pending intent and opens it then.
    final shareReady = shareCubit.init();
    await Future.wait([
      settingsCubit.load(),
      mirrorCubit.load(),
      readerCubit.load(),
      Future<void>.delayed(AppConfig.splashMinimum),
    ]);
    await shareReady.timeout(
      const Duration(milliseconds: 700),
      onTimeout: () {},
    );

    if (!mounted) return;
    final settings = settingsCubit.state.when(
      initial: (settings) => settings,
      loading: (settings) => settings,
      ready: (settings) => settings,
      failure: (_, settings) => settings,
    );
    final sharedUrl = shareCubit.state.maybeWhen(
      pending: (url, _) => url,
      orElse: () => null,
    );

    if (sharedUrl != null && settings.autoOpenSharedUrl) {
      await shareCubit.consume();
      if (!mounted) return;
      await context.router.replace(
        ArticleRoute(args: ArticlePageArgs(target: sharedUrl)),
      );
      return;
    }

    if (!settings.onboardingDone) {
      await context.router.replace(const OnboardingRoute());
    } else {
      await context.router.replace(const MainRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FreadMark(size: 72),
            const SizedBox(height: AppSpacing.lg),
            const FreadWordmark(size: 34),
            const SizedBox(height: AppSpacing.xs),
            FreadTagline(text: context.l10n.tagline),
            const SizedBox(height: AppSpacing.xxl),
            SizedBox(
              width: 120,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: const LinearProgressIndicator(
                  minHeight: 2,
                  backgroundColor: AppColors.border,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
