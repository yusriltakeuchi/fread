import 'package:freezed_annotation/freezed_annotation.dart';

part 'pagination_entity.freezed.dart';

@freezed
abstract class PaginationEntity<T> with _$PaginationEntity<T> {
  const PaginationEntity._();

  const factory PaginationEntity({
    required List<T> items,
    @Default(1) int page,
    @Default(20) int perPage,
    @Default(0) int total,
  }) = _PaginationEntity<T>;

  int get totalPages => perPage <= 0 ? 0 : (total + perPage - 1) ~/ perPage;

  bool get hasNext => page < totalPages;

  bool get hasPrev => page > 1;

  int get startIndex => total == 0 ? 0 : (page - 1) * perPage + 1;
}
