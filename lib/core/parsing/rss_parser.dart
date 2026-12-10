import 'package:fread/core/constant/endpoint.dart';
import 'package:fread/core/networks/exceptions.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/feed/article_card_entity.dart';
import 'package:fread/domain/entities/feed/feed_entities.dart';
import 'package:fread/domain/enums/app_enums.dart';
import 'package:xml/xml.dart';

abstract final class RssParser {
  static List<ArticleCardEntity> parse(
    String xmlText, {
    String baseUrl = Endpoint.mirrorBase,
  }) {
    final XmlDocument document;
    try {
      document = XmlDocument.parse(xmlText);
    } on XmlException catch (error) {
      throw ParseException('Could not parse the RSS feed: ${error.message}');
    }

    final cleanBase = baseUrl.replaceAll(RegExp(r'/+$'), '');
    final cards = <ArticleCardEntity>[];
    for (final item in document.descendantElements.where(
      (element) => element.localName == 'item',
    )) {
      final title = cleanText(_childText(item, 'title'));
      final link = _childText(item, 'link').trim();
      if (link.isEmpty) continue;

      final guid = _childText(item, 'guid').trim();
      final slug = guid.isNotEmpty
          ? guid
          : link.replaceAll(RegExp(r'/+$'), '').split('/').last;
      final creator = cleanText(
        _childText(
          item,
          'creator',
          prefix: 'dc',
        ).ifEmpty(_childText(item, 'author')),
      );
      final pubRaw = _childText(item, 'pubDate').trim();
      final published = parseDateTime(pubRaw);
      final original = link.startsWith('$cleanBase/')
          ? link.substring(cleanBase.length + 1)
          : null;

      cards.add(
        ArticleCardEntity(
          slug: slug,
          title: title.ifEmpty('(untitled)'),
          url: link,
          excerpt: cleanText(_childText(item, 'description')),
          creator: creator,
          publishedAt: published,
          originalUrl: original,
          cardType: 'standard',
          source: ArticleSource.rss,
        ),
      );
    }
    return dedupeCards(cards);
  }

  static String _childText(
    XmlElement parent,
    String localName, {
    String? prefix,
  }) {
    for (final child in parent.childElements) {
      if (child.localName != localName) continue;
      if (prefix != null && child.name.prefix != prefix) continue;
      return child.innerText;
    }
    return '';
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}
