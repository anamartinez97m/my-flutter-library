import 'dart:convert';

import 'package:intl/intl.dart';
import 'package:myrandomlibrary/model/book.dart';
import 'package:myrandomlibrary/model/book_competition.dart';
import 'package:myrandomlibrary/model/book_rating_field.dart';
import 'package:myrandomlibrary/model/read_date.dart';
import 'package:myrandomlibrary/model/reading_session.dart';

class RankedCount {
  final String label;
  final int count;
  final double percentage;

  const RankedCount({
    required this.label,
    required this.count,
    required this.percentage,
  });
}

class AuthorYearStat {
  final String author;
  final int count;
  final double? averageRating;

  const AuthorYearStat({
    required this.author,
    required this.count,
    this.averageRating,
  });
}

class BookHighlight {
  final Book book;
  final String title;
  final String? author;
  final String? coverUrl;
  final int? pages;
  final double? rating;
  final int? publicationYear;
  final int? daysToFinish;

  const BookHighlight({
    required this.book,
    required this.title,
    this.author,
    this.coverUrl,
    this.pages,
    this.rating,
    this.publicationYear,
    this.daysToFinish,
  });
}

class RatingCriterionAvg {
  final String fieldName;
  final double average;
  final int count;

  const RatingCriterionAvg({
    required this.fieldName,
    required this.average,
    required this.count,
  });
}

class YearChallengeSummary {
  final int targetBooks;
  final int targetPages;
  final int booksRead;
  final int pagesRead;
  final double booksProgress;
  final double pagesProgress;

  const YearChallengeSummary({
    required this.targetBooks,
    required this.targetPages,
    required this.booksRead,
    required this.pagesRead,
    required this.booksProgress,
    required this.pagesProgress,
  });
}

class YearSummaryData {
  final int year;

  // 1. Headline numbers
  final int booksRead;
  final int totalPages;
  final double? medianPages;
  final double? averagePages;
  final double? averageRating;
  final int ratedBooksCount;
  final int fiveStarCount;
  final int totalReadingSeconds;
  final int daysReadCount;
  final YearChallengeSummary? challenge;
  final BookCompetition? yearlyWinner;

  // 2. Taste & breakdown
  final List<RankedCount> topGenres;
  final List<RankedCount> topTropes;
  final List<AuthorYearStat> topAuthors;
  final List<RankedCount> languageCounts;
  final List<RankedCount> formatCounts;
  final List<RankedCount> formatByLanguageCounts;
  final List<RankedCount> editorialCounts;
  final List<RankedCount> placeCounts;
  final int seriesBooksCount;
  final int standaloneBooksCount;
  final List<String> sagasCompleted;

  // 3. Pace & habits
  final Map<int, int> booksPerMonth;
  final int? bestMonth;
  final int bestMonthCount;
  final int? quietestMonth;
  final int quietestMonthCount;
  final double? medianDaysToFinish;
  final double? averageDaysToFinish;
  final BookHighlight? fastestBook;
  final BookHighlight? slowestBook;
  final int longestStreakDays;
  final String? peakTimeOfDaySlot;
  final Map<String, int> timeOfDayCounts;
  final int rereadsCount;
  final int dnfCount;
  final int tandemCount;
  final int clubBooksCount;

  // 4. Book highlights
  final BookHighlight? shortestBook;
  final BookHighlight? longestBook;
  final List<BookHighlight> highestRatedBooks;
  final List<RatingCriterionAvg> ratingFieldAverages;
  final BookHighlight? oldestPublicationBook;
  final BookHighlight? newestPublicationBook;
  final int newReleasesCount;
  final int backlistCount;

  // Breakdown book lists for tappable drill-downs
  final Map<String, List<BookHighlight>> booksByGenre;
  final Map<String, List<BookHighlight>> booksByTrope;
  final Map<String, List<BookHighlight>> booksByAuthor;
  final Map<String, List<BookHighlight>> booksByLanguage;
  final Map<String, List<BookHighlight>> booksByFormat;
  final Map<int, List<BookHighlight>> booksByMonth;

  const YearSummaryData({
    required this.year,
    required this.booksRead,
    required this.totalPages,
    required this.medianPages,
    required this.averagePages,
    required this.averageRating,
    required this.ratedBooksCount,
    required this.fiveStarCount,
    required this.totalReadingSeconds,
    required this.daysReadCount,
    required this.challenge,
    required this.yearlyWinner,
    required this.topGenres,
    required this.topTropes,
    required this.topAuthors,
    required this.languageCounts,
    required this.formatCounts,
    required this.formatByLanguageCounts,
    required this.editorialCounts,
    required this.placeCounts,
    required this.seriesBooksCount,
    required this.standaloneBooksCount,
    required this.sagasCompleted,
    required this.booksPerMonth,
    required this.bestMonth,
    required this.bestMonthCount,
    required this.quietestMonth,
    required this.quietestMonthCount,
    required this.medianDaysToFinish,
    required this.averageDaysToFinish,
    required this.fastestBook,
    required this.slowestBook,
    required this.longestStreakDays,
    required this.peakTimeOfDaySlot,
    required this.timeOfDayCounts,
    required this.rereadsCount,
    required this.dnfCount,
    required this.tandemCount,
    required this.clubBooksCount,
    required this.shortestBook,
    required this.longestBook,
    required this.highestRatedBooks,
    required this.ratingFieldAverages,
    required this.oldestPublicationBook,
    required this.newestPublicationBook,
    required this.newReleasesCount,
    required this.backlistCount,
    this.booksByGenre = const {},
    this.booksByTrope = const {},
    this.booksByAuthor = const {},
    this.booksByLanguage = const {},
    this.booksByFormat = const {},
    this.booksByMonth = const {},
  });

