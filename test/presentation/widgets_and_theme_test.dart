import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fread/application/cubits/unlock/unlock_cubit.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_theme.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/design_system/reader_palette.dart';
import 'package:fread/domain/entities/article/article_entities.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:fread/domain/services/mirror_resolver.dart';
import 'package:fread/gen/assets.gen.dart';
import 'package:fread/l10n/app_localizations.dart';
import 'package:fread/presentation/screens/article/article_screen.dart';
import 'package:fread/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:fread/presentation/widgets/article/fread_article_card.dart';
import 'package:fread/presentation/widgets/article/fread_image.dart';
import 'package:fread/presentation/widgets/article/quick_reader_appearance_sheet.dart';
import 'package:fread/presentation/widgets/article/unlock_sheet.dart';
import 'package:fread/presentation/widgets/common/fread_brand.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/presentation/widgets/feedback/fread_states.dart';
import 'package:fread/presentation/widgets/navigation/fread_navigation_bar.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';

double _contrastRatio(Color a, Color b) {
  final l1 = a.computeLuminance();
  final l2 = b.computeLuminance();
  final light = math.max(l1, l2);
  final dark = math.min(l1, l2);
  return (light + 0.05) / (dark + 0.05);
}

void _setPhoneViewport(
  WidgetTester tester, {
  Size size = const Size(375, 812),
  double devicePixelRatio = 2.0,
}) {
  tester.view.physicalSize = Size(
    size.width * devicePixelRatio,
    size.height * devicePixelRatio,
  );
  tester.view.devicePixelRatio = devicePixelRatio;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}

Widget _screenUtilApp({
  Key? key,
  required Widget home,
  Locale locale = const Locale('en'),
  Size? designSize,
}) {
  return OrientationBuilder(
    key: key,
    builder: (context, orientation) {
      final resolvedDesignSize =
          designSize ??
          (orientation == Orientation.portrait
              ? const Size(375, 812)
              : const Size(812, 375));
      return ScreenUtilInit(
        designSize: resolvedDesignSize,
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, _) => MaterialApp(
          theme: AppTheme.dark,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: home,
        ),
      );
    },
  );
}

Widget _localizedHost(Widget child, {Locale locale = const Locale('en')}) {
  return _screenUtilApp(
    locale: locale,
    home: Scaffold(body: SingleChildScrollView(child: child)),
  );
}

