import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myrandomlibrary/services/book_metadata_service.dart';
import 'package:myrandomlibrary/services/google_books_service.dart';

const _volumePage = '''
<a href="https://books.google.es/books?id=VEg7nwEACAAJ&amp;hl=es">self</a>
<div id=book_other_versions_v>
<a href="https://books.google.com/books?id=3PXGrQEACAAJ&amp;source=gbs_book_other_versions_r&amp;cad=1"><img></a>
<a class="primary cresbdy" href="https://books.google.com/books?id=3PXGrQEACAAJ&amp;source=gbs_book_other_versions_r&amp;cad=1">Sorpréndeme</a>
<a href="https://books.google.com/books?id=nd6hAQAAQBAJ&amp;source=gbs_book_other_versions_r&amp;cad=1">Sorpréndeme</a>
</div>
<a href="https://books.google.com/books?id=zzzzzzzzzzzz&amp;source=gbs_similarbooks">similar</a>
''';

Map<String, dynamic> _volume(
  String id, {
  String title = 'Sorpréndeme',
  String language = 'es',
  String? description,
}) => {
  'id': id,
  'volumeInfo': {
    'title': title,
    'authors': ['Megan Maxwell'],
    'language': language,
    'industryIdentifiers': [
      {'type': 'ISBN_13', 'identifier': '9788408120827'},
    ],
    if (description != null) 'description': description,
    'imageLinks': {'thumbnail': 'http://books.google.com/thumb?id=$id'},
  },
};

void main() {
  test('reads the other edition IDs from a volume page', () {
    expect(GoogleBooksService.otherEditionIds(_volumePage, 'VEg7nwEACAAJ'), [
      '3PXGrQEACAAJ',
      'nd6hAQAAQBAJ',
    ]);
  });

  test('turns an HTML description into plain text', () {
    expect(
      GoogleBooksService.plainDescription(
        '<p><b>Megan Maxwell</b> nos presenta…</p><p>Björn &amp; Melania</p>',
      ),
      'Megan Maxwell nos presenta…\nBjörn & Melania',
    );
    expect(GoogleBooksService.plainDescription('<p> </p>'), isNull);
  });

  test('takes the description of another edition', () async {
    final requested = <String>[];
    final client = MockClient((request) async {
      final url = request.url;
      requested.add(url.path);
      if (url.host == 'books.google.com') {
        return http.Response(_volumePage, 200);
      }
      if (url.path == '/books/v1/volumes') {
        return http.Response(
          jsonEncode({
            'items': [_volume('VEg7nwEACAAJ')],
          }),
          200,
        );
      }
      if (url.path.endsWith('/3PXGrQEACAAJ')) {
        return http.Response(jsonEncode(_volume('3PXGrQEACAAJ')), 200);
      }
      if (url.path.endsWith('/nd6hAQAAQBAJ')) {
        return http.Response(
          jsonEncode(
            _volume(
              'nd6hAQAAQBAJ',
              description: '<p>Björn es un atractivo abogado</p>',
            ),
          ),
          200,
        );
      }
      // Open Library has nothing.
      return http.Response('{"docs": []}', 404);
    });

    final metadata = await http.runWithClient(
      () => BookMetadataService().fetchMetadata(
        title: 'Sorpréndeme',
        author: 'Megan Maxwell',
        language: 'Español',
      ),
      () => client,
    );

    expect(metadata!.description, 'Björn es un atractivo abogado');
    expect(
      metadata.bestCoverUrl,
      'https://books.google.com/thumb?id=VEg7nwEACAAJ',
    );
    expect(requested, contains('/books/v1/volumes/nd6hAQAAQBAJ'));
  });

  test('skips editions of another book or language', () async {
    final client = MockClient((request) async {
      final url = request.url;
      if (url.host == 'books.google.com') {
        return http.Response(_volumePage, 200);
      }
      if (url.path == '/books/v1/volumes') {
        return http.Response('{"items": []}', 200);
      }
      if (url.path.endsWith('/3PXGrQEACAAJ')) {
        return http.Response(
          jsonEncode(
            _volume('3PXGrQEACAAJ', title: 'Otro libro', description: 'No'),
          ),
          200,
        );
      }
      return http.Response(
        jsonEncode(
          _volume('nd6hAQAAQBAJ', language: 'it', description: 'Italiano'),
        ),
        200,
      );
    });

    final description = await http.runWithClient(
      () => GoogleBooksService().fetchDescriptionFromOtherEditions(
        'VEg7nwEACAAJ',
        title: 'Sorpréndeme',
        author: 'Megan Maxwell',
        languageCode: 'es',
      ),
      () => client,
    );

    expect(description, isNull);
  });

  test('follows the other editions of the volumes the search finds', () async {
    final client = MockClient((request) async {
      final url = request.url;
      if (url.host == 'books.google.com') {
        // The edition that was found (2021) has no "Other editions" list.
        final id = url.queryParameters['id'];
        return http.Response(id == 'VEg7nwEACAAJ' ? _volumePage : '', 200);
      }
      if (url.path == '/books/v1/volumes') {
        return http.Response(
          jsonEncode({
            'items': [_volume('v8qczgEACAAJ'), _volume('VEg7nwEACAAJ')],
          }),
          200,
        );
      }
      if (url.path.endsWith('/nd6hAQAAQBAJ')) {
        return http.Response(
          jsonEncode(_volume('nd6hAQAAQBAJ', description: 'Björn es')),
          200,
        );
      }
      return http.Response(jsonEncode(_volume('3PXGrQEACAAJ')), 200);
    });

    final description = await http.runWithClient(
      () => GoogleBooksService().fetchDescriptionFromOtherEditions(
        'v8qczgEACAAJ',
        title: 'Sorpréndeme',
        author: 'Megan Maxwell',
        languageCode: 'es',
      ),
      () => client,
    );

    expect(description, 'Björn es');
  });

  test('does not borrow the description of a sequel', () async {
    final client = MockClient((request) async {
      if (request.url.host == 'books.google.com') {
        return http.Response('', 200);
      }
      return http.Response(
        jsonEncode({
          'items': [
            _volume('dune', title: 'Dune'),
            _volume('messiah', title: 'Dune Messiah', description: 'Sequel'),
          ],
        }),
        200,
      );
    });

    final description = await http.runWithClient(
      () => GoogleBooksService().fetchDescriptionFromOtherEditions(
        'dune',
        title: 'Dune',
        author: 'Megan Maxwell',
        languageCode: 'es',
      ),
      () => client,
    );

    expect(description, isNull);
  });

  test(
    'borrows from an edition that writes the title without a colon',
    () async {
      final client = MockClient((request) async {
        if (request.url.host == 'books.google.com') {
          return http.Response('', 200);
        }
        return http.Response(
          jsonEncode({
            'items': [
              _volume('messiah', title: 'Dune Messiah', description: 'Paul'),
            ],
          }),
          200,
        );
      });

      final description = await http.runWithClient(
        () => GoogleBooksService().fetchDescriptionFromOtherEditions(
          'dune',
          title: 'Dune: Messiah',
          author: 'Megan Maxwell',
          languageCode: 'es',
        ),
        () => client,
      );

      expect(description, 'Paul');
    },
  );
}
