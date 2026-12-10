# fread — Parser & Algorithm Specification (Rewrite Contract)

**Version:** 1.0.0  
**Status:** behavioral specification — **not an implementation**  
**Goal:** lock the semantics of every method rewritten from Python so the Dart implementation can be verified 1:1.

This document complements [SYSTEM_ANALYSIS.md](SYSTEM_ANALYSIS.md) (matrix) and [API_INTEGRATION.md](API_INTEGRATION.md) (I/O contract) with pseudocode, step order, and test vectors.

---

## 1. General Rules

1. Every parser function is **pure**: `String → Entity` or `String → Failure`, with no I/O.
2. All input is untrusted; no `!`, forced casts, or type assumptions are allowed.
3. All regexes use `RegExp(..., multiLine: false)` unless stated otherwise; `dotAll` only for HTML blocks.
4. All displayed text is cleaned (`cleanText`) and HTML-unescaped.
5. All dates are normalized to UTC.
6. All collections are deduped stably (first occurrence wins).
7. All failures return a `Failure` with the appropriate `code`; no exception leaks to a cubit.

---

## 2. `UrlNormalizer`

### 2.1 `normalize(raw) → String?`

```
if raw == null: return null
value = raw.trim()
if value.isEmpty: return null

# 1. Markdown link
m = firstMatch(r'\[[^\]]*\]\((https?://[^)\s]+)\)', caseInsensitive)
if m != null: value = m.group(1)
else if hasScheme(value):
    scheme = value.substring(0, value.indexOf(':')).lower
    if scheme not in {'http','https'}: return null
else if !value.contains('://'):
    value = 'https://' + value

# 2. Safety limits
if value.length > 4096: return null
if containsControlChars(value): return null

uri = Uri.tryParse(value)
if uri == null || !uri.hasScheme || scheme not in {'http','https'}: return null
if uri.userInfo.isNotEmpty: return null
if uri.hasPort && (uri.port <= 0 || uri.port > 65535): return null

host = uri.host.lower
if host.endsWith('.') : host = host[0..-1]
if !hostnameRegex.hasMatch(host): return null   # at least one dot

return uri.replace(scheme: lower, host: host).toString()
```

### 2.2 `canonicalize(raw) → String`

```
normalized = normalize(raw)
if normalized == null: return ''
uri = Uri.parse(normalized)
if uri.host.isEmpty: return ''

query = {}
for (k, v) in uri.queryParameters:
    if k.lower not in kTrackingParams: query[k] = v

return Uri(
  scheme: uri.scheme.lower,
  host: hostWithoutTrailingDot(uri.host.lower),
  port: uri.hasPort ? uri.port : null,
  path: uri.path,
  queryParameters: query.isEmpty ? null : query,
).toString()   # no fragment
```

`kTrackingParams` = `utm_source, utm_medium, utm_campaign, utm_term, utm_content, utm_id, mc_cid, mc_eid, fbclid, gclid, gclsrc, dclid, igshid, twclid, ytclid, _ga, ref, ref_src, ref_url, source, src, feature`.

### 2.3 `normalizeTarget(raw, baseUrl) → String` (reader-specific)

```
target = raw.trim().stripQuotes("'\"")
if empty: throw InvalidTarget('Give me a URL, freedium link, or post slug.')

if target.startsWith(baseUrl + '/'): target = target.substring(baseUrl.length + 1)
else if target.startsWith(baseUrl): target = target.substring(baseUrl.length).lstrip('/')
if target.startsWith('/'): target = target.lstrip('/')

if target.startsWith('http://') || target.startsWith('https://'): return target
if target.startsWith('freedium-mirror.cfd/'): return 'https://' + target
if !target.contains('/') && !target.contains('.'):
    if !RegExp(r'^[A-Za-z0-9_-]{4,}$').hasMatch(target):
        throw InvalidTarget('not a slug or URL')
    return target
if target.split('/').first.contains('.'): return 'https://' + target
if RegExp(r'^[\w@.%+-]+(?:/[\w@.%+~-]+)+$').hasMatch(target): return target
throw InvalidTarget('Could not understand target')
```

### 2.4 `toMirror(url, baseUrl) → String`

