import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/api_client.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/sitemap_parser.dart';
import 'package:fread/core/utils/cancellation_token.dart';
import 'package:fread/core/utils/log_utils.dart';
import 'package:fread/domain/entities/search/search_entities.dart';
import 'package:path_provider/path_provider.dart';

int _corpusTempCounter = 0;

class CorpusCacheStore {
  CorpusCacheStore({required ApiClient apiClient, Directory? rootOverride})
    : _api = apiClient,
      _root = rootOverride;

  final ApiClient _api;
  Directory? _root;
  List<CorpusSitemapEntity>? _indexCache;
  DateTime? _indexFetchedAt;
  final Map<String, String> _dayFetchedAt = {};

  Future<Directory> _ensureRoot() async {
    final cached = _root;
    if (cached != null) {
      await Directory('${cached.path}/sitemaps').create(recursive: true);
      return cached;
    }
    final base = await getApplicationCacheDirectory();
    final root = Directory('${base.path}/fread/corpus');
    await root.create(recursive: true);
    await Directory('${root.path}/sitemaps').create(recursive: true);
    _root = root;
    return root;
  }

  Future<File> _file(String name) async {
    final root = await _ensureRoot();
    return File('${root.path}/$name');
  }

  Future<List<CorpusSitemapEntity>> index({
    bool refresh = false,
    CancellationToken? cancel,
  }) async {
    final now = DateTime.now();
    if (!refresh &&
        _indexCache != null &&
        _indexFetchedAt != null &&
        now.difference(_indexFetchedAt!) < Endpoint.sitemapIndexMemoryTtl) {
      return _indexCache!;
    }

    final file = await _file('index.xml');
    if (!refresh && await file.exists()) {
      final age = now.difference((await file.stat()).modified);
      if (age < Endpoint.sitemapIndexTtl) {
        final parsed = SitemapParser.index(await file.readAsString());
        _indexCache = parsed;
        _indexFetchedAt = now;
        return parsed;
      }
    }

    cancel?.throwIfCancelled();
    final dioCancel = CancelToken();
    cancel?.addListener(dioCancel.cancel);
    final result = await _api.getText(
      Endpoint.mediumSitemapIndex,
      timeout: Endpoint.corpusTimeout,
      cancelToken: dioCancel,
    );
    final xml = result.fold((failure) => throw failure, (value) => value);
    final parsed = SitemapParser.index(xml);
    if (parsed.isEmpty) {
      throw const ParseException('The sitemap index was empty or unreadable.');
    }
    await _writeAtomic(file, xml);
    _indexCache = parsed;
    _indexFetchedAt = now;
    await _writeMeta();
    return parsed;
  }

  Future<List<String>> dayUrls(
    CorpusSitemapEntity entry, {
    bool refresh = false,
    CancellationToken? cancel,
  }) async {
    final root = await _ensureRoot();
    final file = File('${root.path}/sitemaps/${entry.filename}');
    final stale = await _isDayStale(file, entry);
    if (!refresh && !stale) {
      return SitemapParser.day(await file.readAsString());
    }

    cancel?.throwIfCancelled();
    final dioCancel = CancelToken();
    cancel?.addListener(dioCancel.cancel);
    final result = await _api.getText(
      entry.url,
      timeout: Endpoint.corpusTimeout,
      cancelToken: dioCancel,
    );
    final xml = result.fold((failure) => throw failure, (value) => value);
    await _writeAtomic(file, xml);
    _dayFetchedAt[entry.filename] = DateTime.now().toUtc().toIso8601String();
    await _writeMeta();
    return SitemapParser.day(xml);
  }

  Future<bool> _isDayStale(File file, CorpusSitemapEntity entry) async {
    if (!await file.exists()) return true;
    final today = DateTime.now().toUtc();
    final entryDay = DateTime.utc(
      entry.day.year,
      entry.day.month,
      entry.day.day,
    );
    final todayDay = DateTime.utc(today.year, today.month, today.day);
    if (todayDay.difference(entryDay).inDays > 2) return false;
    final age = DateTime.now().difference((await file.stat()).modified);
    return age >= Endpoint.sitemapDayTtl;
  }

  Future<void> _writeMeta() async {
    try {
      final root = await _ensureRoot();
      final meta = File('${root.path}/meta.json');
      await _writeAtomic(
        meta,
        jsonEncode({
          'index_fetched_at': _indexFetchedAt?.toUtc().toIso8601String(),
          'day_fetched_at': Map<String, String>.of(_dayFetchedAt),
          'updated_at': DateTime.now().toUtc().toIso8601String(),
        }),
      );
    } catch (error) {
      AppLog.w('Could not write corpus meta.json', error);
    }
  }

  Future<void> _writeAtomic(File file, String content) async {
    final suffix =
        '${DateTime.now().microsecondsSinceEpoch}_${++_corpusTempCounter}';
    final temp = File('${file.path}.$suffix.tmp');
    try {
      await temp.writeAsString(content, flush: true);
      await temp.rename(file.path);
    } catch (_) {
      if (await temp.exists()) {
        try {
          await temp.delete();
        } catch (_) {}
      }
      rethrow;
    }
  }

  Future<({int files, int bytes})> stats() async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/sitemaps');
    if (!await folder.exists()) return (files: 0, bytes: 0);
    var count = 0;
    var bytes = 0;
    await for (final entity in folder.list()) {
      if (entity is File && !entity.path.endsWith('.tmp')) {
        count++;
        try {
          bytes += await entity.length();
        } catch (error) {
          AppLog.w('Could not measure ${entity.path}', error);
        }
      }
    }
    return (files: count, bytes: bytes);
  }

  Future<void> clear() async {
    final root = await _ensureRoot();
    final folder = Directory('${root.path}/sitemaps');
    if (await folder.exists()) await folder.delete(recursive: true);
    await folder.create(recursive: true);
    final index = File('${root.path}/index.xml');
    if (await index.exists()) await index.delete();
    final meta = File('${root.path}/meta.json');
    if (await meta.exists()) await meta.delete();
    _indexCache = null;
    _indexFetchedAt = null;
    _dayFetchedAt.clear();
  }
}
