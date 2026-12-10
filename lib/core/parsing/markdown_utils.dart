import 'package:fread/core/parsing/markdown_image_splicer.dart';
import 'package:fread/core/parsing/text_utils.dart';
import 'package:fread/domain/entities/article/article_entities.dart';

export 'package:fread/core/parsing/text_utils.dart'
    show markdownToText, stripImageHtml;

/// Formats an [ArticleEntity] as Markdown, optionally splicing image markers
/// and prepending YAML frontmatter (`FR-165`).
String formatArticleMarkdown(
  ArticleEntity article, {
  bool includeImages = true,
  bool includeMetadata = false,
  Map<String, String> urlMap = const {},
}) {
  final buffer = StringBuffer();
  if (includeMetadata) {
    buffer.writeln('---');
    buffer.writeln('title: ${_yamlEscape(article.title)}');
    if (article.authors.isNotEmpty) {
      buffer.writeln(
        'authors: [${article.authors.map(_yamlEscape).join(', ')}]',
      );
    }
    if (article.publishedAt != null) {
      buffer.writeln(
        'published_at: ${article.publishedAt!.toUtc().toIso8601String()}',
      );
    }
    if (article.url.isNotEmpty) {
      buffer.writeln('original_url: ${_yamlEscape(article.url)}');
    }
    buffer.writeln('mirror: ${_yamlEscape(article.mirrorId)}');
    buffer.writeln('---');
    buffer.writeln();
  }

  buffer.writeln('# ${article.title}');
  buffer.writeln();

  final rawBody = article.markdown.trim().isNotEmpty
      ? article.markdown
      : article.html;
  final body = includeImages && article.images.isNotEmpty
      ? markdownWithImages(
          markdown: rawBody,
          images: article.images
              .map(
                (img) => (
                  url: img.url,
                  alt: img.alt,
                  caption: img.caption,
                  anchor: img.anchor,
                ),
              )
              .toList(),
          urlMap: urlMap,
        )
      : stripImageHtml(rawBody);

  buffer.write(body);
  return buffer.toString().trimRight();
}

String _yamlEscape(String value) {
  final escaped = value.replaceAll(r'\', r'\\').replaceAll('"', r'\"');
  return '"$escaped"';
}