```
original = url.trim().stripQuotes()
if empty: throw InvalidTarget('Paste a Medium article URL to convert.')
if original.startsWith(baseUrl): return original
if !original.contains('://'):
    if original.startsWith('freedium-mirror.cfd/'): return 'https://' + original
    original = 'https://' + original.lstrip('/')

parts = Uri.parse(original)
if parts.host.isEmpty || !parts.host.contains('.'): throw InvalidTarget('Not a valid article URL')
cleaned = parts.removeFragment()
return '$baseUrl/$cleaned'
```

### 2.5 Test Vectors

| Input | Result |
| :--- | :--- |
| `"  'https://medium.com/@a/b'  "` | `https://medium.com/@a/b` |
| `https://medium.com/@a/b?utm_source=x&id=2#top` | `https://medium.com/@a/b?id=2` |
| `medium.com/@a/b` | `https://medium.com/@a/b` |
| `[title](https://medium.com/@a/b)` | `https://medium.com/@a/b` |
| `mailto:a@example.com` | `null` (not `https://mailto:...`) |
| `javascript:alert(1)` | `null` |
| `https://medium.com/@a/b<script>` | `null` (control chars / invalid host) |
| `fludev/post-37b73ebd4430` | path `fludev/post-37b73ebd4430` |
| `abcd` | slug `abcd` (target), **not** a convertible URL |
| `https://medium.com:99999/@a/b` | `null` |
| `https://user:pass@medium.com/@a/b` | `null` (userinfo) |
| `https://medium.com./@a/b` | `https://medium.com/@a/b` |

---

## 3. Devalue Parser

### 3.1 Supported Grammar

```
value      := object | array | string | number | identifier | 'void' value
object     := '{' (key ':' value (',' key ':' value)*)? ','? '}'
key        := '"' chars '"' | identifier
array      := '[' (value (',' value)*)? ','? ']'
string     := '"' (char | escape)* '"'
number     := '-'? digit+ ('.' digit+)? (('e'|'E') ('+'|'-')? digit+)?
identifier := true | false | null | undefined | NaN | Infinity | [A-Za-z_$][A-Za-z0-9_$]*
escape     := '\' ( '"' | '\' | '/' | 'b' | 'f' | 'n' | 'r' | 't' | 'v' | '0'
                    | 'x' hex{2} | 'u' hex{4} | newline )
```

### 3.2 `parseValue()` Algorithm

```
skipWhitespace()
c = peek()
switch c:
  '{' → parseObject()
  '[' → parseArray()
  '"' → parseString()
  '-' or digit → parseNumber()
  alpha or '_' or '$' → parseIdentifierValue()
  default → throw DevalueException('unexpected character', offset)
```

`parseIdentifierValue()`:
```
ident = parseIdentifier()
switch ident:
  'true' → true
  'false' → false
  'null','undefined','NaN','Infinity' → null
  'void' → parseValue(); return null
  default → ident   // tolerant, not a crash
```

`parseString()`:
- Only `"`.
- Escape map: `n → \n`, `t → \t`, `r → \r`, `b → \b`, `f → \f`, `v → \v`, `0 → \0`, `/ → /`, `" → "`, `\ → \`, newline → removed (line continuation).
- `\xHH` → `chr(int(HH,16))`; on failure → literal `\xHH`.
- `\uHHHH` → code unit; if a high surrogate `D800–DBFF` is followed by `\uDC00–DFFF` → merge into one code point.

`parseNumber()`: if it contains `.`/`e`/`E` → `double`, otherwise `int`.

`parseObject()`: keys may be strings or identifiers; values via `parseValue()`; trailing commas accepted.

`parseArray()`: trailing commas accepted.

**Errors** must include the `offset` and a ±30/50 character snippet.

### 3.3 `SveltePayload`

```
extractStreamed(html):
  for m in findAll(r'resolve\(\s*\d+\s*,\s*\(\)\s*=>\s*'):
      try:
          value = parseLiteral(html, m.end)
          if value is List and any(Map with 'items'): return value
      catch DevalueException: continue
  throw DevalueException('no streamed feed payload found')

extractKitData(html):
  start = find(r'kit\.start\(\s*app\s*,\s*element\s*,\s*\{')
  m = find(r'data\s*:\s*\[', from: start)
  value = parseLiteral(html, m.end - 1)   # start from '['
  if value is not List: throw
  return value

