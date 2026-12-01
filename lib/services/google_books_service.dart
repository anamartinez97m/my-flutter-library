import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../model/book_metadata.dart';
import '../utils/metadata_match.dart';

/// Service for fetching book metadata from Google Books API
/// API Documentation: https://developers.google.com/books/docs/v1/using
class GoogleBooksService {
  static const googleBooksApiKey = String.fromEnvironment(
    'GOOGLE_BOOKS_API_KEY',
  );

  static const String _baseUrl =
      'https://www.googleapis.com/books/v1/volumes?key=$googleBooksApiKey';
  static const Duration _timeout = Duration(seconds: 10);

  // Rate limiting: Google Books allows ~1000 requests/day for free tier
  // We implement basic throttling to avoid hitting limits
  static DateTime? _lastRequestTime;
  static const Duration _minRequestInterval = Duration(milliseconds: 100);

  /// Fetch book metadata by ISBN
  /// Preferred method as ISBN provides most accurate results
  /// [language] - Optional language code to filter results (e.g., 'en', 'es')
  /// A result is accepted when it lists [isbn] among its identifiers, or
  /// otherwise when it matches [title] and [author].
  Future<BookMetadata?> fetchByIsbn(
    String isbn, {
    String? language,
    String? title,
    String? author,
  }) async {
    try {
      final cleanIsbn = MetadataMatch.cleanIsbn(isbn);
      if (cleanIsbn == null) {
        debugPrint('[GoogleBooks] Not an ISBN: $isbn');
        return null;
      }

      await _throttleRequest();

      // Build URL with optional language restriction
      String urlString = '$_baseUrl&q=isbn:$cleanIsbn&maxResults=5';
      if (language != null && language.isNotEmpty) {
        final langCode = languageCode(language);
        if (langCode != null) {
          urlString += '&langRestrict=$langCode';
          debugPrint('[GoogleBooks] Using language restriction: $langCode');
        }
      }
      final url = Uri.parse(urlString);
      debugPrint('[GoogleBooks] Fetching by ISBN: $cleanIsbn');

      final response = await http.get(url).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final items = data['items'] as List<dynamic>?;

        final candidates =
            (items ?? const []).whereType<Map<String, dynamic>>().toList();
        final bookData =
            _firstWhereOrNull(
              candidates,
              (item) => _identifiers(item).contains(cleanIsbn),
            ) ??
            (title == null
                ? null
                : _firstWhereOrNull(
                  candidates,
                  (item) => _matches(item, title, author),
                ));
        if (bookData != null) {
          final metadata = _parseGoogleBooksResponse(bookData);
          debugPrint(
            '[GoogleBooks] Successfully fetched by ISBN: ${metadata.title}',
          );
          return metadata;
        } else {
          debugPrint(
            '[GoogleBooks] No matching result for ISBN: $cleanIsbn '
            '(${candidates.length} results)',
          );
        }
      } else {
        debugPrint('[GoogleBooks] API error: ${response.statusCode}');
        debugPrint('[GoogleBooks] API error: ${response.body}');
      }
    } catch (e) {
      debugPrint('[GoogleBooks] Error fetching by ISBN: $e');
    }

