import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/screens/reading_activity_screen.dart';

Widget _buildScreen({
  Map<int, int>? booksReadPerYear,
  Map<int, int>? pagesReadPerYear,
  Map<int, Map<int, int>> monthlyHeatmap = const {},
  Map<int, Map<String, int>> dailyHeatmap = const {},
}) {
  return MaterialApp(
    key: UniqueKey(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ReadingActivityScreen(
      booksReadPerYear: booksReadPerYear,
      pagesReadPerYear: pagesReadPerYear,
      monthlyHeatmap: monthlyHeatmap,
      dailyHeatmap: dailyHeatmap,
      readingVelocity: 0,
      pagesPerHour: 0,
      averageSecondsPerBook: 0,
      averageDaysToFinish: 0,
      averageBooksPerYear: 0,
      booksUsedInAverageDays: 0,
      yearsWithBooks: 0,
      readingEfficiencyPercentage: 0,
      booksUsedInEfficiency: 0,
      booksFasterThanAverage: 0,
      booksSlowerThanAverage: 0,
      books: const [],
    ),
  );
}

void main() {
  testWidgets(
    'shows current year with 0 in all reading activity sections when only past years exist',
    (tester) async {
      final currentYear = DateTime.now().year;
      final lastYear = currentYear - 1;

      await tester.pumpWidget(
        _buildScreen(
          booksReadPerYear: {lastYear: 12},
          pagesReadPerYear: {lastYear: 4200},
          monthlyHeatmap: {
            lastYear: {1: 2, 6: 3},
          },
          dailyHeatmap: {
            lastYear: {'$lastYear-01-15': 1},
          },
        ),
      );
      await tester.pumpAndSettle();

      // Current year appears in Books Read Per Year, Pages Read Per Year,
      // Monthly Heatmap dropdown, and Daily Heatmap dropdown.
      expect(find.text('$currentYear'), findsNWidgets(4));
      expect(find.text('$lastYear'), findsAtLeastNWidgets(2));
      expect(find.text('0'), findsNWidgets(2));

      // Both heatmaps default to the current year.
      final dropdowns =
          tester
              .widgetList<DropdownButton<int>>(find.byType(DropdownButton<int>))
              .toList();
      expect(dropdowns, hasLength(2));
      expect(dropdowns[0].value, currentYear);
      expect(dropdowns[1].value, currentYear);
    },
  );

  testWidgets(
    'shows current year in all reading activity sections even with no data',
    (tester) async {
      final currentYear = DateTime.now().year;

      await tester.pumpWidget(
        _buildScreen(
          booksReadPerYear: const {},
          pagesReadPerYear: const {},
          monthlyHeatmap: const {},
          dailyHeatmap: const {},
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('$currentYear'), findsNWidgets(4));
      expect(find.text('0'), findsNWidgets(2));

      final dropdowns =
          tester
              .widgetList<DropdownButton<int>>(find.byType(DropdownButton<int>))
              .toList();
      expect(dropdowns, hasLength(2));
      expect(dropdowns[0].value, currentYear);
      expect(dropdowns[1].value, currentYear);
    },
  );

  testWidgets('preserves existing current year counts when data exists', (
    tester,
  ) async {
    final currentYear = DateTime.now().year;

    await tester.pumpWidget(
      _buildScreen(
        booksReadPerYear: {currentYear: 5},
        pagesReadPerYear: {currentYear: 1500},
        monthlyHeatmap: {
          currentYear: {1: 5},
        },
        dailyHeatmap: {
          currentYear: {'$currentYear-01-01': 1},
        },
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('$currentYear'), findsNWidgets(4));
    expect(find.text('5'), findsAtLeastNWidgets(1));
    expect(find.text('1500'), findsOneWidget);
    expect(find.text('0'), findsNothing);
  });
}
