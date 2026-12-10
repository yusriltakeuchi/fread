import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/feed/feed_cubit.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/application/cubits/search/search_cubit.dart';
import 'package:fread/application/cubits/settings/app_settings_cubit.dart';
import 'package:fread/application/cubits/share/share_intake_cubit.dart';
import 'package:fread/application/cubits/unlock/unlock_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/injection/injector.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/presentation/widgets/navigation/fread_navigation_bar.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final FeedCubit _feedCubit = getIt<FeedCubit>();
  late final UnlockCubit _unlockCubit = getIt<UnlockCubit>();
  late final SearchCubit _searchCubit = getIt<SearchCubit>();

  @override
  void dispose() {
    _feedCubit.close();
    _unlockCubit.close();
    _searchCubit.close();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LibraryCubit>().load();
    });
  }

  void _pushArticleDeduped(String url) {
    final canonical = UrlNormalizer.canonicalize(url);
    final topArgs = context.router.topRoute.args;
    if (topArgs is ArticleRouteArgs) {
      final currentCanonical = UrlNormalizer.canonicalize(topArgs.args.target);
      if (canonical.isNotEmpty && canonical == currentCanonical) {
        context.router.replace(ArticleRoute(args: ArticlePageArgs(target: url)));
        return;
      }
    }
    context.router.push(ArticleRoute(args: ArticlePageArgs(target: url)));
  }

  void _handleShareState(ShareIntakeState state) {
    state.whenOrNull(
      invalid: (_) {
        context.read<ShareIntakeCubit>().consume();
        showFreadSnackBar(context, context.l10n.unrecognizedLink);
      },
      pending: (url, _) {
        final autoOpen = context.read<AppSettingsCubit>().state.when(
          initial: (settings) => settings.autoOpenSharedUrl,
          loading: (settings) => settings.autoOpenSharedUrl,
          ready: (settings) => settings.autoOpenSharedUrl,
          failure: (_, settings) => settings.autoOpenSharedUrl,
        );
        if (!autoOpen) return;
        context.read<ShareIntakeCubit>().consume();
        _pushArticleDeduped(url);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<ShareIntakeCubit, ShareIntakeState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) => _handleShareState(state),
      builder: (context, share) {
        final sharedUrl = share.maybeWhen(
          pending: (url, _) => url,
          orElse: () => null,
        );
        return MultiBlocProvider(
          providers: [
            BlocProvider<FeedCubit>.value(value: _feedCubit),
            BlocProvider<UnlockCubit>.value(value: _unlockCubit),
            BlocProvider<SearchCubit>.value(value: _searchCubit),
          ],
          child: AutoTabsScaffold(
            routes: const [
              FeedRoute(),
              SearchRoute(),
              LibraryRoute(),
              SettingsRoute(),
            ],
            backgroundColor: AppColors.background,
            bottomNavigationBuilder: (context, tabsRouter) {
              return BlocBuilder<LibraryCubit, LibraryState>(
                builder: (context, library) {
                  // `SCREEN_INVENTORY.md §3`: badge shows active downloads.
                  final activeDownloads = library.when(
                    initial: (data) => data.activeDownloads,
                    loading: (data) => data.activeDownloads,
                    loaded: (data) => data.activeDownloads,
                    empty: (data) => data.activeDownloads,
                    failure: (_, data) => data.activeDownloads,
                  );
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (sharedUrl != null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.screenHorizontal,
                            AppSpacing.xs,
                            AppSpacing.screenHorizontal,
                            AppSpacing.xs,
                          ),
                          child: FreadBanner(
                            message: l10n.linkShared,
                            actionLabel: l10n.open,
                            onAction: () {
                              context.read<ShareIntakeCubit>().consume();
                              _pushArticleDeduped(sharedUrl);
                            },
                          ),
                        ),
                      FreadNavigationBar(
                        items: [
                          FreadNavItem(
                            icon: TablerIcons.home,
                            activeIcon: TablerIcons.homeFilled,
                            label: l10n.navFeed,
                          ),
                          FreadNavItem(
                            icon: TablerIcons.search,
                            activeIcon: TablerIcons.search,
                            label: l10n.navSearch,
                          ),
                          FreadNavItem(
                            icon: TablerIcons.bookmark,
                            activeIcon: TablerIcons.bookmarkFilled,
                            label: l10n.navLibrary,
                            badgeCount: activeDownloads,
                          ),
                          FreadNavItem(
                            icon: TablerIcons.settings,
                            activeIcon: TablerIcons.settingsFilled,
                            label: l10n.navSettings,
                          ),
                        ],
                        activeIndex: tabsRouter.activeIndex,
                        onTap: tabsRouter.setActiveIndex,
                      ),
                    ],
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