extractJsObject(html, key):
  m = find(r'(?<![\w$])' + escape(key) + r'\s*:\s*')
  return parseLiteral(html, m.end)

extractJsString(html, key):
  value = extractJsObject(html, key)
  return value is String ? value : null
```

---

## 4. `FeedParser`

### 4.1 `parseHome(html)`

```
unlocked = firstMatch(r'unlockedCount\s*:\s*(\d+)')?.toInt()

rawItems = []; rawRandom = []; isEmpty = false; backendError = null
try:
    payload = SveltePayload.extractStreamed(html)
    if payload is List and payload.isNotEmpty and payload[0] is Map:
        data = payload[0]
        rawItems = data['items'] ?? []
        rawRandom = data['randomItems'] ?? []
        isEmpty = data['isFeedEmpty'] == true
        backendError = data['backendError']?.toString()
catch DevalueException:
    rawItems = extractCardArrays(html)

items = rawItems.map(cardFromRaw).whereNotNull().dedupeBySlug()
random = rawRandom.map(cardFromRaw).whereNotNull().dedupeBySlug()

if items.isEmpty && !isEmpty:
    throw ParseFailure('home page did not contain any article cards')

return FeedSnapshot(items, random, unlocked, nowUtc, isEmpty, backendError)
```

### 4.2 `extractCardArrays(html)`

```
for m in findAll(r'(?<![\w$])items\s*:\s*\['):
    try:
        value = parseLiteral(html, m.end - 1)
        if value is List: return value
    catch: continue
return []
```

### 4.3 `cardFromRaw(raw, baseUrl)`

```
if raw is not Map: return null
cardType = raw['cardType'] ?? 'standard'
slug = (raw['slug'] ?? '').trim()
if cardType in {'quote','stat'} || slug.isEmpty: return null

collection = raw['collection'] is Map ? clean(raw['collection']['name']) : ''
return ArticleCard(
  slug: slug,
  title: clean(raw['title']).ifEmpty('(untitled)'),
  url: '$baseUrl/${slug.lstrip('/')}',
  excerpt: clean(raw['excerpt']),
  creator: clean(raw['creator']),
  collection: collection,
  readingTime: parseInt(raw['readingTime']),
  publishedAt: parseAny(raw['publishedAt']),
  imageUrl: absolute(baseUrl, raw['imageUrl']),
  cardType: cardType,
  source: feed,
)
```

---

## 5. `RssParser`

```
doc = XmlDocument.parse(xml)             # failure → ParseFailure
for item in doc.findAllElements('item'):
    link = text(item, 'link').trim()
    if link.isEmpty: continue
    guid = text(item, 'guid').trim()
    slug = guid.ifEmpty(link.rstrip('/').split('/').last)
    creator = clean(text(item, 'dc:creator') || text(item,'author'))
    pub = parseAny(text(item,'pubDate'))
    cards.add(ArticleCard(
      slug, title: clean(title).ifEmpty('(untitled)'), url: link,
      excerpt: clean(description), creator, publishedAt: pub,
      originalUrl: link.startsWith('$baseUrl/') ? link.substring(baseUrl+1) : null,
      source: rss))
