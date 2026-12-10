import 'package:fread/core/networks/result_handler.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';

abstract interface class FeedRepository {
  FutureResult<FeedSnapshotEntity> fetchSnapshot({bool refresh = false});

  FutureResult<FeedViewEntity> loadView({
    required FeedFilter filter,
    bool refresh = false,
  });

  FutureResult<FeedSnapshotEntity> readCachedSnapshot();

  FutureResult<FeedViewEntity> loadPage({
    required FeedFilter filter,
    required int page,
    bool refresh = false,
  });
}
