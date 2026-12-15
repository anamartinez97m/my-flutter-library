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
  int? originalBookId,
  int? bundleParentId,
  String? dateReadFinal,
}) {
  return Book(
    bookId: id,
    originalBookId: originalBookId,
    bundleParentId: bundleParentId,
    dateReadFinal: dateReadFinal,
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
      // Stormlight Archive was already finished in 2025 and only reread in 2026
      expect(data.sagasCompleted, isEmpty);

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

    test('supports year-only dates without fabricating monthly counts', () {
      final b1 = _makeBook(id: 20, name: 'Dune', pages: 600);
      final readDates = {
        20: [ReadDate(bookId: 20, dateFinished: '2022')],
      };

      expect(YearSummaryCalculator.availableYears([b1], readDates), [2022]);
      final data =
          YearSummaryCalculator(
            year: 2022,
            books: [b1],
            bookReadDates: readDates,
            bookSessions: const {},
          ).compute();

      expect(data.booksRead, 1);
      expect(data.totalPages, 600);
      expect(data.booksPerMonth.values.every((c) => c == 0), isTrue);
      expect(data.bestMonth, isNull);
      expect(data.medianDaysToFinish, isNull);
    });

    test(
      'includes Mark as Read dateReadFinal alongside existing read_dates rows',
      () {
        final b1 = _makeBook(
          id: 21,
          name: 'Foundation',
          pages: 255,
          dateReadFinal: '2026-04-10',
          readCount: 2,
        );
        final readDates = {
          21: [ReadDate(bookId: 21, dateFinished: '2023-05-01')],
        };

        expect(YearSummaryCalculator.availableYears([b1], readDates), [
          2026,
          2023,
        ]);
        final data =
            YearSummaryCalculator(
              year: 2026,
              books: [b1],
              bookReadDates: readDates,
              bookSessions: const {},
            ).compute();

        expect(data.booksRead, 1);
        expect(data.rereadsCount, 1);
      },
    );

    test(
      'ignores unfinished read attempts and detects rereads across linked copies',
      () {
        final original = _makeBook(
          id: 30,
          name: 'The Hobbit',
          pages: 310,
          rating: 4.0,
          readCount: 1,
        );
        final edition = _makeBook(
          id: 31,
          originalBookId: 30,
          name: 'The Hobbit (Illustrated)',
          pages: 330,
          rating: 5.0,
          readCount: 1,
        );
        final readDates = {
          30: [
            ReadDate(bookId: 30, dateStarted: '2023-01-01', dateFinished: null),
            ReadDate(
              bookId: 30,
              dateStarted: '2024-02-01',
              dateFinished: '2024-02-10',
            ),
          ],
          31: [
            ReadDate(
              bookId: 31,
              dateStarted: '2026-05-01',
              dateFinished: '2026-05-05',
            ),
          ],
        };
        final ratingFields = {
          30: [
            BookRatingField(bookId: 30, fieldName: 'Plot', ratingValue: 3.0),
          ],
          31: [
            BookRatingField(bookId: 31, fieldName: 'Plot', ratingValue: 5.0),
          ],
        };

        final data2024 =
            YearSummaryCalculator(
              year: 2024,
              books: [original, edition],
              bookReadDates: readDates,
              bookSessions: const {},
              ratingFieldsByBook: ratingFields,
            ).compute();
        // Unfinished attempt in 2023 must NOT mark 2024 completion as reread
        expect(data2024.rereadsCount, 0);

        final data2026 =
            YearSummaryCalculator(
              year: 2026,
              books: [original, edition],
              bookReadDates: readDates,
              bookSessions: const {},
              ratingFieldsByBook: ratingFields,
            ).compute();
        // Reading linked copy in 2026 after original in 2024 IS a reread
        expect(data2026.rereadsCount, 1);
        // Highlight points to the finished copy (31), not original (30)
        expect(data2026.longestBook?.book.bookId, 31);
        // Custom rating fields come from the finished copy (31 -> 5.0)
        expect(data2026.ratingFieldAverages.first.average, 5.0);
      },
    );

    test(
      'computes historical saga completion by year and avoids bundle double-count',
      () {
        final parentBundle = _makeBook(
          id: 40,
          name: 'Trilogy Box',
          saga: 'Mistborn',
          isBundle: true,
          bundleCount: 2,
          readCount: 1,
        );
        final vol1 = _makeBook(
          id: 41,
          bundleParentId: 40,
          name: 'Mistborn 1',
          saga: 'Mistborn',
          pages: 500,
          readCount: 1,
        );
        final vol2 = _makeBook(
          id: 42,
          bundleParentId: 40,
          name: 'Mistborn 2',
          saga: 'Mistborn',
          pages: 600,
          readCount: 1,
        );
        final readDates = {
          41: [ReadDate(bookId: 41, dateFinished: '2024-06-01')],
          42: [ReadDate(bookId: 42, dateFinished: '2025-07-01')],
        };

        final data2024 =
            YearSummaryCalculator(
              year: 2024,
              books: [parentBundle, vol1, vol2],
              bookReadDates: readDates,
              bookSessions: const {},
            ).compute();
        expect(data2024.sagasCompleted, isEmpty);

        final data2025 =
            YearSummaryCalculator(
              year: 2025,
              books: [parentBundle, vol1, vol2],
              bookReadDates: readDates,
              bookSessions: const {},
            ).compute();
        expect(data2025.sagasCompleted, ['Mistborn']);
      },
    );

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

    testWidgets(
      'YearSummaryScreen omits dropped sections, respects bottom viewPadding, and matches side-by-side card heights',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final shortTitleBook = _makeBook(
          id: 1,
          name: 'Dune',
          author: 'Frank Herbert',
          genre: 'Sci-Fi',
          pages: 180,
          language: 'English',
          format: 'Hardcover',
          editorial: 'Chilton Books',
          place: 'Local Bookstore',
          rating: 5.0,
          pubYear: 1965,
        );
        final longTitleBook = _makeBook(
          id: 2,
          name:
              'A Very Long Two-Line Book Title That Wraps Across Multiple Lines',
          author: 'Author Name',
          genre: 'Fantasy',
          pages: 640,
          language: 'Spanish',
          format: 'Ebook',
          editorial: 'Minotauro',
          place: 'Library',
          rating: 4.0,
          pubYear: 2026,
        );
        final readDates = {
          1: [
            ReadDate(
              bookId: 1,
              dateStarted: '2026-01-01',
              dateFinished: '2026-01-02',
            ),
          ],
          2: [
            ReadDate(
              bookId: 2,
              dateStarted: '2026-02-01',
              dateFinished: '2026-02-20',
            ),
          ],
        };

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(390, 844),
              viewPadding: EdgeInsets.only(bottom: 48),
            ),
            child: MaterialApp(
              key: UniqueKey(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: YearSummaryScreen(
                initialYear: 2026,
                books: [shortTitleBook, longTitleBook],
                bookReadDates: readDates,
                bookSessions: const {},
                formatSagaMapping: const {},
              ),
            ),
          ),
        );
        await tester.pump();

        // Dropped sections should not appear
        expect(find.text('Format × Language'), findsNothing);
        expect(find.text('Top Editorials'), findsNothing);
        expect(find.text('Where Books Came From'), findsNothing);
        expect(find.text('Rating Criteria Averages'), findsNothing);

        // Median Pages subtitle shows only Avg (does not repeat total pages)
        expect(find.text('Avg 410'), findsOneWidget);

        // Bottom padding accounts for Android native nav bar (28 + 48 = 76)
        final scrollView = tester.widget<SingleChildScrollView>(
          find.byType(SingleChildScrollView).first,
        );
        final padding = scrollView.padding! as EdgeInsets;
        expect(padding.bottom, 76);

        // Helper to find the card Container wrapping a given label
        double cardHeightFor(String label) {
          final containerFinder = find.ancestor(
            of: find.text(label),
            matching: find.byType(Container),
          );
          return tester.getSize(containerFinder.first).height;
        }

        // Median/Avg days Fastest & Slowest cards have matching height
        expect(cardHeightFor('Fastest'), cardHeightFor('Slowest'));

        // Shortest & Longest cards have matching height
        expect(cardHeightFor('Shortest'), cardHeightFor('Longest'));

        // Publication Years Oldest & Newest cards have matching height
        expect(cardHeightFor('Oldest'), cardHeightFor('Newest'));

        // Share card localizes month initials and Avg pages in Spanish
        final summary =
            YearSummaryCalculator(
              year: 2026,
              books: [shortTitleBook, longTitleBook],
              bookReadDates: readDates,
              bookSessions: const {},
            ).compute();
        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            locale: const Locale('es'),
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
        expect(find.text('Media 410'), findsOneWidget);
        expect(find.text('E'), findsOneWidget);
      },
    );

    testWidgets(
      'YearSummaryScreen omits streak from headline and opens sheet when tapping a breakdown',
      (tester) async {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final book = _makeBook(
          id: 10,
          name: 'Project Hail Mary',
          author: 'Andy Weir',
          genre: 'Sci-Fi',
          pages: 476,
          language: 'English',
          format: 'Hardcover',
          rating: 5.0,
          pubYear: 2021,
        );
        final readDates = {
          10: [
            ReadDate(
              bookId: 10,
              dateStarted: '2026-04-01',
              dateFinished: '2026-04-03',
            ),
          ],
        };
        final sessions = {
          10: [
            ReadingSession(
              bookId: 10,
              startTime: DateTime(2026, 4, 1, 20, 0),
              endTime: DateTime(2026, 4, 1, 21, 0),
              durationSeconds: 3600,
              isActive: false,
            ),
            ReadingSession(
              bookId: 10,
              startTime: DateTime(2026, 4, 2, 20, 0),
              endTime: DateTime(2026, 4, 2, 21, 0),
              durationSeconds: 3600,
              isActive: false,
            ),
          ],
        };

        await tester.pumpWidget(
          MaterialApp(
            key: UniqueKey(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: YearSummaryScreen(
              initialYear: 2026,
              books: [book],
              bookReadDates: readDates,
              bookSessions: sessions,
              formatSagaMapping: const {},
            ),
          ),
        );
        await tester.pump();

        // Reading Time headline shows only days read, not streak
        expect(find.text('2 days read'), findsOneWidget);
        expect(find.textContaining('2d streak'), findsNothing);
        // Longest streak still appears in Pace & Habits
        expect(find.text('Longest Streak: 2d'), findsOneWidget);

        // Tapping a genre row opens the breakdown bottom sheet with matching books
        await tester.tap(find.text('Sci-Fi'));
        await tester.pumpAndSettle();

        expect(find.text('Project Hail Mary'), findsWidgets);
        expect(find.text('Andy Weir'), findsWidgets);
      },
    );
  });
}
