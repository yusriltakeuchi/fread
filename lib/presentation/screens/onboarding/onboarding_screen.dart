import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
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
        icon: TablerIcons.lock,
        title: l10n.onboardingTitle1,
        body: l10n.onboardingBody1,
        note: Platform.isAndroid ? l10n.onboardingShareNoteAndroid : null,
      ),
      (
        icon: TablerIcons.book,
        title: l10n.onboardingTitle2,
        body: l10n.onboardingBody2,
        note: null,
      ),
      (
        icon: TablerIcons.download,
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
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: Row(
                children: [
                  const FreadMark(size: 28),
                  const SizedBox(width: AppSpacing.xs),
                  const FreadWordmark(size: 20),
                  const Spacer(),
                  TextButton(onPressed: _finish, child: Text(l10n.skip)),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (value) => setState(() => _index = value),
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(AppRadius.xl),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Icon(
                            page.icon,
                            size: 36,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(page.title, style: AppTypography.display),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          page.body,
                          style: AppTypography.body.copyWith(
                            color: AppColors.textSecondary,
                            fontSize: 15,
                            height: 1.55,
                          ),
                        ),
                        if (page.note != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          Container(
                            padding: const EdgeInsets.all(AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(AppRadius.md),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  TablerIcons.share3,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                                const SizedBox(width: AppSpacing.xs),
                                Expanded(
                                  child: Text(
                                    page.note!,
                                    style: AppTypography.bodySecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xl,
                0,
                AppSpacing.xl,
                AppSpacing.xl,
              ),
              child: Row(
                children: [
                  for (var i = 0; i < pages.length; i++)
                    AnimatedContainer(
                      duration: reduceMotion ? Duration.zero : AppDurations.fast,
                      margin: const EdgeInsets.only(right: 6),
                      width: i == _index ? 20 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == _index
                            ? AppColors.primaryContainer
                            : AppColors.borderStrong,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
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
                    icon: _index == pages.length - 1
                        ? TablerIcons.arrowRight
                        : null,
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
