import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/mirror/mirror_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/settings/reader_settings_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/config/app_config.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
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
    final settings = settingsCubit.state.current;
    final sharedUrl = shareCubit.state.maybeWhen(
      pending: (url, _) => url,
      orElse: () => null,
    );

    if (sharedUrl != null && settings.autoOpenSharedUrl) {
      await shareCubit.consume();
      if (!mounted) return;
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
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FreadMark(size: 76, variant: FreadBrandVariant.onLight),
              const SizedBox(height: AppSpacing.lg),
              const FreadWordmark(size: 32, variant: FreadBrandVariant.onLight),
              const SizedBox(height: AppSpacing.xs),
              FreadTagline(
                text: context.l10n.tagline,
                variant: FreadBrandVariant.onLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
