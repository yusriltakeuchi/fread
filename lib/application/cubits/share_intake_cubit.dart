import 'dart:async';
import 'dart:io';

import 'package:fread/application/states/app_states.dart';
import 'package:fread/core/cubit/safe_cubit.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/core/parsing/url_normalizer.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

/// Receives Android share intents. iOS is a documented v1 limitation.
class ShareIntakeCubit extends SafeCubit<ShareIntakeState> {
  ShareIntakeCubit() : super(const ShareIntakeState.none());

  StreamSubscription<List<SharedMediaFile>>? _subscription;

  Future<void> init() async {
    if (!Platform.isAndroid) return;
    try {
      final initial = await ReceiveSharingIntent.instance.getInitialMedia();
      _handle(initial);
      _subscription = ReceiveSharingIntent.instance.getMediaStream().listen(
        _handle,
        onError: (Object error) => AppLog.w('Share stream failed', error),
      );
    } catch (error) {
      AppLog.w('Share intake unavailable', error);
    }
  }

  void _handle(List<SharedMediaFile> files) {
    if (files.isEmpty) return;
    final text = files.first.path.trim();
    if (text.isEmpty) return;
    final rawUrl = extractFirstUrl(text);
    final url = UrlNormalizer.normalize(rawUrl ?? text);
    if (url == null) return;
    emit(ShareIntakeState.pending(url: url, rawText: text));
  }

  Future<void> consume() async {
    emit(const ShareIntakeState.none());
    if (!Platform.isAndroid) return;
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
