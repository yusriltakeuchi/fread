import 'dart:async';

import 'package:fread/core/utils/cancellation_token.dart';

/// Runs async work with a fixed concurrency and optional cancellation.
///
/// A failing item is skipped (the caller records its own error count) so one
/// bad sitemap or article never kills a whole scan.
Future<List<T>> runWorkerPool<T>({
  required List<T> items,
  required int workers,
  required Future<void> Function(T item) task,
  CancellationToken? cancel,
}) async {
  if (items.isEmpty) return const [];
  final safeWorkers = workers.clamp(1, items.length);
  var index = 0;

  Future<void> worker() async {
    while (true) {
      if (cancel?.isCancelled ?? false) return;
      final current = index;
      if (current >= items.length) return;
      index = current + 1;
      try {
        await task(items[current]);
      } catch (_) {
        // Individual failures are counted by the caller.
      }
    }
  }

  await Future.wait(List.generate(safeWorkers, (_) => worker()));
  return items;
}

/// Maps items concurrently while preserving input order.
Future<List<R>> mapWorkerPool<T, R>({
  required List<T> items,
  required int workers,
  required Future<R> Function(T item) task,
  CancellationToken? cancel,
}) async {
  if (items.isEmpty) return <R>[];
  final results = List<R?>.filled(items.length, null);
  var index = 0;
  final safeWorkers = workers.clamp(1, items.length);

  Future<void> worker() async {
    while (true) {
      if (cancel?.isCancelled ?? false) return;
      final current = index;
      if (current >= items.length) return;
      index = current + 1;
      try {
        results[current] = await task(items[current]);
      } catch (_) {
        results[current] = null;
      }
    }
  }

  await Future.wait(List.generate(safeWorkers, (_) => worker()));
  return results.whereType<R>().toList();
}
