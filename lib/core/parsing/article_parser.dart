import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/devalue_parser.dart';
import 'package:fread/core/parsing/image_extractor.dart';
import 'package:fread/core/parsing/svelte_payload.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';

abstract final class ArticleParser {
  static ArticleEntity parse(
    String html, {
    required String path,
    String baseUrl = Endpoint.mirrorBase,
    String mirrorId = 'freedium',
  }) {
    Map<String, dynamic> pageData = const {};
    Map<String, dynamic> eager = const {};

    try {
      final kitData = extractKitData(html);
      for (final entry in kitData) {
        if (entry is! Map) continue;
        final candidate = entry['data'];
        if (candidate is Map &&
            (candidate.containsKey('eager') || candidate.containsKey('slug'))) {
          pageData = _map(candidate);
          break;
        }
      }
      eager = _map(pageData['eager']);
    } on DevalueException {
      pageData = const {};
      eager = const {};
    }

    final error = eager['error'];
    if (error is Map) {
      final status = parseCountValue(error['status']);
      final message = cleanText(error['message']).ifEmpty('Article not found');
      throw ArticleNotFoundException(
        message,
        status: status > 0 ? status : null,
      );
    }

    var articleRaw = _map(eager['article']);
    if (articleRaw.isEmpty) {
      try {
        final fallback = extractJsObject(html, 'article');
        articleRaw = _map(fallback);
      } on DevalueException {
        articleRaw = const {};
      }
    }

    var markdown = eager['markdown'] is String
        ? eager['markdown'] as String
        : '';
    if (markdown.trim().isEmpty) {
      try {
        markdown = extractJsString(html, 'markdown') ?? '';
      } on DevalueException {
        markdown = '';
      }
    }

    var bodyHtml = eager['html'] is String ? eager['html'] as String : '';
    if (bodyHtml.isEmpty) {
      try {
        bodyHtml = extractJsString(html, 'html') ?? '';
      } on DevalueException {
        bodyHtml = '';
      }
    }

    if (articleRaw.isEmpty &&
        markdown.trim().isEmpty &&
        bodyHtml.trim().isEmpty) {
      throw const ParseException(
        'Could not find the article payload. The page structure may have changed.',
      );
    }

    final originalUrl = cleanText(
      pageData['originalUrl'] ??
          articleRaw['url'] ??
          (path.startsWith('https://') ? path : ''),
    );
    final slug = cleanText(
      pageData['slug'] ?? articleRaw['slug'] ?? path,
    ).ifEmpty(path);

    final authors = <String>[];
    final authorsRaw = articleRaw['authors'];
    if (authorsRaw is List) {
      for (final author in authorsRaw) {
        if (author is Map) {
          final name = cleanText(author['name']);
          if (name.isNotEmpty) authors.add(name);
        } else if (author is String) {
          final name = cleanText(author);
          if (name.isNotEmpty) authors.add(name);
        }
      }
    }

    final toc = <TocEntryEntity>[];
    final tocRaw = articleRaw['tableOfContents'];
    if (tocRaw is List) {
      for (final entry in tocRaw) {
        if (entry is! Map) continue;
        final label = cleanText(entry['label'] ?? entry['title']);
        if (label.isEmpty) continue;
        toc.add(
          TocEntryEntity(
            id: cleanText(entry['id'] ?? entry['slug']).ifEmpty(label),
            label: label,
            level: parseCountValue(entry['level'], 1),
          ),
        );
      }
    }

    final base = baseUrl.replaceAll(RegExp(r'/+$'), '');
    final cleanMarkdown = stripImageHtml(markdown);
    final fetchedAt = DateTime.now().toUtc();

    return ArticleEntity(
      slug: slug,
      title: cleanText(articleRaw['title']).ifEmpty('(untitled)'),
      subtitle: cleanText(articleRaw['subtitle']),
      authors: authors,
      readingTime: cleanText(articleRaw['readingTime']),
      publishedAt: parseDateTime(
        articleRaw['publishedAt'] ?? articleRaw['date'],
      ),
      updatedAt: parseDateTime(articleRaw['updatedAt']),
      imageUrl: absoluteUrl(
        base,
        articleRaw['postImage'] ?? articleRaw['image'],
      ),
      isFree: articleRaw['isFree'] != false,
      tableOfContents: toc,
      markdown: cleanMarkdown,
      html: bodyHtml,
      images: extractArticleImages(bodyHtml, baseUrl: base),
      url: originalUrl,
      freediumUrl: '$base/$path',
      cacheStatus: cleanText(eager['cacheStatus']),
      mirrorId: mirrorId,
      fetchedAt: fetchedAt,
      contentHash: sha1
          .convert(utf8.encode('$bodyHtml${cleanMarkdown.trim()}'))
          .toString(),
    );
  }

  static Map<String, dynamic> _map(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, val) => MapEntry('$key', val));
    }
    return const {};
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