  bool get isEmpty => booksRead == 0;
}

class _YearReadEntry {
  final Book book;
  final Book metadataBook;
  final String title;
  final String? author;
  final int? pages;
  final int? publicationYear;
  final DateTime dateFinished;
  final bool dateFinishedIsYearOnly;
  final int? daysToFinish;
  final bool isReread;

  const _YearReadEntry({
    required this.book,
    required this.metadataBook,
    required this.title,
    required this.author,
    required this.pages,
    required this.publicationYear,
    required this.dateFinished,
    this.dateFinishedIsYearOnly = false,
    required this.daysToFinish,
    required this.isReread,
  });

  String? get language =>
      _nonEmpty(book.languageValue) ?? _nonEmpty(metadataBook.languageValue);
  String? get format =>
      _nonEmpty(book.formatValue) ?? _nonEmpty(metadataBook.formatValue);
  String? get place =>
      _nonEmpty(book.placeValue) ?? _nonEmpty(metadataBook.placeValue);
  String? get editorial =>
      _nonEmpty(book.editorialValue) ?? _nonEmpty(metadataBook.editorialValue);
  String? get genre => _nonEmpty(book.genre) ?? _nonEmpty(metadataBook.genre);
  String? get trope => _nonEmpty(book.trope) ?? _nonEmpty(metadataBook.trope);
  String? get saga => _nonEmpty(book.saga) ?? _nonEmpty(metadataBook.saga);
  double? get rating => book.myRating ?? metadataBook.myRating;
  String? get coverUrl =>
      _nonEmpty(book.coverUrl) ?? _nonEmpty(metadataBook.coverUrl);

  static String? _nonEmpty(String? v) {
    if (v == null) return null;
    final trimmed = v.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'unknown') return null;
    return trimmed;
  }
}

class YearSummaryCalculator {
  final int year;
  final List<Book> books;
  final Map<int, List<ReadDate>> bookReadDates;
  final Map<int, List<ReadingSession>> bookSessions;
  final Map<String, int?> formatSagaMapping;
  final Set<int> clubBookIds;
  final Map<int, List<BookRatingField>> ratingFieldsByBook;
  final BookCompetition? yearlyWinner;
  final Map<String, dynamic>? challengeProgress;

  const YearSummaryCalculator({
    required this.year,
    required this.books,
    required this.bookReadDates,
    required this.bookSessions,
    this.formatSagaMapping = const {},
    this.clubBookIds = const {},
    this.ratingFieldsByBook = const {},
    this.yearlyWinner,
    this.challengeProgress,
  });

  /// Returns all years that have at least one finished book, sorted descending.
  static List<int> availableYears(
    List<Book> books,
    Map<int, List<ReadDate>> bookReadDates,
  ) {
    final years = <int>{};
    for (final readDates in bookReadDates.values) {
      for (final rd in readDates) {
        final dt = tryParseDate(rd.dateFinished);
        if (dt != null && dt.year > 1900) {
          years.add(dt.year);
        }
      }
    }
    for (final book in books) {
      final dt = tryParseDate(book.dateReadFinal);
      if (dt != null && dt.year > 1900) {
        years.add(dt.year);
      }
    }
    final sorted = years.toList()..sort((a, b) => b.compareTo(a));
    return sorted;
  }

  static ({DateTime date, bool yearOnly})? tryParseDateInfo(String? raw) {
    if (raw == null) return null;
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    if (RegExp(r'^\d{4}$').hasMatch(trimmed)) {
      final y = int.tryParse(trimmed);
      if (y != null && y > 1900) {
        return (date: DateTime(y, 1, 1), yearOnly: true);
      }
      return null;
    }
    try {
      return (date: DateTime.parse(trimmed), yearOnly: false);
    } catch (_) {
      if (trimmed.contains('/')) {
        final parts = trimmed.split('/');
        if (parts.length == 3) {
          final y = int.tryParse(parts[0]);
          final m = int.tryParse(parts[1]);
          final d = int.tryParse(parts[2]);
          if (y != null && m != null && d != null && y > 1900) {
            return (date: DateTime(y, m, d), yearOnly: false);
          }
        }
      }
      return null;
    }
  }

