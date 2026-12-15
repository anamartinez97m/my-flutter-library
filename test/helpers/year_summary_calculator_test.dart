import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myrandomlibrary/helpers/year_summary_calculator.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/model/book.dart';
import 'package:myrandomlibrary/model/book_rating_field.dart';
import 'package:myrandomlibrary/model/read_date.dart';
import 'package:myrandomlibrary/model/reading_session.dart';
import 'package:myrandomlibrary/screens/year_summary_screen.dart';
import 'package:myrandomlibrary/screens/year_summary_share_screen.dart';

Book _makeBook({
  required int id,
  required String name,
  String? author,
  String? genre,
  String? trope,
  int? pages,
  String? language,
  String? format,
  String? editorial,
  String? place,
  String? saga,
  String? formatSaga,
  double? rating,
  int? pubYear,
  int? readCount,
  String? status = 'Yes',
  bool isTandem = false,
  bool isBundle = false,
  int? bundleCount,
  String? bundleTitles,
  String? bundlePages,
  String? bundleAuthors,
  String? bundlePublicationYears,
}) {
  return Book(
    bookId: id,
    name: name,
    saga: saga,
    nSaga: null,
    formatSagaValue: formatSaga,
    isbn: null,
    asin: null,
    pages: pages,
    originalPublicationYear: pubYear,
    loaned: 'no',
    statusValue: status,
    editorialValue: editorial,
    languageValue: language,
    placeValue: place,
    formatValue: format,
    createdAt: '2026-01-01',
    author: author,
    genre: genre,
    trope: trope,
    readCount: readCount ?? 1,
    myRating: rating,
    isTandem: isTandem,
    isBundle: isBundle,
    bundleCount: bundleCount,
    bundleTitles: bundleTitles,
    bundlePages: bundlePages,
    bundleAuthors: bundleAuthors,
    bundlePublicationYears: bundlePublicationYears,
  );
}