    return null;
  }

  /// Fetch book metadata by title and author
  /// Fallback method when ISBN is not available
  /// [language] - Optional language code to filter results (e.g., 'en', 'es')
  Future<BookMetadata?> fetchByTitleAndAuthor(
    String title, {
    String? author,
    String? language,
  }) async {
    try {
      await _throttleRequest();

      if (title.trim().isEmpty) {
        debugPrint('[GoogleBooks] Invalid title');
        return null;
      }

      // Build query string
      String query = 'intitle:${_sanitizeQuery(title)}';
      if (author != null && author.trim().isNotEmpty) {
        query += '+inauthor:${_sanitizeQuery(author)}';
      }

      // Build URL with optional language restriction
      String urlString = '$_baseUrl&q=$query&maxResults=10';
      if (language != null && language.isNotEmpty) {
        final langCode = languageCode(language);
        if (langCode != null) {
          urlString += '&langRestrict=$langCode';
          debugPrint('[GoogleBooks] Using language restriction: $langCode');
        }
      }
      final url = Uri.parse(urlString);
      debugPrint('[GoogleBooks] Fetching by title/author: $query');

      final response = await http.get(url).timeout(_timeout);

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final items = data['items'] as List<dynamic>?;

        final matches =
            MetadataMatch.preferExactTitle(
              (items ?? const [])
                  .whereType<Map<String, dynamic>>()
                  .where((item) => _matches(item, title, author))
                  .toList(),
              title,
              _fullTitle,
            ).map(_parseGoogleBooksResponse).toList();
        if (matches.isNotEmpty) {
          // Among the editions of the same book, prefer the most complete one.
          final metadata =
              _firstWhereOrNull(matches, (m) => m.isComplete) ??
              _firstWhereOrNull(matches, (m) => m.hasDescription) ??
              matches.first;
          debugPrint(
            '[GoogleBooks] Successfully fetched by title/author: ${metadata.title}',
          );
          return metadata;
        } else {
          debugPrint(
            '[GoogleBooks] No result matching "$title" / "$author" '
            '(${items?.length ?? 0} results for: $query)',
          );
        }
      } else {
        debugPrint('[GoogleBooks] API error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('[GoogleBooks] Error fetching by title/author: $e');
    }

    return null;
  }

  /// Description of another edition of [volumeId] with the same [title] and
  /// [author] (and language, when [languageCode] is given).
  ///
  /// The API has no editions endpoint, so the IDs come from the "Other
  /// editions" list on the Google Books page of [volumeId] and of the other
  /// volumes a title + author search finds (not every page has the list).
  Future<String?> fetchDescriptionFromOtherEditions(
    String volumeId, {
    required String? title,
    String? author,
    String? languageCode,
  }) async {
    if (title == null || title.trim().isEmpty) return null;
    try {
      final sameBook = await _searchSameBook(title, author, languageCode);
      for (final item in sameBook) {
        final description = plainDescription(
          (item['volumeInfo'] as Map<String, dynamic>?)?['description']
              as String?,
        );
        if (description != null) {
          debugPrint('[GoogleBooks] Description taken from ${item['id']}');
          return description;
        }
      }

      final pages =
          <String>{
            volumeId,
            ...sameBook.map((item) => item['id']).whereType<String>(),
          }.take(_maxEditionPages).toList();
      final checked = {...pages};
      var fetched = 0;
      for (final pageId in pages) {
        await _throttleRequest();
        final page = await http
            .get(Uri.https('books.google.com', '/books', {'id': pageId}))
            .timeout(_timeout);
        if (page.statusCode != 200) {
          debugPrint('[GoogleBooks] Volume page error: ${page.statusCode}');
          continue;
        }
        final editionIds = otherEditionIds(page.body, pageId);
        debugPrint(
          '[GoogleBooks] Other editions of $pageId: ${editionIds.join(', ')}',
        );

        for (final id in editionIds) {
          if (!checked.add(id)) continue;
          if (fetched++ >= _maxOtherEditions) return null;
          final item = await _fetchVolume(id);
          if (item == null ||
              !_isOtherEdition(item, title, author, languageCode)) {
            continue;
          }
          final description = plainDescription(
            (item['volumeInfo'] as Map<String, dynamic>?)?['description']
                as String?,
          );
          if (description != null) {
            debugPrint('[GoogleBooks] Description taken from edition $id');
            return description;
          }
        }
      }
    } catch (e) {
      debugPrint('[GoogleBooks] Error fetching other editions: $e');
    }
    return null;
  }

  static const _maxEditionPages = 3;
  static const _maxOtherEditions = 4;

  /// Volumes matching [title] and [author] in a title + author search.
  Future<List<Map<String, dynamic>>> _searchSameBook(
    String title,
    String? author,
    String? languageCode,
  ) async {
    await _throttleRequest();
    var query = 'intitle:${_sanitizeQuery(title)}';
    if (author != null && author.trim().isNotEmpty) {
      query += '+inauthor:${_sanitizeQuery(author)}';
    }
    var urlString = '$_baseUrl&q=$query&maxResults=10';
    if (languageCode != null) urlString += '&langRestrict=$languageCode';
    final response = await http.get(Uri.parse(urlString)).timeout(_timeout);
    if (response.statusCode != 200) {
      debugPrint('[GoogleBooks] API error: ${response.statusCode}');
      return const [];
    }
    final data = json.decode(response.body) as Map<String, dynamic>;
    return (data['items'] as List<dynamic>? ?? const [])
        .whereType<Map<String, dynamic>>()
        .where((item) => _isOtherEdition(item, title, author, languageCode))
        .toList();
  }

  /// Whether [item] is another edition of the book, not a related title such
  /// as a sequel, so its description can be borrowed.
  bool _isOtherEdition(
    Map<String, dynamic> item,
    String title,
    String? author,
    String? languageCode,
  ) =>
      _matches(item, title, author) &&
      (MetadataMatch.titleIsExact(
            title,
            (item['volumeInfo'] as Map<String, dynamic>?)?['title'] as String?,
          ) ||
          MetadataMatch.wholeTitleIs(title, _fullTitle(item))) &&
      _languageMatches(item, languageCode);

  Future<Map<String, dynamic>?> _fetchVolume(String id) async {
    await _throttleRequest();
    final response = await http
        .get(
          Uri.https('www.googleapis.com', '/books/v1/volumes/$id', {
            if (googleBooksApiKey.isNotEmpty) 'key': googleBooksApiKey,
          }),
        )
        .timeout(_timeout);
    if (response.statusCode != 200) {
      debugPrint('[GoogleBooks] API error: ${response.statusCode}');
      return null;
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }

  bool _languageMatches(Map<String, dynamic> item, String? languageCode) {
    final volumeInfo = item['volumeInfo'] as Map<String, dynamic>? ?? {};
    final volumeLanguage =
        (volumeInfo['language'] as String?)?.split('-').first;
    return languageCode == null ||
        volumeLanguage == null ||
        volumeLanguage.toLowerCase() == languageCode;
  }

  /// Volume IDs in the "Other editions" list of a Google Books volume page.
  @visibleForTesting
  static List<String> otherEditionIds(String html, String volumeId) {
    final ids = <String>{};
    for (final match in RegExp(
      r'books\?id=([\w-]+)[^"]*gbs_book_other_versions',
    ).allMatches(html)) {
      ids.add(match.group(1)!);
    }
    ids.remove(volumeId);
    return ids.toList();
  }

  /// Volume descriptions fetched by ID are HTML; search results are not.
  @visibleForTesting
  static String? plainDescription(String? description) {
    if (description == null) return null;
    final text =
        description
            .replaceAll(RegExp(r'<br\s*/?>|</p>', caseSensitive: false), '\n')
            .replaceAll(RegExp(r'<[^>]+>'), '')
            .replaceAll('&nbsp;', ' ')
            .replaceAll('&quot;', '"')
            .replaceAll('&#39;', "'")
            .replaceAll('&lt;', '<')
            .replaceAll('&gt;', '>')
            .replaceAll('&amp;', '&')
            .replaceAll(RegExp(r'\n{3,}'), '\n\n')
            .trim();
    return text.isEmpty ? null : text;
  }

  /// Parse Google Books API response into BookMetadata
  BookMetadata _parseGoogleBooksResponse(Map<String, dynamic> bookData) {
    final volumeInfo = bookData['volumeInfo'] as Map<String, dynamic>? ?? {};
    final imageLinks = volumeInfo['imageLinks'] as Map<String, dynamic>?;
    final industryIdentifiers =
        volumeInfo['industryIdentifiers'] as List<dynamic>?;

    // Extract ISBNs
    String? isbn10;
    String? isbn13;
    if (industryIdentifiers != null) {
      for (var identifier in industryIdentifiers) {
        final type = identifier['type'] as String?;
        final value = identifier['identifier'] as String?;
        if (type == 'ISBN_10') isbn10 = value;
        if (type == 'ISBN_13') isbn13 = value;
      }
    }

    // Extract cover images (Google Books provides multiple sizes)
    // Replace http:// with https:// for security
    String? secureUrl(String? url) {
      if (url == null) return null;
      return url.replaceFirst('http://', 'https://');
    }

    // Get description
    final description = volumeInfo['description'] as String?;

    // Extract publication year
    final publishedDate = volumeInfo['publishedDate'] as String?;
    int? publishedYear;
    if (publishedDate != null && publishedDate.length >= 4) {
      publishedYear = int.tryParse(publishedDate.substring(0, 4));
    }

    return BookMetadata(
      title: volumeInfo['title'] as String?,
      authors: (volumeInfo['authors'] as List<dynamic>?)?.cast<String>(),
      description: description,
      isbn10: isbn10,
      isbn13: isbn13,
      publishedYear: publishedYear,
      pageCount: volumeInfo['pageCount'] as int?,
      publisher: volumeInfo['publisher'] as String?,
      language: volumeInfo['language'] as String?,
      smallThumbnailUrl: secureUrl(imageLinks?['smallThumbnail'] as String?),
      thumbnailUrl: secureUrl(imageLinks?['thumbnail'] as String?),
      coverUrl: secureUrl(imageLinks?['small'] as String?),
      mediumCoverUrl: secureUrl(imageLinks?['medium'] as String?),
      largeCoverUrl: secureUrl(imageLinks?['large'] as String?),
      source: 'google_books',
      googleVolumeId: bookData['id'] as String?,
      fetchedAt: DateTime.now(),
    );
  }

  Set<String> _identifiers(Map<String, dynamic> item) {
    final volumeInfo = item['volumeInfo'] as Map<String, dynamic>? ?? {};
    final identifiers = volumeInfo['industryIdentifiers'] as List<dynamic>?;
    return {
      for (final identifier in identifiers ?? const [])
        if (identifier is Map &&
            MetadataMatch.cleanIsbn(identifier['identifier'] as String?) !=
                null)
          MetadataMatch.cleanIsbn(identifier['identifier'] as String?)!,
    };
  }

  bool _matches(Map<String, dynamic> item, String title, String? author) {
    final volumeInfo = item['volumeInfo'] as Map<String, dynamic>? ?? {};
    return MetadataMatch.isSameBook(
      expectedTitle: title,
      expectedAuthor: author,
      candidateTitle: volumeInfo['title'] as String?,
      candidateSubtitle: volumeInfo['subtitle'] as String?,
      candidateAuthors:
          (volumeInfo['authors'] as List<dynamic>?)
              ?.whereType<String>()
              .toList(),
    );
  }

  String _fullTitle(Map<String, dynamic> item) {
    final volumeInfo = item['volumeInfo'] as Map<String, dynamic>? ?? {};
    return [
      volumeInfo['title'],
      volumeInfo['subtitle'],
    ].whereType<String>().join(': ');
  }

  T? _firstWhereOrNull<T>(Iterable<T> items, bool Function(T) test) {
    for (final item in items) {
      if (test(item)) return item;
    }
    return null;
  }

  /// Sanitize query string for URL encoding
  String _sanitizeQuery(String query) {
    return Uri.encodeComponent(query.trim());
  }

  /// Throttle requests to respect rate limits
  Future<void> _throttleRequest() async {
    if (_lastRequestTime != null) {
      final elapsed = DateTime.now().difference(_lastRequestTime!);
      if (elapsed < _minRequestInterval) {
        await Future.delayed(_minRequestInterval - elapsed);
      }
    }
    _lastRequestTime = DateTime.now();
  }

  /// Map book language codes to Google Books API language codes
  /// Returns null if language is not supported or unknown
  static String? languageCode(String language) {
    final normalized = language.toLowerCase().trim();

    // Common language mappings
    const languageMap = {
      // English variants
      'english': 'en',
      'inglés': 'en',
      'ingles': 'en',
      'en': 'en',

      // Spanish variants
      'spanish': 'es',
      'español': 'es',
      'espanol': 'es',
      'es': 'es',

      // French variants
      'french': 'fr',
      'français': 'fr',
      'francais': 'fr',
      'fr': 'fr',

      // German variants
      'german': 'de',
      'deutsch': 'de',
      'alemán': 'de',
      'aleman': 'de',
      'de': 'de',

      // Italian variants
      'italian': 'it',
      'italiano': 'it',
      'it': 'it',

      // Portuguese variants
      'portuguese': 'pt',
      'português': 'pt',
      'portugues': 'pt',
      'pt': 'pt',

      // Japanese variants
      'japanese': 'ja',
      'japonés': 'ja',
      'japones': 'ja',
      'ja': 'ja',

      // Chinese variants
      'chinese': 'zh',
      'chino': 'zh',
      'zh': 'zh',

      // Russian variants
      'russian': 'ru',
      'ruso': 'ru',
      'ru': 'ru',

      // Korean variants
      'korean': 'ko',
      'coreano': 'ko',
      'ko': 'ko',

      'catalan': 'ca',
      'català': 'ca',
      'ca': 'ca',

      'dutch': 'nl',
      'nederlands': 'nl',
      'nl': 'nl',
    };

    return languageMap[normalized];
  }
}