void main() {
  group('FreadArticleCard & FreadResultCard', () {
    testWidgets('FreadArticleCard renders title, author, collection, offline badge and responds to tap', (tester) async {
      _setPhoneViewport(tester);
      var tapped = false;
      const card = ArticleCardEntity(
        slug: 'dev/flutter-clean-123',
        title: 'Flutter Clean Architecture',
        url: 'https://medium.com/@dev/flutter-clean-123',
        creator: 'Nadia Pratama',
        collection: 'Flutter Community',
        excerpt: 'A practical breakdown of clean layers.',
        readingTime: 7,
      );

      await tester.pumpWidget(
        _localizedHost(
          FreadArticleCard(
            card: card,
            hasOffline: true,
            isFavorite: true,
            showImage: false,
            onTap: () => tapped = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Flutter Clean Architecture'), findsOneWidget);
      expect(find.text('FLUTTER COMMUNITY'), findsOneWidget);
      expect(find.byIcon(TablerIcons.download), findsOneWidget);
      expect(find.byIcon(TablerIcons.heartFilled), findsOneWidget);

      await tester.tap(find.text('Flutter Clean Architecture'));
      expect(tapped, isTrue);
    });

    testWidgets('FreadResultCard renders localized Corpus and Unverified badges plus mono score', (tester) async {
      _setPhoneViewport(tester);
      const result = SearchResultEntity(
        card: ArticleCardEntity(
          slug: 'dev/rust-async-123',
          title: 'Rust Async Internals',
          url: 'https://medium.com/@dev/rust-async-123',
          creator: 'Raka',
          source: ArticleSource.corpus,
        ),
        score: 14,
        snippet: 'Zero-cost futures and executors.',
        matchKind: SearchMatchKind.slug,
        verified: false,
      );

      await tester.pumpWidget(
        _localizedHost(
          FreadResultCard(result: result, onTap: () {}),
          locale: const Locale('id'),
        ),
      );
      await tester.pumpAndSettle();

      final l10nId = lookupAppLocalizations(const Locale('id'));
      expect(find.text('Rust Async Internals'), findsOneWidget);
      expect(find.text(l10nId.corpusBadge), findsOneWidget);
      expect(find.text(l10nId.unverified), findsOneWidget);
      expect(find.text('14'), findsOneWidget);
    });
  });

  group('ReaderPalette & 5 reading themes WCAG AA compliance', () {
    test('every reading theme meets >= 4.5:1 WCAG AA contrast for primary text and links', () {
      for (final mode in ReaderThemeMode.values) {
        for (final brightness in Brightness.values) {
          final palette = ReaderPalette.resolve(mode, brightness);
          final primaryContrast = _contrastRatio(
            palette.textPrimary,
            palette.background,
          );
          final secondaryContrast = _contrastRatio(
            palette.textSecondary,
            palette.background,
          );
          final linkContrast = _contrastRatio(palette.link, palette.background);

          expect(
            primaryContrast,
            greaterThanOrEqualTo(4.5),
            reason: 'Primary text contrast failed for $mode ($brightness): $primaryContrast',
          );
          expect(
            secondaryContrast,
            greaterThanOrEqualTo(4.5),
            reason: 'Secondary text contrast failed for $mode ($brightness): $secondaryContrast',
          );
          expect(
            linkContrast,
            greaterThanOrEqualTo(4.5),
            reason: 'Link contrast failed for $mode ($brightness): $linkContrast',
          );
        }
      }
    });

    testWidgets('reader surface renders cleanly across all 5 themes and font sizes 12 & 24', (tester) async {
      _setPhoneViewport(tester);
      for (final mode in ReaderThemeMode.values) {
        for (final size in [12.0, 24.0]) {
          final palette = ReaderPalette.resolve(mode, Brightness.dark);
          await tester.pumpWidget(
            _localizedHost(
              Builder(
                builder: (_) => Container(
                  color: palette.background,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Sample Reader Heading',
                        style: AppTypography.title.copyWith(
                          fontFamily: ReaderFontFamily.serif.assetFamily,
                          fontSize: size + 6,
                          height: 1.4,
                          color: palette.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Readable long-form paragraph body for theme $mode at $size px.',
                        style: AppTypography.body.copyWith(
                          fontFamily: ReaderFontFamily.sans.assetFamily,
                          fontSize: size,
                          height: 1.6,
                          color: palette.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(find.text('Sample Reader Heading'), findsOneWidget);
        }
      }
    });
  });

  group('Shared feedback & control widgets', () {
    testWidgets('FreadChipButton and FreadSegmentedControl render labels and handle tap', (tester) async {
      _setPhoneViewport(tester);
      var tapped = false;
      FeedFilter selected = FeedFilter.latest;
      await tester.pumpWidget(
        _localizedHost(
          Column(
            children: [
              FreadChipButton(
                label: 'Trending',
                count: 12,
                selected: true,
                onTap: () => tapped = true,
              ),
              const SizedBox(height: 12),
              FreadSegmentedControl<FeedFilter>(
                values: const [FeedFilter.latest, FeedFilter.trending],
                labels: const ['Latest', 'Popular'],
                selected: selected,
                onChanged: (v) => selected = v,
              ),
            ],
          ),
        ),
      );
      expect(find.text('Trending'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      await tester.tap(find.text('Trending'));
      expect(tapped, isTrue);

      await tester.tap(find.text('Popular'));
      expect(selected, FeedFilter.trending);
    });

    testWidgets('FreadEmptyState and FreadErrorState render illustration/icon, copy and action button', (tester) async {
      _setPhoneViewport(tester);
      var retried = false;
      await tester.pumpWidget(
        _localizedHost(
          Column(
            children: [
              FreadEmptyState(
                illustration: Assets.illustrations.emptyFeed,
                title: 'Nothing here',
                body: 'Save articles to read offline.',
              ),
              FreadErrorState(
                message: 'Check your network.',
                onRetry: () => retried = true,
                retryLabel: 'Retry now',
              ),
            ],
          ),
        ),
      );
      expect(find.text('Nothing here'), findsOneWidget);
      expect(find.text('Check your network.'), findsOneWidget);
      final images = tester
          .widgetList<Image>(find.byType(Image))
          .map((img) => (img.image as AssetImage).assetName)
          .toList();
      expect(images, contains(Assets.illustrations.emptyFeed.path));
      expect(images, contains(Assets.illustrations.errorState.path));
      await tester.ensureVisible(find.text('Retry now'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Retry now'));
      expect(retried, isTrue);
    });

    testWidgets('showFreadSnackBar with action auto-hides after duration', (tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(
        _screenUtilApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showFreadSnackBar(
                  context,
                  'Resume from 66%?',
                  actionLabel: 'Resume',
                  onAction: () {},
                  duration: const Duration(seconds: 2),
                ),
                child: const Text('Show'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Resume from 66%?'), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text('Resume from 66%?'), findsNothing);
    });
  });

  group('Center-notch navbar, UnlockSheet & proportional reader scale', () {
    test('FreadReaderScale keeps strict typographic hierarchy at 12, 17, and 26px', () {
      for (final body in [12.0, 17.0, 26.0]) {
        expect(FreadReaderScale.title(body), greaterThan(FreadReaderScale.h1(body)));
        expect(FreadReaderScale.h1(body), greaterThan(FreadReaderScale.h2(body)));
        expect(FreadReaderScale.h2(body), greaterThan(FreadReaderScale.h3(body)));
        expect(FreadReaderScale.h3(body), greaterThan(FreadReaderScale.h4(body)));
        expect(FreadReaderScale.h4(body), greaterThanOrEqualTo(body));
        expect(body, greaterThan(FreadReaderScale.inlineCode(body)));
        expect(body, greaterThan(FreadReaderScale.caption(body)));
      }
    });

    testWidgets('FreadNavigationBar renders 4 tabs + center + notch button and fires callbacks', (tester) async {
      _setPhoneViewport(tester);
      int? activeTab;
      var centerTapped = false;

      await tester.pumpWidget(
        _screenUtilApp(
          home: Scaffold(
            bottomNavigationBar: FreadNavigationBar(
              items: const [
                FreadNavItem(
                  icon: TablerIcons.home,
                  activeIcon: TablerIcons.homeFilled,
                  label: 'Feed',
                ),
                FreadNavItem(
                  icon: TablerIcons.search,
                  activeIcon: TablerIcons.search,
                  label: 'Search',
                ),
                FreadNavItem(
                  icon: TablerIcons.bookmark,
                  activeIcon: TablerIcons.bookmarkFilled,
                  label: 'Library',
                ),
                FreadNavItem(
                  icon: TablerIcons.settings,
                  activeIcon: TablerIcons.settingsFilled,
                  label: 'Settings',
                ),
              ],
              activeIndex: 0,
              onTap: (i) => activeTab = i,
              onCenterTap: () => centerTapped = true,
              centerTooltip: 'Unlock link',
            ),
          ),
        ),
      );

      await tester.tap(find.text('Library'));
      expect(activeTab, 2);

      await tester.tap(find.byIcon(TablerIcons.plus));
      expect(centerTapped, isTrue);
    });

    testWidgets('ReaderThemeSwatchRow and ReaderFontPickerRow render single-row controls and update selection', (tester) async {
      _setPhoneViewport(tester);
      ReaderThemeMode? chosenTheme;
      ReaderFontFamily? chosenFont;

      await tester.pumpWidget(
        _localizedHost(
          Column(
            children: [
              ReaderThemeSwatchRow(
                selected: ReaderThemeMode.dark,
                platformBrightness: Brightness.dark,
                onChanged: (t) => chosenTheme = t,
              ),
              const SizedBox(height: 12),
              ReaderFontPickerRow(
                selected: ReaderFontFamily.sans,
                onChanged: (f) => chosenFont = f,
              ),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Sepia'));
      expect(chosenTheme, ReaderThemeMode.sepia);

      await tester.tap(find.text('Serif'));
      expect(chosenFont, ReaderFontFamily.serif);
    });

    testWidgets('UnlockSheet validates Medium URL and invokes onOpen', (tester) async {
      _setPhoneViewport(tester);
      final unlockCubit = UnlockCubit(resolver: MirrorResolver());
      String? openedTarget;

      await tester.pumpWidget(
        _screenUtilApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showUnlockSheet(
                  context,
                  unlockCubit: unlockCubit,
                  onOpen: (target) => openedTarget = target,
                ),
                child: const Text('Trigger'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextField),
        'https://medium.com/@writer/clean-reading-abc123',
      );
      await tester.pump();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(openedTarget, 'https://medium.com/@writer/clean-reading-abc123');
      await unlockCubit.close();
    });

    testWidgets('FreadChipButton sizes to content inside Wrap and FreadHtmlBody separates paragraphs vertically', (tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(
        _localizedHost(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 360,
                child: Wrap(
                  spacing: 8,
                  children: [
                    FreadChipButton(label: 'rust', selected: false, onTap: () {}),
                    FreadChipButton(label: 'design', selected: false, onTap: () {}),
                  ],
                ),
              ),
              const FreadHtmlBody(
                html:
                    '<p>First paragraph block.</p><p>Second paragraph block.</p><blockquote><p>Quoted text block.</p></blockquote>',
                palette: ReaderPalette.dark,
                fontFamily: AppTypography.bodyFamily,
                fontSize: 17,
                lineHeight: 1.6,
              ),
            ],
          ),
        ),
      );
      await tester.pump();

      final rustSize = tester.getSize(find.widgetWithText(FreadChipButton, 'rust'));
      expect(rustSize.width, lessThan(150));

      final p1Rect = tester.getRect(
        find.textContaining('First paragraph block.', findRichText: true),
      );
      final p2Rect = tester.getRect(
        find.textContaining('Second paragraph block.', findRichText: true),
      );
      final quoteRect = tester.getRect(
        find.textContaining('Quoted text block.', findRichText: true),
      );
      expect(p2Rect.top - p1Rect.bottom, greaterThanOrEqualTo(15));
      expect(quoteRect.left - p1Rect.left, lessThan(25));
    });

    testWidgets('FreadHtmlBody renders links without underline and forwards tap URLs', (tester) async {
      _setPhoneViewport(tester);
      String? tappedUrl;
      await tester.pumpWidget(
        _localizedHost(
          FreadHtmlBody(
            html: '<p>Open <a href="https://example.com/docs">Expedia Tech</a> for details.</p>',
            palette: ReaderPalette.dark,
            fontFamily: AppTypography.bodyFamily,
            fontSize: 17,
            lineHeight: 1.6,
            onTapUrl: (url) => tappedUrl = url,
          ),
        ),
      );
      await tester.pump();

      TextStyle? resolvedStyle;
      GestureRecognizer? resolvedRecognizer;
      void walk(
        InlineSpan span,
        TextStyle? inheritedStyle,
        GestureRecognizer? inheritedRecognizer,
      ) {
        if (resolvedStyle != null) return;
        if (span is TextSpan) {
          final mergedStyle = inheritedStyle?.merge(span.style) ?? span.style;
          final recognizer = span.recognizer ?? inheritedRecognizer;
          if (span.text?.contains('Expedia Tech') ?? false) {
            resolvedStyle = mergedStyle;
            resolvedRecognizer = recognizer;
            return;
          }
          for (final child in span.children ?? const <InlineSpan>[]) {
            walk(child, mergedStyle, recognizer);
          }
        }
      }

      for (final richText in tester.widgetList<RichText>(find.byType(RichText))) {
        walk(richText.text, null, null);
        if (resolvedStyle != null) break;
      }

      expect(resolvedStyle, isNotNull);
      expect(resolvedStyle!.decoration, isNot(TextDecoration.underline));
      expect(resolvedStyle!.color, ReaderPalette.dark.link);
      expect(resolvedRecognizer, isA<TapGestureRecognizer>());
      (resolvedRecognizer! as TapGestureRecognizer).onTap?.call();
      expect(tappedUrl, 'https://example.com/docs');
    });

    test('buildArticleGalleryArgs opens the exact index even when src differs from data-zoom-src or mirror host', () {
      final article = ArticleEntity(
        slug: 'dev/multi-img',
        title: 'Multi Image Article',
        freediumUrl: 'https://freedium-mirror.cfd/dev/multi-img',
        fetchedAt: DateTime.utc(2026, 12, 11),
        imageUrl: 'https://freedium-mirror.cfd/img/medium/700/cover.png',
        images: const [
          ArticleImageEntity(
            url: 'https://freedium-mirror.cfd/img/medium/700/shot-1.png',
            fullUrl: 'https://freedium-mirror.cfd/img/medium/4000/shot-1.png',
          ),
          ArticleImageEntity(
            url: 'https://freedium-mirror.cfd/img/medium/700/shot-2.png',
            fullUrl: 'https://freedium-mirror.cfd/img/medium/4000/shot-2.png',
          ),
          ArticleImageEntity(
            url: 'https://freedium-mirror.cfd/img/medium/700/shot-3.png',
            fullUrl: 'https://freedium-mirror.cfd/img/medium/4000/shot-3.png',
          ),
        ],
      );

      // Tapping cover -> index 0
      expect(
        buildArticleGalleryArgs(
          article,
          tappedUrl: 'https://freedium-mirror.cfd/img/medium/700/cover.png',
        ).initialIndex,
        0,
      );
      // Tapping inline thumbnail src (700) when gallery stores fullUrl (4000) -> index 3 (last!)
      expect(
        buildArticleGalleryArgs(
          article,
          tappedUrl: 'https://freedium-mirror.cfd/img/medium/700/shot-3.png',
        ).initialIndex,
        3,
      );
      // Tapping inline image across a different mirror origin -> still resolves to index 2!
      expect(
        buildArticleGalleryArgs(
          article,
          tappedUrl: 'https://freedium.cfd/img/medium/1200/shot-2.png',
        ).initialIndex,
        2,
      );
    });

    testWidgets('FreadHtmlBody deduplicates dual-theme Freedium code blocks and copies code', (tester) async {
      _setPhoneViewport(tester);
      String? copiedText;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedText = (call.arguments as Map)['text'] as String?;
        }
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, null);
      });

      const html = '''
<div class="relative">
  <button data-code="final chat = await model.openChat();" class="code-copy-btn">copy</button>
  <div class="dark:hidden">
    <pre class="shiki github-light" style="background-color:#fff;color:#24292e"><code class="language-dart"><span class="line"><span style="color:#D73A49">final</span><span style="color:#24292E"> chat = </span><span style="color:#D73A49">await</span><span style="color:#24292E"> model.openChat();</span></span></code></pre>
  </div>
  <div class="hidden dark:block">
    <pre class="shiki github-dark" style="background-color:#24292e;color:#e1e4e8"><code class="language-dart"><span class="line"><span style="color:#F97583">final</span><span style="color:#E1E4E8"> chat = </span><span style="color:#F97583">await</span><span style="color:#E1E4E8"> model.openChat();</span></span></code></pre>
  </div>
</div>
''';

      await tester.pumpWidget(
        _localizedHost(
          const SingleChildScrollView(
            child: FreadHtmlBody(
              html: html,
              palette: ReaderPalette.dark,
              fontFamily: AppTypography.bodyFamily,
              fontSize: 17,
              lineHeight: 1.6,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Only the single dark-theme code block should be rendered (no duplicate white light box).
      expect(find.byIcon(TablerIcons.copy), findsOneWidget);
      expect(find.text('DART'), findsOneWidget);

      await tester.tap(find.byIcon(TablerIcons.copy));
      await tester.pump();

      expect(copiedText, 'final chat = await model.openChat();');
      expect(find.byIcon(TablerIcons.check), findsOneWidget);
      expect(find.text('Copied'), findsOneWidget);

      // Advance past the 2-second confirmation reset timer cleanly.
      await tester.pump(const Duration(seconds: 2));
      expect(find.byIcon(TablerIcons.copy), findsOneWidget);
    });

    testWidgets('FreadAvatar renders fallback initial when url is absent', (tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(
        _localizedHost(
          const FreadAvatar(
            name: 'Yuri Novicow',
            palette: ReaderPalette.dark,
          ),
        ),
      );
      await tester.pump();
      expect(find.text('Y'), findsOneWidget);
    });
  });

  group('Background-adaptive brand marks & wordmarks', () {
    String svgAssetName(WidgetTester tester, Finder finder) {
      final svg = tester.widget<SvgPicture>(finder);
      final loader = svg.bytesLoader as SvgAssetLoader;
      return loader.assetName;
    }

    testWidgets('FreadMark and FreadLogo pick light SVG on dark backgrounds and original SVG on white', (tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(
        _screenUtilApp(
          home: const Scaffold(
            body: Column(
              children: [
                FreadMark(key: Key('dark-mark')),
                FreadLogo(key: Key('dark-logo')),
                FreadWordmark(key: Key('dark-wordmark')),
                FreadTagline(key: Key('dark-tagline'), text: 'No walls.'),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('dark-mark')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.markLight.path,
      );
      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('dark-logo')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.logoLight.path,
      );

      final darkTagline = tester.widget<Text>(
        find.descendant(
          of: find.byKey(const Key('dark-tagline')),
          matching: find.byType(Text),
        ),
      );
      expect(darkTagline.style?.color, AppColors.primary);
      expect(
        _contrastRatio(darkTagline.style!.color!, AppColors.background),
        greaterThanOrEqualTo(4.5),
      );

      await tester.pumpWidget(
        _screenUtilApp(
          home: const Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: [
                FreadMark(key: Key('light-mark')),
                FreadLogo(key: Key('light-logo')),
                FreadWordmark(key: Key('light-wordmark')),
                FreadTagline(key: Key('light-tagline'), text: 'No walls.'),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('light-mark')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.mark.path,
      );
      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('light-logo')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.logo.path,
      );

      final lightWordmark = tester.widget<Text>(
        find.descendant(
          of: find.byKey(const Key('light-wordmark')),
          matching: find.byType(Text),
        ),
      );
      final spans = (lightWordmark.textSpan! as TextSpan).children!
          .cast<TextSpan>();
      expect(spans[0].style?.color, AppColors.background);
      expect(spans[1].style?.color, AppColors.paperText);
      expect(
        _contrastRatio(spans[0].style!.color!, Colors.white),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(spans[1].style!.color!, Colors.white),
        greaterThanOrEqualTo(4.5),
      );

      final lightTagline = tester.widget<Text>(
        find.descendant(
          of: find.byKey(const Key('light-tagline')),
          matching: find.byType(Text),
        ),
      );
      expect(lightTagline.style?.color, AppColors.paperText);
      expect(
        _contrastRatio(lightTagline.style!.color!, Colors.white),
        greaterThanOrEqualTo(4.5),
      );
    });

    testWidgets('FreadMark respects explicit FreadBrandVariant overrides', (tester) async {
      _setPhoneViewport(tester);
      await tester.pumpWidget(
        _screenUtilApp(
          home: const Scaffold(
            body: Column(
              children: [
                FreadMark(
                  key: Key('forced-original'),
                  variant: FreadBrandVariant.onLight,
                ),
                FreadMark(
                  key: Key('forced-light'),
                  variant: FreadBrandVariant.onDark,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('forced-original')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.mark.path,
      );
      expect(
        svgAssetName(
          tester,
          find.descendant(
            of: find.byKey(const Key('forced-light')),
            matching: find.byType(SvgPicture),
          ),
        ),
        Assets.brand.markLight.path,
      );
    });
  });

  group('Responsive ScreenUtil scaling & multi-viewport overflow', () {
    testWidgets('AppSetting & AppTypography scale proportionally across viewports without overflow', (tester) async {
      final viewports = <(String, Size, Size)>[
        ('compact', const Size(320, 568), const Size(375, 812)),
        ('baseline', const Size(375, 812), const Size(375, 812)),
        ('large', const Size(430, 932), const Size(375, 812)),
        ('landscape', const Size(812, 375), const Size(812, 375)),
      ];

      final recordedDisplaySizes = <String, double>{};
      final recordedMdWidths = <String, double>{};

      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const sampleCard = ArticleCardEntity(
        slug: 'dev/screenutil-check',
        title: 'Responsive Design Scaling Across Mobile Viewports',
        url: 'https://medium.com/@dev/screenutil-check',
        creator: 'Raka',
        collection: 'Engineering',
        excerpt: 'Checking typography and spacing across phone sizes.',
        readingTime: 5,
      );

      for (final (label, size, designSize) in viewports) {
        tester.view.physicalSize = Size(size.width * 2, size.height * 2);
        tester.view.devicePixelRatio = 2.0;

        await tester.pumpWidget(
          _screenUtilApp(
            key: ValueKey('responsive-$label'),
            designSize: designSize,
            home: Scaffold(
              body: Builder(
                builder: (_) {
                  recordedDisplaySizes[label] = AppTypography.display.fontSize!;
                  recordedMdWidths[label] = AppSpacing.mdW;
                  return SingleChildScrollView(
                    padding: AppSpacing.screenPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const FreadWordmark(size: 24),
                        Space.h(AppSpacing.sm),
                        FreadArticleCard(
                          card: sampleCard,
                          showImage: false,
                          isFavorite: true,
                          hasOffline: true,
                          onTap: () {},
                        ),
                        Space.h(AppSpacing.sm),
                        FreadSegmentedControl<int>(
                          values: const [0, 1, 2],
                          labels: const ['Quick', 'Deep', 'Corpus'],
                          selected: 0,
                          onChanged: (_) {},
                        ),
                        Space.h(AppSpacing.sm),
                        ReaderThemeSwatchRow(
                          selected: ReaderThemeMode.dark,
                          platformBrightness: Brightness.dark,
                          onChanged: (_) {},
                        ),
                        Space.h(AppSpacing.sm),
                        ReaderFontPickerRow(
                          selected: ReaderFontFamily.sans,
                          onChanged: (_) {},
                        ),
                      ],
                    ),
                  );
                },
              ),
              bottomNavigationBar: FreadNavigationBar(
                items: const [
                  FreadNavItem(
                    icon: TablerIcons.home,
                    activeIcon: TablerIcons.homeFilled,
                    label: 'Feed',
                  ),
                  FreadNavItem(
                    icon: TablerIcons.search,
                    activeIcon: TablerIcons.search,
                    label: 'Search',
                  ),
                  FreadNavItem(
                    icon: TablerIcons.bookmark,
                    activeIcon: TablerIcons.bookmarkFilled,
                    label: 'Library',
                  ),
                  FreadNavItem(
                    icon: TablerIcons.settings,
                    activeIcon: TablerIcons.settingsFilled,
                    label: 'Settings',
                  ),
                ],
                activeIndex: 0,
                onTap: (_) {},
                onCenterTap: () {},
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull, reason: 'Overflow in $label');
      }

      expect(recordedMdWidths['compact']!, lessThan(recordedMdWidths['baseline']!));
      expect(recordedMdWidths['baseline']!, lessThan(recordedMdWidths['large']!));
      expect(
        recordedDisplaySizes['compact']!,
        lessThan(recordedDisplaySizes['baseline']!),
      );
      expect(
        recordedDisplaySizes['baseline']!,
        lessThan(recordedDisplaySizes['large']!),
      );
    });

    testWidgets('OnboardingScreen renders all 3 Storyset illustrations cleanly across viewports', (tester) async {
      final viewports = <(String, Size, Size)>[
        ('compact', const Size(320, 568), const Size(375, 812)),
        ('baseline', const Size(375, 812), const Size(375, 812)),
        ('landscape', const Size(812, 375), const Size(812, 375)),
      ];

      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      for (final (label, size, designSize) in viewports) {
        tester.view.physicalSize = Size(size.width * 2, size.height * 2);
        tester.view.devicePixelRatio = 2.0;

        await tester.pumpWidget(
          _screenUtilApp(
            key: ValueKey('onboarding-$label'),
            designSize: designSize,
            locale: const Locale('id'),
            home: OnboardingScreen(key: ValueKey('screen-$label')),
          ),
        );
        await tester.pumpAndSettle();

        final expectedAssets = [
          Assets.illustrations.onboardingUnlock,
          Assets.illustrations.onboardingReading,
          Assets.illustrations.onboardingOffline,
        ];

        for (var i = 0; i < expectedAssets.length; i++) {
          final image = tester.widget<Image>(find.byType(Image).first);
          final provider = image.image as AssetImage;
          expect(
            provider.assetName,
            expectedAssets[i].path,
            reason: 'Expected slide $i illustration in $label',
          );
          expect(
            tester.takeException(),
            isNull,
            reason: 'Overflow on onboarding slide $i in $label',
          );
          if (i < expectedAssets.length - 1) {
            await tester.tap(find.text('Lanjut'));
            await tester.pumpAndSettle();
          }
        }
      }
    });
  });
}
