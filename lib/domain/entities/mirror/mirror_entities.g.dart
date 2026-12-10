// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mirror_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MirrorSourceEntity _$MirrorSourceEntityFromJson(Map<String, dynamic> json) =>
    _MirrorSourceEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      displayUrl: json['display_url'] as String,
      urlTemplate: json['url_template'] as String,
      aliases:
          (json['aliases'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      kind:
          $enumDecodeNullable(
            _$MirrorKindEnumMap,
            json['kind'],
            unknownValue: MirrorKind.native,
          ) ??
          MirrorKind.native,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MirrorSourceEntityToJson(_MirrorSourceEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'display_url': instance.displayUrl,
      'url_template': instance.urlTemplate,
      'aliases': instance.aliases,
      'kind': _$MirrorKindEnumMap[instance.kind]!,
      'order': instance.order,
    };

const _$MirrorKindEnumMap = {
  MirrorKind.native: 'native',
  MirrorKind.web: 'web',
};

_MirrorHealthEntity _$MirrorHealthEntityFromJson(Map<String, dynamic> json) =>
    _MirrorHealthEntity(
      mirrorId: json['mirror_id'] as String,
      status:
          $enumDecodeNullable(
            _$MirrorStatusEnumMap,
            json['status'],
            unknownValue: MirrorStatus.unknown,
          ) ??
          MirrorStatus.unknown,
      consecutiveFailures: (json['consecutive_failures'] as num?)?.toInt() ?? 0,
      lastSuccessAt: json['last_success_at'] == null
          ? null
          : DateTime.parse(json['last_success_at'] as String),
      lastFailureAt: json['last_failure_at'] == null
          ? null
          : DateTime.parse(json['last_failure_at'] as String),
      latencyMs: (json['latency_ms'] as num?)?.toInt(),
      lastErrorCode: $enumDecodeNullable(
        _$ErrorCodeEnumMap,
        json['last_error_code'],
        unknownValue: ErrorCode.unknown,
      ),
      lastErrorMessage: json['last_error_message'] as String?,
    );

Map<String, dynamic> _$MirrorHealthEntityToJson(_MirrorHealthEntity instance) =>
    <String, dynamic>{
      'mirror_id': instance.mirrorId,
      'status': _$MirrorStatusEnumMap[instance.status]!,
      'consecutive_failures': instance.consecutiveFailures,
      'last_success_at': ?instance.lastSuccessAt?.toIso8601String(),
      'last_failure_at': ?instance.lastFailureAt?.toIso8601String(),
      'latency_ms': ?instance.latencyMs,
      'last_error_code': ?_$ErrorCodeEnumMap[instance.lastErrorCode],
      'last_error_message': ?instance.lastErrorMessage,
    };

const _$MirrorStatusEnumMap = {
  MirrorStatus.healthy: 'healthy',
  MirrorStatus.degraded: 'degraded',
  MirrorStatus.down: 'down',
  MirrorStatus.unknown: 'unknown',
};

const _$ErrorCodeEnumMap = {
  ErrorCode.networkError: 'networkError',
  ErrorCode.networkTimeout: 'networkTimeout',
  ErrorCode.rateLimited: 'rateLimited',
  ErrorCode.mirrorUnavailable: 'mirrorUnavailable',
  ErrorCode.articleNotFound: 'articleNotFound',
  ErrorCode.parseFailed: 'parseFailed',
  ErrorCode.invalidUrl: 'invalidUrl',
  ErrorCode.offlineMissing: 'offlineMissing',
  ErrorCode.storageFull: 'storageFull',
  ErrorCode.cacheMiss: 'cacheMiss',
  ErrorCode.cancelled: 'cancelled',
  ErrorCode.shareUnsupported: 'shareUnsupported',
  ErrorCode.unknown: 'unknown',
};