return cards.dedupeBySlug()
```

---

## 6. `ArticleParser`

```
parse(html, path, baseUrl):
  pageData = {}; eager = {}
  try:
      for entry in SveltePayload.extractKitData(html):
          if entry is Map && entry['data'] is Map:
              candidate = entry['data']
              if 'eager' in candidate || 'slug' in candidate:
                  pageData = candidate; break
      eager = pageData['eager'] is Map ? pageData['eager'] : {}
  catch DevalueException:
      pageData = {}; eager = {}

  if eager['error'] is Map:
      throw ArticleNotFound(clean(eager.error['message']).ifEmpty('Article not found'),
                            status: parseIntOrNull(eager.error['status']))

  article = eager['article'] is Map ? eager['article'] : null
  if article == null:
      try: article = SveltePayload.extractJsObject(html, 'article')
      catch: article = null
  if article is not Map: article = {}

  markdown = eager['markdown'] is String && isNotBlank ? eager['markdown'] : ''
  if markdown.isEmpty:
      try: markdown = SveltePayload.extractJsString(html, 'markdown') ?? ''
      catch: markdown = ''

  bodyHtml = eager['html'] is String ? eager['html'] : ''
  if bodyHtml.isEmpty:
      try: bodyHtml = SveltePayload.extractJsString(html, 'html') ?? ''
      catch: bodyHtml = ''

  if article.isEmpty && markdown.isEmpty && bodyHtml.isEmpty:
      throw ParseFailure('Could not find the article payload.')

  originalUrl = pageData['originalUrl'] ?? article['url']
      ?? (path.startsWith('https://') ? 'https://$path' : '')
  slug = pageData['slug'] ?? article['slug'] ?? path

  authors = []
  for a in article['authors'] ?? []:
      if a is Map && clean(a['name']) nonEmpty: authors.add(clean(a['name']))
      else if a is String && clean(a) nonEmpty: authors.add(clean(a))

  return Article(
    slug, title: clean(article['title']).ifEmpty('(untitled)'),
    subtitle: clean(article['subtitle']), authors,
    readingTime: clean(article['readingTime']),
    publishedAt: parseAny(article['publishedAt'] ?? article['date']),
    updatedAt: parseAny(article['updatedAt']),
    imageUrl: absolute(baseUrl, article['postImage'] ?? article['image']),
    isFree: article['isFree'] ?? true,
    toc: article['tableOfContents'] ?? [],
    markdown: stripImageHtml(markdown),
    html: bodyHtml,
    images: ImageExtractor.extract(bodyHtml, baseUrl),
    url: originalUrl, freediumUrl: '$baseUrl/$path',
    cacheStatus: eager['cacheStatus'] ?? '',
  )
```

**Note:** each `toc` entry maps to a `TocEntryEntity`; entries without a `label` are dropped. If the TOC is empty, fall back to extracting `<h2 id>` headings → `TocEntryEntity(id, label, 2)`.

---

## 7. `ImageExtractor`

```
extract(bodyHtml, baseUrl):
  if bodyHtml.isEmpty: return []
  images = []; seen = {}; lastAnchor = ''; position = 0

  for m in findAll(r'<img\b([^>]*)>', caseInsensitive):
      attrs = parseAttributes(m.group(1))      # lower-case names
      source = attrs['src'] ?? attrs['data-src'] ?? ''
      if source.isEmpty || source.startsWith('data:'): continue

      className = (attrs['class'] ?? '').lower
      w = parseIntOrNull(attrs['width']); h = parseIntOrNull(attrs['height'])
      if className.contains('rounded-full') || className.contains('avatar'): continue
      if w != null && h != null && w <= 96 && h <= 96: continue

      full = attrs['data-zoom-src'] ?? source
      url = absolute(baseUrl, source)
      if url in seen: continue
      seen.add(url)

      alt = clean(attrs['alt'])
      if alt.lower in {'none','null','image'}: alt = ''

      tail = bodyHtml.substring(m.end)
      figureEnd = tail.lower.indexOf('</figure>')
      window = figureEnd != -1 ? tail[0..figureEnd] : tail[0..min(1500, len)]
      captionMatch = firstMatch(r'<figcaption[^>]*>(.*?)</figcaption>', window, dotAll)
      caption = captionMatch != null ? plainFragment(captionMatch.group(1)) : ''

      chunk = plainFragment(bodyHtml[position..m.start])
      if chunk.nonEmpty: lastAnchor = chunk.last(180)

      images.add(ArticleImage(
        url: url, fullUrl: absolute(baseUrl, full), alt, caption, anchor: lastAnchor))
      position = m.end

  return images
```

`parseAttributes` must support `"..."` and `'...'` values, plus attribute names containing `:`/`-`.

---

## 8. `MarkdownSplicer`

### 8.1 `normalize(text)`

```
text = replaceLinksWithLabel(text)     # ![alt](url) & [label](url) → label/alt
text = removeChars(text, '*_`#>')
text = collapseWhitespace(text)
return text.trim().casefold()
```

### 8.2 `normalizeWithMap(text)`

```
chars = []; positions = []
for i, ch in text:
    if ch in '*_`#>': continue
    if ch.isWhitespace:
        if chars.isEmpty || chars.last == ' ': continue
        chars.add(' '); positions.add(i)
    else:
        chars.add(ch); positions.add(i)
