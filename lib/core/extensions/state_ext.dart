import 'package:fread/application/states/app/app_states.dart';
import 'package:fread/application/states/article/article_states.dart';
import 'package:fread/application/states/feed/feed_states.dart';
import 'package:fread/application/states/library/library_states.dart';
import 'package:fread/application/states/search/search_states.dart';
import 'package:fread/domain/entities/settings/settings_entities.dart';

extension AppSettingsStateExt on AppSettingsState {
  AppSettingsEntity get current => when(
    initial: (settings) => settings,
    loading: (settings) => settings,
    ready: (settings) => settings,
    failure: (_, settings) => settings,
  );
}

extension ReaderSettingsStateExt on ReaderSettingsState {
  ReaderPreferencesEntity get current => when(
    initial: (prefs) => prefs,
    ready: (prefs) => prefs,
    failure: (_, prefs) => prefs,
  );
}

extension LibraryStateExt on LibraryState {
  LibraryData get current => when(
    initial: (data) => data,
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    failure: (_, data) => data,
  );
}

extension MirrorStateExt on MirrorState {
  MirrorData get current => when(
    initial: (data) => data,
    loading: (data) => data,
    ready: (data) => data,
    failure: (_, data) => data,
  );
}

extension FeedStateExt on FeedState {
  FeedData get current => when(
    initial: () => const FeedData(),
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    offline: (data, _) => data,
    failure: (_, data) => data,
  );
}

extension ArticleStateExt on ArticleState {
  ArticleData get current => when(
    initial: () => const ArticleData(),
    loading: (data) => data,
    loaded: (data) => data,
    offline: (data) => data,
    failure: (_, data) => data,
  );
}

extension SearchStateExt on SearchState {
  SearchData get current => when(
    idle: (data) => data,
    running: (data) => data,
    completed: (data) => data,
    cancelled: (data) => data,
    failure: (_, data) => data,
  );
}

extension CorpusStateExt on CorpusState {
  CorpusData get current => when(
    idle: (data) => data,
    loading: (data) => data,
    loaded: (data) => data,
    empty: (data) => data,
    failure: (_, data) => data,
  );
}