  static DateTime? tryParseDate(String? raw) => tryParseDateInfo(raw)?.date;

  static double? computeMedian(List<num> values) {
    if (values.isEmpty) return null;
    final sorted = values.map((v) => v.toDouble()).toList()..sort();
    final mid = sorted.length ~/ 2;
    if (sorted.length.isOdd) {
      return sorted[mid];
    }
    return (sorted[mid - 1] + sorted[mid]) / 2.0;
  }

  YearSummaryData compute() {
    final booksById = <int, Book>{
      for (final b in books)
        if (b.bookId != null) b.bookId!: b,
    };

    final entries = _collectYearEntries(booksById);

    // 1. Headline numbers
    final booksRead = entries.length;
    final pageValues = <int>[];
    int totalPages = 0;
    for (final e in entries) {
      if (e.pages != null && e.pages! > 0) {
        pageValues.add(e.pages!);
        totalPages += e.pages!;
      }
    }
    final medianPages = computeMedian(pageValues);
    final averagePages =
        pageValues.isNotEmpty ? totalPages / pageValues.length : null;

    // Ratings (deduplicated per book so rereading the same book in one year doesn't double-count)
    final seenRatedKeys = <String>{};
    double ratingSum = 0;
    int ratedBooksCount = 0;
    int fiveStarCount = 0;
    final ratedHighlights = <BookHighlight>[];

    for (final e in entries) {
      final key = '${e.metadataBook.bookId ?? e.title}::${e.title}';
      if (!seenRatedKeys.add(key)) continue;
      final r = e.rating;
      if (r != null && r > 0) {
        ratingSum += r;
        ratedBooksCount++;
        if (r >= 5.0) fiveStarCount++;
        ratedHighlights.add(_toHighlight(e));
      }
    }
    final averageRating =
        ratedBooksCount > 0 ? ratingSum / ratedBooksCount : null;

    ratedHighlights.sort((a, b) {
      final cmp = (b.rating ?? 0).compareTo(a.rating ?? 0);
      if (cmp != 0) return cmp;
      return a.title.compareTo(b.title);
    });
    final topRatedLimit = fiveStarCount >= 3 ? fiveStarCount.clamp(3, 8) : 6;
    final highestRatedBooks = ratedHighlights.take(topRatedLimit).toList();

    // Reading sessions in year
    final sessionStats = _computeSessionStats();

    // Challenge summary
    YearChallengeSummary? challenge;
    if (challengeProgress != null &&
        challengeProgress!['hasChallenge'] == true) {
      challenge = YearChallengeSummary(
        targetBooks: (challengeProgress!['targetBooks'] as int?) ?? 0,
        targetPages: (challengeProgress!['targetPages'] as int?) ?? 0,
        booksRead: (challengeProgress!['booksRead'] as int?) ?? booksRead,
        pagesRead: (challengeProgress!['pagesRead'] as int?) ?? totalPages,
        booksProgress:
            (challengeProgress!['booksProgress'] as num?)?.toDouble() ?? 0.0,
        pagesProgress:
            (challengeProgress!['pagesProgress'] as num?)?.toDouble() ?? 0.0,
      );
    }

    // 2. Taste & breakdown
    final genreCounts = <String, int>{};
    final tropeCounts = <String, int>{};
    final authorCounts = <String, int>{};
    final authorRatingSums = <String, double>{};
    final authorRatingCounts = <String, int>{};
    final languageMap = <String, int>{};
    final formatMap = <String, int>{};
    final formatLangMap = <String, int>{};
    final editorialMap = <String, int>{};
    final placeMap = <String, int>{};
    final booksByGenre = <String, List<BookHighlight>>{};
    final booksByTrope = <String, List<BookHighlight>>{};
    final booksByAuthor = <String, List<BookHighlight>>{};
    final booksByLanguage = <String, List<BookHighlight>>{};
    final booksByFormat = <String, List<BookHighlight>>{};

    int seriesBooksCount = 0;
    int standaloneBooksCount = 0;
    final sagasTouchedInYear = <String>{};

    for (final e in entries) {
      final highlight = _toHighlight(e);
      for (final g in _splitCsv(e.genre)) {
        genreCounts[g] = (genreCounts[g] ?? 0) + 1;
        booksByGenre.putIfAbsent(g, () => []).add(highlight);
      }
      for (final t in _splitCsv(e.trope)) {
        tropeCounts[t] = (tropeCounts[t] ?? 0) + 1;
        booksByTrope.putIfAbsent(t, () => []).add(highlight);
      }
      for (final a in _splitCsv(e.author)) {
        authorCounts[a] = (authorCounts[a] ?? 0) + 1;
        booksByAuthor.putIfAbsent(a, () => []).add(highlight);
        if (e.rating != null && e.rating! > 0) {
          authorRatingSums[a] = (authorRatingSums[a] ?? 0) + e.rating!;
          authorRatingCounts[a] = (authorRatingCounts[a] ?? 0) + 1;
        }
      }
      if (e.language != null) {
        languageMap[e.language!] = (languageMap[e.language!] ?? 0) + 1;
        booksByLanguage.putIfAbsent(e.language!, () => []).add(highlight);
      }
      if (e.format != null) {
        formatMap[e.format!] = (formatMap[e.format!] ?? 0) + 1;
        booksByFormat.putIfAbsent(e.format!, () => []).add(highlight);
      }
      if (e.format != null && e.language != null) {
        final key = '${e.format!} · ${e.language!}';
        formatLangMap[key] = (formatLangMap[key] ?? 0) + 1;
      }
      if (e.editorial != null) {
        editorialMap[e.editorial!] = (editorialMap[e.editorial!] ?? 0) + 1;
      }
      if (e.place != null) {
        placeMap[e.place!] = (placeMap[e.place!] ?? 0) + 1;
      }
      if (e.saga != null) {
        seriesBooksCount++;
        sagasTouchedInYear.add(e.saga!);
      } else {
        standaloneBooksCount++;
      }
    }

    final topAuthors =
        authorCounts.entries.map((entry) {
            final rc = authorRatingCounts[entry.key] ?? 0;
            final avg = rc > 0 ? authorRatingSums[entry.key]! / rc : null;
            return AuthorYearStat(
              author: entry.key,
              count: entry.value,
              averageRating: avg,
            );
          }).toList()
          ..sort((a, b) {
            final cmp = b.count.compareTo(a.count);
            if (cmp != 0) return cmp;
            return (b.averageRating ?? 0).compareTo(a.averageRating ?? 0);
          });

    final sagasCompleted = _computeCompletedSagasInYear(sagasTouchedInYear);

    // 3. Pace & habits
    final booksPerMonth = <int, int>{for (int m = 1; m <= 12; m++) m: 0};
    final booksByMonth = <int, List<BookHighlight>>{
      for (int m = 1; m <= 12; m++) m: [],
    };
    final daysValues = <int>[];
    BookHighlight? fastestBook;
    BookHighlight? slowestBook;
    int rereadsCount = 0;
    int tandemCount = 0;
    int clubBooksCount = 0;

    for (final e in entries) {
      if (!e.dateFinishedIsYearOnly) {
        final m = e.dateFinished.month;
        booksPerMonth[m] = (booksPerMonth[m] ?? 0) + 1;
        booksByMonth[m]!.add(_toHighlight(e));
      }

      if (e.daysToFinish != null && e.daysToFinish! > 0) {
        daysValues.add(e.daysToFinish!);
        if (fastestBook == null ||
            e.daysToFinish! < (fastestBook.daysToFinish ?? 999999)) {
          fastestBook = _toHighlight(e);
        }
        if (slowestBook == null ||
            e.daysToFinish! > (slowestBook.daysToFinish ?? -1)) {
          slowestBook = _toHighlight(e);
        }
      }

      if (e.isReread) rereadsCount++;
      if (e.book.isTandem == true || e.metadataBook.isTandem == true) {
        tandemCount++;
      }
      final bId = e.book.bookId;
      final origId = e.metadataBook.bookId;
      if ((bId != null && clubBookIds.contains(bId)) ||
          (origId != null && clubBookIds.contains(origId))) {
        clubBooksCount++;
      }
    }

    int? bestMonth;
    int bestMonthCount = 0;
    int? quietestMonth;
    int quietestMonthCount = 999999;

    final now = DateTime.now();
    final maxMonth = (year == now.year) ? now.month : 12;
    final hasMonthlyData = booksPerMonth.values.any((c) => c > 0);
    if (hasMonthlyData) {
      for (int m = 1; m <= maxMonth; m++) {
        final c = booksPerMonth[m] ?? 0;
        if (c > bestMonthCount) {
          bestMonthCount = c;
          bestMonth = m;
        }
        if (c < quietestMonthCount) {
          quietestMonthCount = c;
          quietestMonth = m;
        }
      }
    }
    if (quietestMonth == null) quietestMonthCount = 0;

    final medianDaysToFinish = computeMedian(daysValues);
    final averageDaysToFinish =
        daysValues.isNotEmpty
            ? daysValues.reduce((a, b) => a + b) / daysValues.length
            : null;

    final dnfCount = _computeDnfInYear();

    // 4. Book highlights
    BookHighlight? shortestBook;
    BookHighlight? longestBook;
    BookHighlight? oldestPublicationBook;
    BookHighlight? newestPublicationBook;
    int newReleasesCount = 0;
    int backlistCount = 0;

    for (final e in entries) {
      if (e.pages != null && e.pages! > 0) {
        if (shortestBook == null || e.pages! < (shortestBook.pages ?? 999999)) {
          shortestBook = _toHighlight(e);
        }
        if (longestBook == null || e.pages! > (longestBook.pages ?? -1)) {
          longestBook = _toHighlight(e);
        }
      }
      if (e.publicationYear != null && e.publicationYear! > 0) {
        if (oldestPublicationBook == null ||
            e.publicationYear! <
                (oldestPublicationBook.publicationYear ?? 999999)) {
          oldestPublicationBook = _toHighlight(e);
        }
        if (newestPublicationBook == null ||
            e.publicationYear! >
                (newestPublicationBook.publicationYear ?? -1)) {
          newestPublicationBook = _toHighlight(e);
        }
        if (e.publicationYear == year) {
          newReleasesCount++;
        } else if (e.publicationYear! < year) {
          backlistCount++;
        }
      }
    }

    // Custom rating fields averages for books read in this year
    final ratingFieldAverages = _computeRatingFieldAverages(entries);

    return YearSummaryData(
      year: year,
      booksRead: booksRead,
      totalPages: totalPages,
      medianPages: medianPages,
      averagePages: averagePages,
      averageRating: averageRating,
      ratedBooksCount: ratedBooksCount,
      fiveStarCount: fiveStarCount,
      totalReadingSeconds: sessionStats.totalSeconds,
      daysReadCount: sessionStats.uniqueDays,
      challenge: challenge,
      yearlyWinner: yearlyWinner,
      topGenres: _rankCounts(genreCounts, booksRead),
      topTropes: _rankCounts(tropeCounts, booksRead),
      topAuthors: topAuthors,
      languageCounts: _rankCounts(languageMap, booksRead),
      formatCounts: _rankCounts(formatMap, booksRead),
      formatByLanguageCounts: _rankCounts(formatLangMap, booksRead),
      editorialCounts: _rankCounts(editorialMap, booksRead),
      placeCounts: _rankCounts(placeMap, booksRead),
      seriesBooksCount: seriesBooksCount,
      standaloneBooksCount: standaloneBooksCount,
      sagasCompleted: sagasCompleted,
      booksPerMonth: booksPerMonth,
      bestMonth: bestMonth,
      bestMonthCount: bestMonthCount,
      quietestMonth: quietestMonth,
      quietestMonthCount: quietestMonthCount,
      medianDaysToFinish: medianDaysToFinish,
      averageDaysToFinish: averageDaysToFinish,
      fastestBook: fastestBook,
      slowestBook: slowestBook,
      longestStreakDays: sessionStats.longestStreak,
      peakTimeOfDaySlot: sessionStats.peakSlot,
      timeOfDayCounts: sessionStats.slotCounts,
      rereadsCount: rereadsCount,
      dnfCount: dnfCount,
      tandemCount: tandemCount,
      clubBooksCount: clubBooksCount,
      shortestBook: shortestBook,
      longestBook: longestBook,
      highestRatedBooks: highestRatedBooks,
      ratingFieldAverages: ratingFieldAverages,
      oldestPublicationBook: oldestPublicationBook,
      newestPublicationBook: newestPublicationBook,
      newReleasesCount: newReleasesCount,
      backlistCount: backlistCount,
      booksByGenre: booksByGenre,
      booksByTrope: booksByTrope,
      booksByAuthor: booksByAuthor,
      booksByLanguage: booksByLanguage,
      booksByFormat: booksByFormat,
      booksByMonth: booksByMonth,
    );
  }