while chars.first == ' ':
    chars.removeFirst(); positions.removeFirst()
return (join(chars), positions)
```

### 8.3 `splice(articleMarkdown, images, urlMap)`

```
markdown = stripImageHtml(articleMarkdown)
(normalized, positions) = normalizeWithMap(markdown)
pieces = []; unplaced = []; cursor = 0; searchFrom = 0

for image in images:
    url = urlMap[image.url] ?? image.url
    alt = (image.caption || image.alt).trim
              .replace('[','(').replace(']',')').replace('\n',' ')
    marker = '\n\n![$alt]($url)\n\n'

    anchor = normalize(image.anchor)
    if anchor.isEmpty: pieces.add(marker); continue

    found = -1; used = 0
    for length in [70, 50, 35, 25, 15]:
        candidate = anchor.last(length)
        if candidate.isEmpty: continue
        found = normalized.indexOf(candidate, searchFrom)
        if found == -1: found = normalized.lastIndexOf(candidate)
        if found != -1: used = candidate.length; break

    if found == -1: unplaced.add(marker.trim); continue

    end = positions[min(found + used - 1, positions.length - 1)] + 1
    if end <= cursor:
        pieces.add(marker)                  # anchor identical to the previous image
    else:
        pieces.add(markdown[cursor..end]); pieces.add(marker); cursor = end
    searchFrom = max(searchFrom, found + used)

pieces.add(markdown[cursor..])
result = join(pieces)
if unplaced.nonEmpty:
    result = result.rstrip() + '\n\n### Images\n\n' + join('\n\n', unplaced) + '\n'
return result
```

### 8.4 `stripImageHtml(markdown)`

```
markdown = removeAll(r'<figure\b[^>]*>.*?</figure>', dotAll)
markdown = removeAll(r'<picture\b[^>]*>.*?</picture>', dotAll)
markdown = removeAll(r'<img\b[^>]*>', caseInsensitive)
markdown = replaceAll(r'\n{3,}', '\n\n')
return markdown.strip()
```

---

## 9. `SearchRanker`

```
termPattern(term) = RegExp(r'(?<!\w)' + escape(term))

blob(card) = [title, excerpt, creator, collection, slug]
             .filter(nonEmpty).join(' ').casefold()

matchesAll(text, terms):
    hay = text.casefold()
    return terms.every(t => termPattern(t).hasMatch(hay))

rank(cards, query):
    terms = query.casefold().splitWhitespace()
    if terms.isEmpty: return cards.map((c,0))
    results = []
    for card in cards:
        blob = blob(card)
        if !terms.every(t => termPattern(t).hasMatch(blob)): continue
        score = 0
        title = card.title.casefold; creator = card.creator.casefold
        collection = card.collection.casefold; excerpt = card.excerpt.casefold
        for term in terms:
            p = termPattern(term)
            if p.hasMatch(title): score += 6
            if p.hasMatch(creator): score += 3
            if p.hasMatch(collection): score += 2
            if p.hasMatch(excerpt): score += 1
            score += p.allMatches(blob).length
        results.add((card, score))
    results.sortBy(score desc, stable)
    return results
```

**Deep search:**
```
quick = rank(cards, query)
terms = query.casefold().splitWhitespace()
results = {card.slug: (card, score) for (card,score) in quick}
candidates = cards.take(max(1, deepLimit))    # 60
for card in pool(candidates, workers: 6):
    article = fetchArticle(card.url)           # failure → skip
    haystack = '${article.title}\n${article.markdown}'.casefold()
    if !matchesAll(haystack, terms): continue
    hits = sum(termPattern(t).allMatches(haystack).length for t in terms)
    previous = results[card.slug]?.score ?? 0
    results[card.slug] = (card, hits * 2 + previous)
return sortByScoreDesc(results.values)
```

---

## 10. Corpus

### 10.1 `index(refresh)`

```
if !refresh && memoryCache.age < 60m: return memoryCache
if !refresh && diskCache.exists && diskCache.age < 12h: raw = read(diskCache)
else: raw = httpGet(mediumSitemapIndex, timeout 60s); atomicWrite(diskCache, raw)

