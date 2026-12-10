import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/library/library_cubit.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/extensions/state_ext.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:fread/routing/route_args.dart';
import 'package:fread/routing/router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Unified long-press action sheet shared by Feed, Search, Library, and Corpus.
Future<void> showArticleCardActionsSheet(
  BuildContext context, {
  required ArticleCardEntity card,
  bool showDownload = true,
  bool hasOffline = false,
  VoidCallback? onRemoveFavorite,
  VoidCallback? onRemoveOffline,
}) async {
  final library = context.read<LibraryCubit>();
  final favorite = library.state.current.isFavorite(card.slug);
  final l10n = context.l10n;
  final original = card.originalUrl?.isNotEmpty == true
      ? card.originalUrl!
      : card.url;

  await showFreadSheet<void>(
    context,
    title: card.title,
    children: [
      FreadSheetAction(
        icon: favorite ? TablerIcons.heartFilled : TablerIcons.heart,
        label: favorite ? l10n.unfavorite : l10n.favorite,
        destructive: favorite && onRemoveFavorite != null,
        onTap: () {
          Navigator.of(context).pop();
          if (favorite && onRemoveFavorite != null) {
            onRemoveFavorite();
          } else {
            library.toggleFavorite(card);
          }
        },
      ),
      if (showDownload)
        FreadSheetAction(
          icon: hasOffline ? TablerIcons.trash : TablerIcons.download,
          label: hasOffline ? l10n.removeOffline : l10n.download,
          onTap: () {
            Navigator.of(context).pop();
            if (hasOffline && onRemoveOffline != null) {
              onRemoveOffline();
            } else if (hasOffline) {
              library.removeOffline(card.slug);
            } else {
              context.router.push(
                ArticleRoute(
                  args: ArticlePageArgs(
                    target: card.url,
                    card: card,
                    source: card.source,
                    autoDownload: true,
                  ),
                ),
              );
            }
          },
        ),
      FreadSheetAction(
        icon: TablerIcons.share3,
        label: l10n.share,
        onTap: () {
          Navigator.of(context).pop();
          SharePlus.instance.share(
            ShareParams(text: original, subject: card.title),
          );
        },
      ),
      FreadSheetAction(
        icon: TablerIcons.copy,
        label: l10n.copyLink,
        onTap: () async {
          Navigator.of(context).pop();
          await Clipboard.setData(ClipboardData(text: original));
          if (context.mounted) showFreadSnackBar(context, l10n.linkCopied);
        },
      ),
      FreadSheetAction(
        icon: TablerIcons.externalLink,
        label: l10n.openOriginal,
        onTap: () async {
          Navigator.of(context).pop();
          final uri = Uri.tryParse(original);
          if (uri != null) {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }
        },
      ),
    ],
  );
}