  List<_YearReadEntry> _collectYearEntries(Map<int, Book> booksById) {
    final entries = <_YearReadEntry>[];

    // Group non-placeholder books by canonical book (originalBookId ?? bookId)
    // so reread detection works across linked copies / editions of the same book.
    final groupsByCanonical = <int, List<Book>>{};
    final ungroupedBooks = <Book>[];
    for (final book in books) {
      if (book.isPlaceholder) continue;
      final canonicalId = book.originalBookId ?? book.bookId;
      if (canonicalId != null) {
        groupsByCanonical.putIfAbsent(canonicalId, () => []).add(book);
      } else {
        ungroupedBooks.add(book);
      }
    }

    final bookGroups = <List<Book>>[
      ...groupsByCanonical.values,
      for (final b in ungroupedBooks) [b],
    ];

    for (final group in bookGroups) {
      final groupEvents =
          <
            ({
              Book book,
              Book metadataBook,
              int? bundleIndex,
              ({DateTime date, bool yearOnly}) finishedInfo,
              ({DateTime date, bool yearOnly})? startedInfo,
            })
          >[];
      int maxReadCount = 0;

      for (final book in group) {
        final metadataBook =
            (book.originalBookId != null &&
                    booksById.containsKey(book.originalBookId))
                ? booksById[book.originalBookId!]!
                : book;
        final rc = book.readCount ?? 0;
        if (rc > maxReadCount) maxReadCount = rc;

        final readDates =
            book.bookId != null
                ? (bookReadDates[book.bookId!] ?? [])
                : <ReadDate>[];

        final recordedFinishKeys = <String>{};
        for (final rd in readDates) {
          final finishedInfo = tryParseDateInfo(rd.dateFinished);
          if (finishedInfo == null) continue;
          if (rd.bundleBookIndex == null) {
            recordedFinishKeys.add(_finishDateKey(finishedInfo));
          }
          groupEvents.add((
            book: book,
            metadataBook: metadataBook,
            bundleIndex: rd.bundleBookIndex,
            finishedInfo: finishedInfo,
            startedInfo: tryParseDateInfo(rd.dateStarted),
          ));
        }

        // Also check book.dateReadFinal (e.g. legacy reads or Mark as Read, which
        // writes date_read_final on the book without inserting a book_read_dates row)
        final bookFinalInfo = tryParseDateInfo(book.dateReadFinal);
        if (bookFinalInfo != null &&
            !recordedFinishKeys.contains(_finishDateKey(bookFinalInfo))) {
          groupEvents.add((
            book: book,
            metadataBook: metadataBook,
            bundleIndex: null,
            finishedInfo: bookFinalInfo,
            startedInfo: tryParseDateInfo(book.dateReadInitial),
          ));
        }
      }

      if (groupEvents.isEmpty) continue;

      // Sort chronologically across all linked copies so rereads are detected
      groupEvents.sort(
        (a, b) => a.finishedInfo.date.compareTo(b.finishedInfo.date),
      );

      final seenBundleIndices = <int?>{};
      for (final ev in groupEvents) {
        final isReread =
            seenBundleIndices.contains(ev.bundleIndex) ||
            (groupEvents.length == 1 &&
                ev.bundleIndex == null &&
                maxReadCount > 1);
        seenBundleIndices.add(ev.bundleIndex);

        if (ev.finishedInfo.date.year != year) continue;

        int? daysToFinish;
        final startedInfo = ev.startedInfo;
        if (!ev.finishedInfo.yearOnly &&
            startedInfo != null &&
            !startedInfo.yearOnly &&
            !ev.finishedInfo.date.isBefore(startedInfo.date)) {
          daysToFinish =
              ev.finishedInfo.date.difference(startedInfo.date).inDays + 1;
        }

        entries.add(
          _buildEntry(
            book: ev.book,
            metadataBook: ev.metadataBook,
            bundleIndex: ev.bundleIndex,
            dateFinished: ev.finishedInfo.date,
            dateFinishedIsYearOnly: ev.finishedInfo.yearOnly,
            daysToFinish: daysToFinish,
            isReread: isReread,
          ),
        );
      }
    }

    return entries;
  }

