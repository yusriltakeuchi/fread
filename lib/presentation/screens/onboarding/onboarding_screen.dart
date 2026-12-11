import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;
  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precached) {
      _precached = true;
      for (final asset in [
        Assets.illustrations.onboardingUnlock,
        Assets.illustrations.onboardingReading,
        Assets.illustrations.onboardingOffline,
      ]) {
        precacheImage(asset.provider(), context);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await context.read<AppSettingsCubit>().completeOnboarding();
    if (!mounted) return;
    await context.router.replace(const MainRoute());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final pages = [
      (
        illustration: Assets.illustrations.onboardingUnlock,
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
        note: (Platform.isAndroid || Platform.isIOS)
            ? l10n.onboardingShareNoteAndroid
            : null,
      ),
      (
        illustration: Assets.illustrations.onboardingReading,
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
        note: null,
      ),
      (
        illustration: Assets.illustrations.onboardingOffline,
        title: l10n.onboardingTitle3,
        body: l10n.onboardingBody3,
        note: null,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lgW,
                AppSpacing.mdH,
                AppSpacing.lgW,
                0,
              ),
              child: Row(
                children: [
                  const FreadMark(size: 26),
                  Space.w(AppSpacing.xs),
                  const FreadWordmark(size: 20),
                  const Spacer(),
                  TextButton(onPressed: _finish, child: Text(l10n.skip)),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isCompactLandscape =
                      constraints.maxWidth > constraints.maxHeight &&
                      constraints.maxHeight < 500;
                  return PageView.builder(
                    controller: _controller,
                    itemCount: pages.length,
                    onPageChanged: (value) => setState(() => _index = value),
                    itemBuilder: (context, index) {
                      final page = pages[index];
                      final illustration = page.illustration.image(
                        fit: BoxFit.contain,
                        excludeFromSemantics: true,
                      );
                      final copy = Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(page.title, style: AppTypography.display),
                          Space.h(AppSpacing.sm),
                          Text(
                            page.body,
                            style: AppTypography.body.copyWith(
                              color: AppColors.textSecondary,
                              fontSize: AppSetting.setFontSize(15.5),
                              height: 1.6,
                            ),
                          ),
                          if (page.note != null) ...[
                            Space.h(AppSpacing.md),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    top: AppSetting.setHeight(2),
                                  ),
                                  child: Icon(
                                    TablerIcons.share3,
                                    size: AppSetting.setWidth(15),
                                    color: AppColors.primary,
                                  ),
                                ),
                                Space.w(AppSpacing.xs),
                                Expanded(
                                  child: Text(
                                    page.note!,
                                    style: AppTypography.bodySecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      );

                      if (isCompactLandscape) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.xlW,
                            vertical: AppSpacing.smH,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 5,
                                child: Center(child: illustration),
                              ),
                              Space.w(AppSpacing.xl),
                              Expanded(
                                flex: 6,
                                child: Center(
                                  child: SingleChildScrollView(child: copy),
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final illustrationHeight =
                          (constraints.maxHeight * 0.42).clamp(160.0, 280.0);

                      return SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.xlW,
                          vertical: AppSpacing.mdH,
                        ),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight:
                                (constraints.maxHeight - AppSpacing.mdH * 2)
                                    .clamp(0.0, double.infinity),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: SizedBox(
                                  height: illustrationHeight,
                                  child: illustration,
                                ),
                              ),
                              Space.h(AppSpacing.xl),
                              copy,
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.xlW,
                0,
                AppSpacing.xlW,
                AppSpacing.xlH,
              ),
              child: Row(
                children: [
                  for (var i = 0; i < pages.length; i++)
                    AnimatedContainer(
                      duration: reduceMotion ? Duration.zero : AppDurations.fast,
                      margin: EdgeInsets.only(right: AppSetting.setWidth(6)),
                      width: AppSetting.setWidth(i == _index ? 20 : 6),
                      height: AppSetting.setHeight(6),
                      decoration: BoxDecoration(
                        color: i == _index
                            ? AppColors.primaryContainer
                            : AppColors.borderStrong,
                        borderRadius: AppRadius.pillRadius,
                      ),
                    ),
                  const Spacer(),
                  FreadButton(
                    label: _index == pages.length - 1 ? l10n.start : l10n.next,
                    onPressed: () {
                      if (_index == pages.length - 1) {
                        _finish();
                      } else if (reduceMotion) {
                        _controller.jumpToPage(_index + 1);
                      } else {
                        _controller.nextPage(
                          duration: AppDurations.normal,
                          curve: Curves.easeOut,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
