import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';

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

    // Cold-start share intent resolves quickly; do not let a slow platform
    // channel block first frame.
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
      // Place MainRoute underneath so pressing Back from the shared article
      // lands cleanly on the feed rather than exiting the app.
      await context.router.replaceAll([
        const MainRoute(),
        ArticleRoute(args: ArticlePageArgs(target: sharedUrl)),
      ]);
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