  static String _finishDateKey(({DateTime date, bool yearOnly}) info) {
    if (info.yearOnly) return '${info.date.year}';
    return '${info.date.year}-${info.date.month}-${info.date.day}';
  }

  _YearReadEntry _buildEntry({
    required Book book,
    required Book metadataBook,
    required int? bundleIndex,
    required DateTime dateFinished,
    bool dateFinishedIsYearOnly = false,
    required int? daysToFinish,
    required bool isReread,
  }) {
    String title = book.name ?? metadataBook.name ?? '';
    String? author = book.author ?? metadataBook.author;
    int? pages = book.pages ?? metadataBook.pages;
    int? pubYear =
        book.originalPublicationYear ?? metadataBook.originalPublicationYear;

    if (book.isBundle == true && bundleIndex != null) {
      final bundleTitle = _jsonListItem<String>(book.bundleTitles, bundleIndex);
      if (bundleTitle != null && bundleTitle.trim().isNotEmpty) {
        title = bundleTitle.trim();
      } else {
        title = '$title #${bundleIndex + 1}';
      }
      final bundleAuthor = _jsonListItem<String>(
        book.bundleAuthors,
        bundleIndex,
      );
      if (bundleAuthor != null && bundleAuthor.trim().isNotEmpty) {
        author = bundleAuthor.trim();
      }
      final bundlePages = _jsonListInt(book.bundlePages, bundleIndex);
      if (bundlePages != null && bundlePages > 0) {
        pages = bundlePages;
      }
      final bundlePubYear = _jsonListInt(
        book.bundlePublicationYears,
        bundleIndex,
      );
      if (bundlePubYear != null && bundlePubYear > 0) {
        pubYear = bundlePubYear;
      }
    }

    return _YearReadEntry(
      book: book,
      metadataBook: metadataBook,
      title: title,
      author: author,
      pages: pages,
      publicationYear: pubYear,
      dateFinished: dateFinished,
      dateFinishedIsYearOnly: dateFinishedIsYearOnly,
      daysToFinish: daysToFinish,
      isReread: isReread,
    );
  }