void main() {
  group('YearSummaryCalculator', () {
    test('computes median pages accurately for odd and even counts', () {
      expect(YearSummaryCalculator.computeMedian([]), isNull);
      expect(YearSummaryCalculator.computeMedian([300]), 300.0);
      expect(YearSummaryCalculator.computeMedian([200, 350, 1200]), 350.0);
      expect(YearSummaryCalculator.computeMedian([200, 300, 400, 1000]), 350.0);
    });

    test('computes sections 1-4 accurately for a year with mixed books', () {
      final b1 = _makeBook(
        id: 1,
        name: 'Piranesi',
        author: 'Susanna Clarke',
        genre: 'Fantasy, Mystery',
        trope: 'Labyrinth',
        pages: 245,
        language: 'English',
        format: 'Hardcover',
        editorial: 'Bloomsbury',
        place: 'Bookshop',
        rating: 4.5,
        pubYear: 2020,
      );
      final b2 = _makeBook(
        id: 2,
        name: 'Oathbringer',
        author: 'Brandon Sanderson',
        genre: 'Fantasy',
        trope: 'Magic System, Found Family',
        pages: 1243,
        language: 'English',
        format: 'Ebook',
        editorial: 'Tor',
        place: 'Kindle',
        saga: 'Stormlight Archive',
        formatSaga: 'Standalone',
        rating: 5.0,
        pubYear: 2017,
        isTandem: true,
      );
      final b3 = _makeBook(
        id: 3,
        name: 'New Release',
        author: 'Brandon Sanderson',
        genre: 'Sci-Fi',
        trope: 'Found Family',
        pages: 350,
        language: 'Spanish',
        format: 'Ebook',
        editorial: 'Nova',
        place: 'Kindle',
        rating: 4.0,
        pubYear: 2026,
      );
      final bDnf = _makeBook(
        id: 4,
        name: 'Dropped Book',
        pages: 500,
        status: 'Abandoned',
        readCount: 0,
      );

      final readDates = <int, List<ReadDate>>{
        1: [
          ReadDate(
            bookId: 1,
            dateStarted: '2026-03-01',
            dateFinished: '2026-03-03',
          ),
        ],
        2: [
          // Earlier read in 2025 makes 2026 read a reread
          ReadDate(
            bookId: 2,
            dateStarted: '2025-01-01',
            dateFinished: '2025-01-20',
          ),
          ReadDate(
            bookId: 2,
            dateStarted: '2026-10-01',
            dateFinished: '2026-10-15',
          ),
        ],
        3: [
          ReadDate(
            bookId: 3,
            dateStarted: '2026-10-20',
            dateFinished: '2026-10-25',
          ),
        ],
        4: [ReadDate(bookId: 4, dateStarted: '2026-05-01')],
      };

      final sessions = <int, List<ReadingSession>>{
        1: [
          ReadingSession(
            bookId: 1,
            startTime: DateTime(2026, 3, 1, 21, 0),
            durationSeconds: 3600,
            isActive: false,
          ),
          ReadingSession(
            bookId: 1,
            startTime: DateTime(2026, 3, 2, 22, 0),
            durationSeconds: 1800,
            isActive: false,
          ),
          ReadingSession(
            bookId: 1,
            startTime: DateTime(2026, 3, 3, 9, 0),
            durationSeconds: 1800,
            isActive: false,
          ),
        ],
      };

      final ratingFields = <int, List<BookRatingField>>{
        1: [BookRatingField(bookId: 1, fieldName: 'Plot', ratingValue: 4.5)],
        2: [BookRatingField(bookId: 2, fieldName: 'Plot', ratingValue: 5.0)],
      };

      final data =
          YearSummaryCalculator(
            year: 2026,
            books: [b1, b2, b3, bDnf],
            bookReadDates: readDates,
            bookSessions: sessions,
            clubBookIds: {3},
            ratingFieldsByBook: ratingFields,
          ).compute();

      // Headline
      expect(data.booksRead, 3);
      expect(data.totalPages, 245 + 1243 + 350);
      expect(data.medianPages, 350.0);
      expect(data.averageRating, closeTo(4.5, 0.001));
      expect(data.fiveStarCount, 1);
      expect(data.totalReadingSeconds, 7200);
      expect(data.daysReadCount, 3);

      // Taste & Breakdown
      expect(data.topGenres.first.label, 'Fantasy');
      expect(data.topGenres.first.count, 2);
      expect(data.topTropes.first.label, 'Found Family');
      expect(data.topAuthors.first.author, 'Brandon Sanderson');
      expect(data.topAuthors.first.count, 2);
      expect(data.languageCounts.first.label, 'English');
      expect(data.formatCounts.first.label, 'Ebook');
      expect(data.seriesBooksCount, 1);
      expect(data.standaloneBooksCount, 2);
      expect(data.sagasCompleted, contains('Stormlight Archive'));

      // Pace & Habits
      expect(data.bestMonth, 10);
      expect(data.bestMonthCount, 2);
      expect(data.medianDaysToFinish, 6.0); // 3, 6, 15 -> median 6
      expect(data.fastestBook?.title, 'Piranesi');
      expect(data.slowestBook?.title, 'Oathbringer');
      expect(data.longestStreakDays, 3);
      expect(data.peakTimeOfDaySlot, 'night');
      expect(data.rereadsCount, 1);
      expect(data.dnfCount, 1);
      expect(data.tandemCount, 1);
      expect(data.clubBooksCount, 1);

      // Highlights
      expect(data.shortestBook?.title, 'Piranesi');
      expect(data.longestBook?.title, 'Oathbringer');
      expect(data.highestRatedBooks.first.title, 'Oathbringer');
      expect(data.ratingFieldAverages.first.fieldName, 'Plot');
      expect(data.ratingFieldAverages.first.average, closeTo(4.75, 0.001));
      expect(data.oldestPublicationBook?.publicationYear, 2017);
      expect(data.newestPublicationBook?.publicationYear, 2026);
      expect(data.newReleasesCount, 1);
      expect(data.backlistCount, 2);
    });

    test('handles bundle books with per-book titles and pages', () {
      final bundle = _makeBook(
        id: 10,
        name: 'Mistborn Trilogy',
        isBundle: true,
        bundleCount: 2,
        bundleTitles: '["The Final Empire", "The Well of Ascension"]',
        bundlePages: '[541, 590]',
        bundleAuthors: '["Brandon Sanderson", "Brandon Sanderson"]',
        bundlePublicationYears: '[2006, 2007]',
        genre: 'Fantasy',
      );
      final readDates = {
        10: [
          ReadDate(bookId: 10, bundleBookIndex: 0, dateFinished: '2026-02-10'),
          ReadDate(bookId: 10, bundleBookIndex: 1, dateFinished: '2026-02-28'),
        ],
      };

      final data =
          YearSummaryCalculator(
            year: 2026,
            books: [bundle],
            bookReadDates: readDates,
            bookSessions: const {},
          ).compute();

      expect(data.booksRead, 2);
      expect(data.totalPages, 1131);
      expect(data.medianPages, 565.5);
      expect(data.shortestBook?.title, 'The Final Empire');
      expect(data.longestBook?.title, 'The Well of Ascension');
    });

    testWidgets(
      'renders YearSummaryScreen and YearSummaryShareCard without errors',
      (tester) async {
        final b1 = _makeBook(
          id: 1,
          name: 'Piranesi',
          author: 'Susanna Clarke',
          genre: 'Fantasy',
          pages: 245,
          language: 'English',
          format: 'Hardcover',
          rating: 5.0,
          pubYear: 2020,
        );
        final readDates = {
          1: [
            ReadDate(
              bookId: 1,
              dateStarted: '2026-03-01',
              dateFinished: '2026-03-04',
            ),
          ],
        };

        final summary =
            YearSummaryCalculator(
              year: 2026,
              books: [b1],
              bookReadDates: readDates,
              bookSessions: const {},
            ).compute();

        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: YearSummaryScreen(
              initialYear: 2026,
              books: [b1],
              bookReadDates: readDates,
              bookSessions: const {},
              formatSagaMapping: const {},
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Year Summary'), findsOneWidget);
        expect(find.text('245'), findsOneWidget);
        expect(find.text('Fantasy'), findsOneWidget);

        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: YearSummaryShareCard(summary: summary),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('2026 Reading Summary'), findsOneWidget);
      },
    );
  });
}