entries = []
for loc in findAll(r'<loc>\s*([^<\s]+)\s*</loc>', raw):
    if '/posts/' not in loc: continue
    day = dayFromUrl(loc)
    if day != null: entries.add(CorpusSitemap(loc, day))
entries.sortBy(day asc)
memoryCache = (now, entries)
return entries
```

### 10.2 `dayUrls(entry)`

```
path = cacheDir/sitemaps/{entry.filename}
if isStale(path, entry):
    raw = httpGet(entry.url); atomicWrite(path, raw)
else: raw = read(path)
return findAll(r'<loc>\s*([^<\s]+)\s*</loc>', raw)
```

`isStale`: missing → true; `entry.day < today` and the day is more than 2 days old → false (immutable); otherwise the file age is > 6 hours.

### 10.3 `slugText(url)`

```
path = Uri.parse(url).path.lstrip('/')
path = replaceAll(path, RegExp(r'[-_/]+'), ' ')
return path.trim()
```

### 10.4 `titleFromSlug(url)`

```
last = Uri.parse(url).path.split('/').last
last = replaceAll(last, RegExp(r'-[0-9a-f]{6,}$'), '')   # drop the Medium hash
last = replaceAll(last, RegExp(r'[-_]+'), ' ')
words = last.split(' ').where(nonEmpty)
return words.map(capitalize).join(' ')
```

### 10.5 `scan(criteria, progress)`

```
terms = criteria.query.casefold().splitWhitespace()
if terms.isEmpty: return []
patterns = terms.map(termPattern)
days = selectDays(criteria.since, criteria.until)
found = {}; scanned = 0; errors = 0; done = 0

for batch in pool(days, workers: 4):
    done++
    try: urls = dayUrls(batch)
    catch: errors++; urls = []
    scanned += urls.length

    # isolate: send List<String> + patterns as strings
    for url in urls:
        text = slugText(url)
        if !patterns.every(p => p.hasMatch(text)): continue
        if url in found: continue
        score = sum(p.allMatches(text).length)
        found[url] = CorpusHit(url, slug: path, title: titleFromSlug(url),
                               publishedAt: batch.day, score: score)

    if found.length > maxResults * 2:
        found = topByScore(found, maxResults)
    progress(done, days.length, scanned, found.length, errors)

return sortBy((-score, url)).take(maxResults)
```

### 10.6 `latest(since, until, limit)`

```
days = selectDays(since, until).reversed
found = []; seen = {}; scanned = 0; errors = 0
for entry in days:
    try: urls = dayUrls(entry)
    catch: errors++; urls = []
    scanned += urls.length
    for url in urls:
        if url in seen: continue
        seen.add(url)
        found.add(CorpusHit(url, slug, titleFromSlug(url), entry.day, 0))
        if found.length >= limit: return found
    progress(...)
return found
```

### 10.7 `hydrate(hits, query, limit)`

```
terms = query.casefold().splitWhitespace()
candidates = hits.take(limit)
results = []
for hit in pool(candidates, workers: 6):
    try: article = fetchArticle(hit.url)
    catch: continue
    haystack = '${article.title}\n${article.markdown}'.casefold()
    if terms.nonEmpty && !matchesAll(haystack, terms): continue
    bodyHits = sum(termPattern(t).allMatches(haystack).length)
    titleHits = terms.count(t => termPattern(t).hasMatch(article.title.casefold))
    score = hit.score + bodyHits + 3 * titleHits
    results.add(SearchResult(card: ArticleCard(
        slug: hit.slug, title: article.title,
        url: '${baseUrl}/${hit.url}', excerpt: article.subtitle
            ?? articleText(article).replaceAll('\n',' ').take(220),
        creator: article.authors.join(', '), readingTime: parseInt(article.readingTime),
        publishedAt: article.publishedAt ?? hit.publishedAt,
        imageUrl: article.imageUrl, originalUrl: article.url, source: corpus),
      score: score, verified: true))
return results.sortByScoreDesc()
```

---

## 11. Text Utilities

```
clean(value):
  if value == null: return ''
  text = unescapeHtml(value.toString())
  text = removeAll(r'<[^>]+>', text)
  text = replaceAll(r'\s+', ' ', text)
  return text.trim()