  T? _jsonListItem<T>(String? jsonStr, int index) {
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded is List && index >= 0 && index < decoded.length) {
        final item = decoded[index];
        if (item is T) return item;
      }
    } catch (_) {}
    return null;
  }

  int? _jsonListInt(String? jsonStr, int index) {
    if (jsonStr == null || jsonStr.isEmpty) return null;
    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded is List && index >= 0 && index < decoded.length) {
        final item = decoded[index];
        if (item is int) return item;
        return int.tryParse(item?.toString() ?? '');
      }
    } catch (_) {}
    return null;
  }

  BookHighlight _toHighlight(_YearReadEntry e) => BookHighlight(
    book: e.book,
    title: e.title,
    author: e.author,
    coverUrl: e.coverUrl,
    pages: e.pages,
    rating: e.rating,
    publicationYear: e.publicationYear,
    daysToFinish: e.daysToFinish,
  );

  List<String> _splitCsv(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    return raw
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && s.toLowerCase() != 'unknown')
        .toList();
  }

  List<RankedCount> _rankCounts(Map<String, int> counts, int totalBooks) {
    final denom = totalBooks > 0 ? totalBooks : 1;
    final list =
        counts.entries
            .map(
              (e) => RankedCount(
                label: e.key,
                count: e.value,
                percentage: (e.value / denom) * 100,
              ),
            )
            .toList()
          ..sort((a, b) {
            final cmp = b.count.compareTo(a.count);
            if (cmp != 0) return cmp;
            return a.label.compareTo(b.label);
          });
    return list;
  }

  List<String> _computeCompletedSagasInYear(Set<String> sagasTouchedInYear) {
    if (sagasTouchedInYear.isEmpty) return const [];
    final completed = <String>[];

    final copiesByOriginalId = <int, List<Book>>{};
    for (final b in books) {
      if (!b.isPlaceholder && b.originalBookId != null) {
        copiesByOriginalId.putIfAbsent(b.originalBookId!, () => []).add(b);
      }
    }

    for (final sagaName in sagasTouchedInYear) {
      final sagaBooks =
          books
              .where(
                (b) =>
                    !b.isPlaceholder &&
                    b.originalBookId == null &&
                    b.saga?.trim() == sagaName,
              )
              .toList();
      if (sagaBooks.isEmpty) continue;

      final parentIdsWithChildren = <int>{
        for (final b in sagaBooks)
          if (b.bundleParentId != null) b.bundleParentId!,
      };

      int totalOwned = 0;
      int readByEndOfYear = 0;
      int readBeforeYear = 0;
      int newlyFinishedInYear = 0;
      String? formatSaga;

      for (final b in sagaBooks) {
        formatSaga ??= b.formatSagaValue;
        if (b.bookId != null && parentIdsWithChildren.contains(b.bookId!)) {
          continue;
        }
        final relatedBooks = <Book>[
          b,
          if (b.bookId != null) ...(copiesByOriginalId[b.bookId!] ?? const []),
        ];

        final isBundle = b.isBundle == true && (b.bundleCount ?? 0) > 0;
        final slotCount = isBundle ? b.bundleCount! : 1;
        totalOwned += slotCount;

        for (int slot = 0; slot < slotCount; slot++) {
          final earliestYear = _earliestFinishYearForSlot(
            relatedBooks,
            bundleIndex: isBundle ? slot : null,
          );
          if (earliestYear != null) {
            if (earliestYear <= year) {
              readByEndOfYear++;
            }
            if (earliestYear < year) {
              readBeforeYear++;
            } else if (earliestYear == year) {
              newlyFinishedInYear++;
            }
          }
        }
      }

      final expected =
          formatSaga != null ? formatSagaMapping[formatSaga] : null;
      final target = expected ?? totalOwned;
      if (target > 0 &&
          readByEndOfYear >= target &&
          readBeforeYear < target &&
          newlyFinishedInYear > 0) {
        completed.add(sagaName);
      }
    }

    completed.sort();
    return completed;
  }

  /// Returns the earliest completion year for a book (or bundle volume),
  /// returning 0 if the book is marked read without any recorded finish date,
  /// or null if never finished.
  int? _earliestFinishYearForSlot(List<Book> relatedBooks, {int? bundleIndex}) {
    int? earliestYear;
    bool markedReadWithoutDate = false;

    for (final copy in relatedBooks) {
      final bId = copy.bookId;
      final readDates =
          bId != null ? (bookReadDates[bId] ?? const []) : const [];
      for (final rd in readDates) {
        if (bundleIndex != null &&
            rd.bundleBookIndex != null &&
            rd.bundleBookIndex != bundleIndex) {
          continue;
        }
        final dt = tryParseDate(rd.dateFinished);
        if (dt != null && (earliestYear == null || dt.year < earliestYear)) {
          earliestYear = dt.year;
        }
      }

      final finalDt = tryParseDate(copy.dateReadFinal);
      if (finalDt != null &&
          (earliestYear == null || finalDt.year < earliestYear)) {
        earliestYear = finalDt.year;
      }

      if ((copy.readCount ?? 0) > 0 ||
          copy.statusValue?.toLowerCase() == 'yes') {
        markedReadWithoutDate = true;
      }
    }

    if (earliestYear != null) return earliestYear;
    return markedReadWithoutDate ? 0 : null;
  }

  int _computeDnfInYear() {
    int count = 0;
    for (final book in books) {
      final status = book.statusValue?.toLowerCase() ?? '';
      if (!status.contains('abandoned') && !status.contains('dnf')) continue;
      final bId = book.bookId;
      bool inYear = false;

      if (bId != null) {
        for (final rd in bookReadDates[bId] ?? const <ReadDate>[]) {
          final fin = tryParseDate(rd.dateFinished);
          final start = tryParseDate(rd.dateStarted);
          if (fin?.year == year || start?.year == year) {
            inYear = true;
            break;
          }
        }
        if (!inYear) {
          for (final s in bookSessions[bId] ?? const <ReadingSession>[]) {
            final t = s.startTime ?? s.clickedAt;
            if (t?.year == year) {
              inYear = true;
              break;
            }
          }
        }
      }
      if (!inYear) {
        final fin = tryParseDate(book.dateReadFinal);
        final start = tryParseDate(book.dateReadInitial);
        if (fin?.year == year || start?.year == year) {
          inYear = true;
        }
      }
      if (inYear) count++;
    }
    return count;
  }

  _SessionYearStats _computeSessionStats() {
    int totalSeconds = 0;
    final uniqueDays = <String>{};
    final slotCounts = <String, int>{
      'late_night': 0,
      'morning': 0,
      'afternoon': 0,
      'night': 0,
    };

    for (final list in bookSessions.values) {
      for (final s in list) {
        final dayRef = s.startTime ?? s.clickedAt;
        if (dayRef == null || dayRef.year != year) continue;

        uniqueDays.add(DateFormat('yyyy-MM-dd').format(dayRef));
        if (s.durationSeconds != null && s.durationSeconds! > 0) {
          totalSeconds += s.durationSeconds!;
        }

        final timeRef = s.clickedAt ?? s.startTime;
        if (timeRef != null) {
          final slot = _timeSlot(timeRef.hour);
          slotCounts[slot] = (slotCounts[slot] ?? 0) + 1;
        }
      }
    }

    // Longest streak within the year
    final sortedDays = uniqueDays.map(DateTime.parse).toList()..sort();
    int longestStreak = 0;
    int tempStreak = 0;
    DateTime? prev;
    for (final d in sortedDays) {
      if (prev == null) {
        tempStreak = 1;
      } else {
        final diff = d.difference(prev).inDays;
        if (diff == 1) {
          tempStreak++;
        } else if (diff > 1) {
          if (tempStreak > longestStreak) longestStreak = tempStreak;
          tempStreak = 1;
        }
      }
      prev = d;
    }
    if (tempStreak > longestStreak) longestStreak = tempStreak;

    String? peakSlot;
    int peakCount = 0;
    slotCounts.forEach((slot, count) {
      if (count > peakCount) {
        peakCount = count;
        peakSlot = slot;
      }
    });

    return _SessionYearStats(
      totalSeconds: totalSeconds,
      uniqueDays: uniqueDays.length,
      longestStreak: longestStreak,
      peakSlot: peakSlot,
      slotCounts: slotCounts,
    );
  }

  String _timeSlot(int hour) {
    if (hour >= 0 && hour < 6) return 'late_night';
    if (hour >= 6 && hour < 12) return 'morning';
    if (hour >= 12 && hour < 18) return 'afternoon';
    return 'night';
  }

  List<RatingCriterionAvg> _computeRatingFieldAverages(
    List<_YearReadEntry> entries,
  ) {
    if (ratingFieldsByBook.isEmpty) return const [];
    final seenBookIds = <int>{};
    final sums = <String, double>{};
    final counts = <String, int>{};

    for (final e in entries) {
      final copyId = e.book.bookId;
      final metaId = e.metadataBook.bookId;
      List<BookRatingField>? fields;
      int? sourceId;
      if (copyId != null && (ratingFieldsByBook[copyId]?.isNotEmpty ?? false)) {
        fields = ratingFieldsByBook[copyId];
        sourceId = copyId;
      } else if (metaId != null &&
          (ratingFieldsByBook[metaId]?.isNotEmpty ?? false)) {
        fields = ratingFieldsByBook[metaId];
        sourceId = metaId;
      }
      if (sourceId == null || fields == null || !seenBookIds.add(sourceId)) {
        continue;
      }
      for (final f in fields) {
        if (f.ratingValue <= 0) continue;
        sums[f.fieldName] = (sums[f.fieldName] ?? 0) + f.ratingValue;
        counts[f.fieldName] = (counts[f.fieldName] ?? 0) + 1;
      }
    }

    final result =
        sums.keys
            .map(
              (name) => RatingCriterionAvg(
                fieldName: name,
                average: sums[name]! / counts[name]!,
                count: counts[name]!,
              ),
            )
            .toList()
          ..sort((a, b) => b.average.compareTo(a.average));
    return result;
  }
}

class _SessionYearStats {
  final int totalSeconds;
  final int uniqueDays;
  final int longestStreak;
  final String? peakSlot;
  final Map<String, int> slotCounts;

  const _SessionYearStats({
    required this.totalSeconds,
    required this.uniqueDays,
    required this.longestStreak,
    required this.peakSlot,
    required this.slotCounts,
  });
}
