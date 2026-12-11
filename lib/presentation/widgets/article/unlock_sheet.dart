import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fread/application/cubits/unlock/unlock_cubit.dart';
import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/design_system/app_colors.dart';
import 'package:fread/core/design_system/app_spacing.dart';
import 'package:fread/core/design_system/app_typography.dart';
import 'package:fread/core/extensions/l10n_ext.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/presentation/widgets/common/fread_controls.dart';
import 'package:fread/presentation/widgets/feedback/fread_overlays.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tabler_icons_plus/tabler_icons_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens the focused Unlock URL bottom sheet triggered by the center `+` notch
/// button in [FreadNavigationBar].
Future<void> showUnlockSheet(
  BuildContext context, {
  required UnlockCubit unlockCubit,
  required ValueChanged<String> onOpen,
}) {
  unlockCubit.clearError();
  return showFreadCustomSheet<void>(
    context,
    title: context.l10n.unlockTitle,
    builder: (sheetContext) => BlocProvider<UnlockCubit>.value(
      value: unlockCubit,
      child: _UnlockSheetBody(
        onOpen: (target) {
          Navigator.of(sheetContext).pop();
          onOpen(target);
        },
      ),
    ),
  );
}

class _UnlockSheetBody extends StatefulWidget {
  const _UnlockSheetBody({required this.onOpen});

  final ValueChanged<String> onOpen;

  @override
  State<_UnlockSheetBody> createState() => _UnlockSheetBodyState();
}

class _UnlockSheetBodyState extends State<_UnlockSheetBody> {
  final _controller = TextEditingController();
  String? _clipboardMediumUrl;

  @override
  void initState() {
    super.initState();
    _sniffClipboard();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _sniffClipboard() async {
    try {
      final data = await Clipboard.getData('text/plain');
      final raw = data?.text?.trim();
      if (raw == null || raw.isEmpty) return;
      final candidate = extractFirstUrl(raw) ?? raw;
      final canonical = UrlNormalizer.canonicalize(candidate);
      if (canonical.isNotEmpty &&
          UrlNormalizer.isMediumOrMirrorUrl(canonical) &&
          mounted) {
        setState(() => _clipboardMediumUrl = canonical);
      }
    } catch (_) {
      // Clipboard access is best-effort.
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData('text/plain');
    final text = data?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    _controller.text = text;
    _controller.selection = TextSelection.collapsed(offset: text.length);
    context.read<UnlockCubit>().clearError();
  }

  void _submit([String? override]) {
    final raw = override ?? _controller.text;
    final target = context.read<UnlockCubit>().validate(raw);
    if (target == null) return;
    widget.onOpen(target);
  }

  Future<void> _copyMirror(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    showFreadSnackBar(context, context.l10n.linkCopied);
  }

  Future<void> _openBrowser(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<UnlockCubit, UnlockState>(
      builder: (context, unlock) {
        final hasError = unlock.maybeWhen(
          error: (_) => true,
          orElse: () => false,
        );
        final isLoading = unlock.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        final mirrorUrl = unlock.maybeWhen(
          valid: (_, mirror) => mirror,
          orElse: () => null,
        );

        return ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) {
            final hasText = value.text.trim().isNotEmpty;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_clipboardMediumUrl != null && !hasText) ...[
                  _ClipboardSuggestionPill(
                    url: _clipboardMediumUrl!,
                    label: l10n.pasteClipboardLink,
                    onTap: () => _submit(_clipboardMediumUrl),
                  ),
                  Space.h(AppSpacing.sm),
                ],
                FreadTextField(
                  controller: _controller,
                  autofocus: _clipboardMediumUrl == null,
                  hintText: l10n.unlockHint,
                  errorText: hasError ? l10n.invalidUrl : null,
                  prefixIcon: TablerIcons.link,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.go,
                  onChanged: (_) {
                    if (hasError) context.read<UnlockCubit>().clearError();
                  },
                  onSubmitted: (_) => _submit(),
                  suffix: hasText
                      ? IconButton(
                          tooltip: l10n.clear,
                          onPressed: () {
                            _controller.clear();
                            context.read<UnlockCubit>().clearError();
                          },
                          icon: Icon(
                            TablerIcons.x,
                            size: AppSetting.setWidth(17),
                          ),
                        )
                      : IconButton(
                          tooltip: l10n.paste,
                          onPressed: _pasteFromClipboard,
                          icon: Icon(
                            TablerIcons.clipboard,
                            size: AppSetting.setWidth(17),
                          ),
                        ),
                ),
                Space.h(AppSpacing.md),
                FreadButton(
                  label: l10n.open,
                  expand: true,
                  isLoading: isLoading,
                  onPressed: hasText ? _submit : null,
                ),
                if (mirrorUrl != null && mirrorUrl.isNotEmpty) ...[
                  Space.h(AppSpacing.xs),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        tooltip: l10n.copyMirrorLink,
                        onPressed: () => _copyMirror(mirrorUrl),
                        icon: Icon(
                          TablerIcons.copy,
                          size: AppSetting.setWidth(18),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.openInBrowser,
                        onPressed: () => _openBrowser(mirrorUrl),
                        icon: Icon(
                          TablerIcons.externalLink,
                          size: AppSetting.setWidth(18),
                        ),
                      ),
                      IconButton(
                        tooltip: l10n.shareMirror,
                        onPressed: () => SharePlus.instance.share(
                          ShareParams(text: mirrorUrl),
                        ),
                        icon: Icon(
                          TablerIcons.share3,
                          size: AppSetting.setWidth(18),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }
}

class _ClipboardSuggestionPill extends StatelessWidget {
  const _ClipboardSuggestionPill({
    required this.url,
    required this.label,
    required this.onTap,
  });

  final String url;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final preview = url.replaceFirst(RegExp(r'^https?://'), '');
    return Material(
      color: AppColors.surfaceContainer,
      borderRadius: AppRadius.mediumRadius,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.mediumRadius,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.smW,
            vertical: AppSetting.setHeight(10),
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.mediumRadius,
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            children: [
              Icon(
                TablerIcons.clipboard,
                size: AppSetting.setWidth(16),
                color: AppColors.primary,
              ),
              Space.w(AppSpacing.xs),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: AppTypography.label.copyWith(
                        fontSize: AppSetting.setFontSize(12),
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      preview,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.monoSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