plainFragment(fragment):
  return clean(unescapeHtml(removeAll(r'<[^>]+>', fragment)))

toPlainText(markdown):
  markdown = replaceAll(r'!?\[([^\]]*)\]\([^)]*\)', '$1')
  markdown = removeAll(r'[*_`#>]')
  markdown = replaceAll(r'\n{3,}', '\n\n')
  return markdown.trim()

parseAny(value):
  if value == null: return null
  if value is int/double: return DateTime.fromMillisecondsSinceEpoch(value*1000, utc)
  text = value.toString().trim()
  if text.isEmpty: return null
  return DateTime.tryParse(text)?.toUtc()
      ?? parseRfc822(text)?.toUtc()
      ?? null
```

`parseRfc822` uses `intl`/a manual parser for `EEE, dd MMM yyyy HH:mm:ss Z`.

---

## 12. Determinism & Performance

| Rule | Reason |
| :--- | :--- |
| Stable dedupe by `slug` | Identical results on every run |
| Corpus sort by `(-score, url)` | Deterministic tie-break |
| Stable search sort (equal score → original order) | Consistent UX |
| Parse articles > 300 KB in an isolate | Avoid jank |
| Corpus scan in batches of 2,000 URLs per isolate | Avoid UI freeze |
| Regexes without nested quantifiers | Prevent catastrophic backtracking |
| URL input limit 4,096 chars | Prevent odd payloads |
| Image limit 15 MB | Prevent memory/disk blowup |
| Progress throttle 10×/second | Avoid excessive rebuilds |

---

## 13. Required Test Vectors

### 13.1 Devalue

| Input | Output |
| :--- | :--- |
| `{"a":1,"b":[true,null,"x"]}` | `{a:1, b:[true,null,"x"]}` |
| `"line\nnext"` | `line⏎next` |
| `"\uD83D\uDE00"` | `😀` |
| `void 0` | `null` |
| `NaN` | `null` |
| `{"a":1,}` | `{a:1}` |
| `[1,2,]` | `[1,2]` |
| `{"a":}` | `DevalueException` |
| `"unterminated` | `DevalueException` |

### 13.2 Feed

| Case | Expectation |
| :--- | :--- |
| `cardType=quote` | Dropped |
| `slug=""` | Dropped |
| `title=""` | `(untitled)` |
| `imageUrl="/x.jpg"` | `{base}/x.jpg` |
| `imageUrl="//cdn/x.jpg"` | `https://cdn/x.jpg` |
| `items` empty + `isFeedEmpty=true` | Valid snapshot, `isEmpty=true` |
| `items` empty without the flag | `ParseFailure` |

### 13.3 Images & Splicing

| Case | Expectation |
| :--- | :--- |
| `class="avatar rounded-full"` | Dropped |
| `width=64 height=64` | Dropped |
| `src="data:image/png..."` | Dropped |
| `<figcaption>Photo</figcaption>` | `caption="Photo"` |
| Anchor not found | Placed in `### Images` |
| Two images with the same anchor | Both in order, neither overwrites the other |

### 13.4 Search

| Query | Title | Result |
| :--- | :--- | :--- |
| `rust` | `Trust` | No match |
| `rust` | `Rust in production` | Match, +6 |
| `rust async` | `Rust and async` | Match (AND) |
| `rust async` | `Rust only` | No match |

### 13.5 Corpus

| Case | Expectation |
| :--- | :--- |
| URL `.../posts/2026/12/09/...` | `day=2026-12-09` |
| Sitemap without `/posts/` | Dropped |
| Daily sitemap error | `errors++`, scan continues |
| Results > 2× max | Trimmed to the top scores |
| Hydrate without tokens | Dropped |
| Successful hydrate | Real title + author + date |

---

## 14. Relation to Other Documents

- Entity shapes & fields: [DATA_MODELS.md](DATA_MODELS.md)
- Endpoints & error mapping: [API_INTEGRATION.md](API_INTEGRATION.md)
- Method matrix & risks: [SYSTEM_ANALYSIS.md](SYSTEM_ANALYSIS.md)
- UI behavior that consumes these algorithms: [FEATURES.md](FEATURES.md)