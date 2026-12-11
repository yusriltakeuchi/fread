import 'dart:async';
import 'dart:io';

import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/storage/app_preferences.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

/// Receives Android and iOS share intents (`API_INTEGRATION.md §9`).
class ShareIntakeCubit extends SafeCubit<ShareIntakeState> {
  ShareIntakeCubit({AppPreferences? prefs})
    : super(const ShareIntakeState.none()) {
    _prefs = prefs;
  }

  late final AppPreferences? _prefs;
  StreamSubscription<List<SharedMediaFile>>? _subscription;

  Future<void> init() async {
    if (!Platform.isAndroid && !Platform.isIOS) return;
    try {
      final initial = await ReceiveSharingIntent.instance.getInitialMedia();
      // Always reset immediately after reading the initial intent (`API_INTEGRATION.md §9`).
      await ReceiveSharingIntent.instance.reset();
      if (initial.isNotEmpty) {
        await handleShare(initial.first.path, fromLaunchIntent: true);
      }
      _subscription = ReceiveSharingIntent.instance.getMediaStream().listen(
        (files) {
          if (files.isNotEmpty) {
            handleShare(files.first.path, fromLaunchIntent: false);
          }
        },
        onError: (Object error) => AppLog.w('Share stream failed', error),
      );
    } catch (error) {
      AppLog.w('Share intake unavailable', error);
    }
  }

  /// Processes raw shared text. Exposed for deterministic unit testing.
  Future<void> handleShare(
    String? raw, {
    bool fromLaunchIntent = false,
  }) async {
    final text = (raw ?? '').trim();
    if (text.isEmpty) return;

    final extracted = extractFirstUrl(text);
    final canonical = UrlNormalizer.canonicalize(extracted ?? text);
    if (canonical.isEmpty || !UrlNormalizer.isMediumOrMirrorUrl(canonical)) {
      emit(ShareIntakeState.invalid(rawText: text));
      return;
    }

    // Android re-delivers launch intents on process restore; dedupe against
    // `lastSharedUrl` (`API_INTEGRATION.md §9`).
    if (fromLaunchIntent && _prefs?.lastSharedUrl == canonical) {
      return;
    }
    await _prefs?.setLastSharedUrl(canonical);
    emit(ShareIntakeState.pending(url: canonical, rawText: text));
  }

  Future<void> consume() async {
    emit(const ShareIntakeState.none());
    if (!Platform.isAndroid && !Platform.isIOS) return;
    try {
      await ReceiveSharingIntent.instance.reset();
    } catch (error) {
      AppLog.w('Could not reset share intent', error);
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
