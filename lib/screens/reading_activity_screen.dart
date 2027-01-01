import 'package:flutter/material.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/db/database_helper.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/model/book.dart';
import 'package:myrandomlibrary/model/book_competition.dart';
import 'package:myrandomlibrary/repositories/book_competition_repository.dart';
import 'package:myrandomlibrary/screens/books_by_decade.dart';
import 'package:myrandomlibrary/screens/books_by_year.dart';
import 'package:myrandomlibrary/screens/new_ui/new_past_years_competition_screen.dart';
import 'package:myrandomlibrary/screens/new_ui/new_year_challenges_screen_2.dart';
import 'package:myrandomlibrary/widgets/statistics/reading_efficiency_card.dart';

/// New "Reading Activity" statistics screen matching the redesigned UI.
///
/// Preserves the original content (books read per year, pages read per year,
/// monthly heatmap, daily heatmap, reading goals, reading efficiency,
/// books by decade) while adopting the v2 visual language. Each section is
/// collapsible.
class ReadingActivityScreen extends StatefulWidget {
  final Map<int, int>? booksReadPerYear;
  final Map<int, int>? pagesReadPerYear;
  final Map<int, Map<int, int>> monthlyHeatmap;
  final Map<int, Map<String, int>> dailyHeatmap;
  final double readingVelocity;
  final double pagesPerHour;
  final int averageSecondsPerBook;
  final double averageDaysToFinish;
  final double averageBooksPerYear;
  final int booksUsedInAverageDays;
  final int yearsWithBooks;
  final double readingEfficiencyPercentage;
  final int booksUsedInEfficiency;
  final int booksFasterThanAverage;
  final int booksSlowerThanAverage;
  final List<Book> books;

  static Color get kBg => V2Colors.background;
  static Color get kPrimary => V2Colors.primary;
  static Color get kSecondary => V2Colors.secondary;
  static const kTertiary = Color(0xFFBC92A6); // Not represented in V2Colors.
  static Color get kMuted => V2Colors.border;
  static Color get kText => V2Colors.textPrimary;
  static Color get kSub => V2Colors.textSecondary;
  static Color get kBorder =>
      V2Colors.border.withValues(alpha: .3); // Exact alpha variant.
  static Color get kDivider => V2Colors.divider;
  static Color get kBarBg => V2Colors.divider;

  const ReadingActivityScreen({
    super.key,
    required this.booksReadPerYear,
    required this.pagesReadPerYear,
    required this.monthlyHeatmap,
    required this.dailyHeatmap,
    required this.readingVelocity,
    required this.pagesPerHour,
    required this.averageSecondsPerBook,
    required this.averageDaysToFinish,
    required this.averageBooksPerYear,
    required this.booksUsedInAverageDays,
    required this.yearsWithBooks,
    required this.readingEfficiencyPercentage,
    required this.booksUsedInEfficiency,
    required this.booksFasterThanAverage,
    required this.booksSlowerThanAverage,
    required this.books,
  });

  @override
  State<ReadingActivityScreen> createState() => _ReadingActivityScreenState();
}

class _ReadingActivityScreenState extends State<ReadingActivityScreen>
    with WidgetsBindingObserver {
  static Color get _kBg => ReadingActivityScreen.kBg;
  static Color get _kPrimary => ReadingActivityScreen.kPrimary;
  static Color get _kSecondary => ReadingActivityScreen.kSecondary;
  static Color get _kTertiary => ReadingActivityScreen.kTertiary;
  static Color get _kText => ReadingActivityScreen.kText;
  static Color get _kSub => ReadingActivityScreen.kSub;
  static Color get _kBorder => ReadingActivityScreen.kBorder;
  static Color get _kBarBg => ReadingActivityScreen.kBarBg;

  final Set<String> _collapsedSections = {};

  // Monthly heatmap year selection
  late int _monthlySelectedYear;

  // Daily heatmap year selection
  late int _dailySelectedYear;

  // Books by decade toggle
  bool _showReadBooks = false;

  // Past book competition winners
  List<BookCompetition> _pastWinners = [];
  bool _isLoadingPastWinners = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeMonthlyYear();
    _initializeDailyYear();
    _loadPastWinners();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadPastWinners();
    }
  }

  Future<void> _loadPastWinners() async {
    try {
      final db = await DatabaseHelper.instance.database;
      final repository = BookCompetitionRepository(db);
      final currentYear = DateTime.now().year;
      final winners = await repository.getPastYearsWinners(currentYear);
      if (mounted) {
        setState(() {
          _pastWinners = winners;
          _isLoadingPastWinners = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading past winners: $e');
      if (mounted) {
        setState(() => _isLoadingPastWinners = false);
      }
    }
  }

  List<int> _monthlyHeatmapYears() {
    final currentYear = DateTime.now().year;
    final years =
        {...widget.monthlyHeatmap.keys, currentYear}.toList()
          ..sort((a, b) => b.compareTo(a));
    return years;
  }

  List<int> _dailyHeatmapYears() {
    final currentYear = DateTime.now().year;
    final years =
        {...widget.dailyHeatmap.keys, currentYear}.toList()
          ..sort((a, b) => b.compareTo(a));
    return years;
  }

  void _initializeMonthlyYear() {
    _monthlySelectedYear = _monthlyHeatmapYears().first;
  }

  void _initializeDailyYear() {
    _dailySelectedYear = _dailyHeatmapYears().first;
  }

  void _toggleSection(String key) {
    setState(() {
      if (_collapsedSections.contains(key)) {
        _collapsedSections.remove(key);
      } else {
        _collapsedSections.add(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _kBg,
      appBar: AppBar(
        backgroundColor: _kBg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _kPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.section_reading_activity,
          style: TextStyle(
            fontFamily: V2Typography.family,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: _kPrimary,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: V2Colors.border),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          20 + MediaQuery.of(context).viewPadding.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Best Past Books
            if (!_isLoadingPastWinners && _pastWinners.isNotEmpty) ...[
              GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NewPastYearsCompetitionScreen(),
                    ),
                  );
                  _loadPastWinners();
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: V2Colors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: V2Colors.borderStrong.withValues(alpha: .1),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.emoji_events, color: _kPrimary, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              l10n.best_past_books,
                              style: TextStyle(
                                fontFamily: V2Typography.family,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _kPrimary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 12, color: _kSub),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ..._pastWinners
                          .take(3)
                          .map(
                            (winner) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: V2Colors.chip,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: V2Colors.border,
                                      ),
                                    ),
                                    child: Text(
                                      '${winner.year}',
                                      style: TextStyle(
                                        fontFamily: V2Typography.family,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: _kPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      winner.bookName,
                                      style: TextStyle(
                                        fontFamily: V2Typography.family,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: _kPrimary,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            // Books Read Per Year
            _buildCollapsibleCard(
              sectionKey: 'books_per_year',
              title: l10n.books_read_per_year,
              child: _buildBooksReadPerYearContent(context, l10n),
            ),
            const SizedBox(height: 16),
            // Pages Read Per Year
            _buildCollapsibleCard(
              sectionKey: 'pages_per_year',
              title: l10n.pages_read_per_year,
              child: _buildPagesReadPerYearContent(context, l10n),
            ),
            const SizedBox(height: 16),
            // Monthly Reading Heatmap
            _buildCollapsibleCard(
              sectionKey: 'monthly_heatmap',
              title: l10n.monthly_reading_heatmap,
              child: _buildMonthlyHeatmapContent(context, l10n),
            ),
            const SizedBox(height: 16),
            // Daily Reading Heatmap
            _buildCollapsibleCard(
              sectionKey: 'daily_heatmap',
              title: l10n.daily_reading_heatmap,
              child: _buildDailyHeatmapContent(context, l10n),
            ),
            const SizedBox(height: 16),
            // Reading Goals
            _buildYearChallenges2Card(context, l10n),
            const SizedBox(height: 16),
            // Reading Efficiency — Insight-first card
            _buildCollapsibleCard(
              sectionKey: 'reading_efficiency',
              title: l10n.reading_efficiency,
              child: ReadingEfficiencyCard(
                readingVelocity: widget.readingVelocity,
                pagesPerHour: widget.pagesPerHour,
                averageSecondsPerBook: widget.averageSecondsPerBook,
                averageDaysToFinish: widget.averageDaysToFinish,
                averageBooksPerYear: widget.averageBooksPerYear,
                booksUsedInAverageDays: widget.booksUsedInAverageDays,
                yearsWithBooks: widget.yearsWithBooks,
              ),
            ),
            const SizedBox(height: 16),
            // Books by Decade
            _buildCollapsibleCard(
              sectionKey: 'books_by_decade',
              title: l10n.books_by_decade,
              child: _buildBooksByDecadeContent(context, l10n),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Collapsible card shell ───────────────────────────────────────

  Widget _buildCollapsibleCard({
    required String sectionKey,
    required String title,
    required Widget child,
  }) {
    final isCollapsed = _collapsedSections.contains(sectionKey);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: V2Colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _kBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => _toggleSection(sectionKey),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: _kPrimary,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: isCollapsed ? -0.25 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(Icons.expand_more, color: _kPrimary),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child:
                isCollapsed
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: child,
                    ),
          ),
        ],
      ),
    );
  }

  // ─── Books Read Per Year ──────────────────────────────────────────

  Widget _buildBooksReadPerYearContent(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final currentYear = DateTime.now().year;
    final booksByYear = Map<int, int>.from(widget.booksReadPerYear ?? {});
    booksByYear.putIfAbsent(currentYear, () => 0);
    final sortedYears =
        booksByYear.entries.toList()..sort((a, b) => b.key.compareTo(a.key));

    final maxValue = sortedYears
        .map((e) => e.value)
        .reduce((a, b) => a > b ? a : b);

    return Column(
      children: [
        ...sortedYears.map((entry) {
          final percentage =
              maxValue > 0 ? (entry.value / maxValue).clamp(0.0, 1.0) : 0.0;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BooksByYearScreen(initialYear: entry.key),
                  ),
                );
              },
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: [
                  SizedBox(
                    width: 52,
                    child: Text(
                      '${entry.key}',
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _kSub,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildBar(
                      percentage: percentage,
                      value: '${entry.value}',
                      barColor: _kSecondary,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (_) =>
                        BooksByYearScreen(initialYear: sortedYears.first.key),
              ),
            );
          },
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'View more',
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _kPrimary,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: _kPrimary, size: 18),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Pages Read Per Year ──────────────────────────────────────────

  Widget _buildPagesReadPerYearContent(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final currentYear = DateTime.now().year;
    final pagesByYear = Map<int, int>.from(widget.pagesReadPerYear ?? {});
    pagesByYear.putIfAbsent(currentYear, () => 0);
    final sortedYears =
        pagesByYear.entries.toList()..sort((a, b) => b.key.compareTo(a.key));

    final maxValue = sortedYears
        .map((e) => e.value)
        .reduce((a, b) => a > b ? a : b);

    return Column(
      children:
          sortedYears.map((entry) {
            final percentage =
                maxValue > 0 ? (entry.value / maxValue).clamp(0.0, 1.0) : 0.0;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  SizedBox(
                    width: 52,
                    child: Text(
                      '${entry.key}',
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _kSub,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildBar(
                      percentage: percentage,
                      value: '${entry.value}',
                      barColor: _kTertiary,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }

  // ─── Monthly Heatmap ──────────────────────────────────────────────

  Widget _buildMonthlyHeatmapContent(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final sortedYears = _monthlyHeatmapYears();
    final selectedYear =
        sortedYears.contains(_monthlySelectedYear)
            ? _monthlySelectedYear
            : sortedYears.first;
    final yearData = widget.monthlyHeatmap[selectedYear] ?? {};

    int maxCount = 0;
    for (var count in yearData.values) {
      if (count > maxCount) maxCount = count;
    }
    if (maxCount == 0) maxCount = 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Year selector & subtitle
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.books_finished_per_month,
              style: TextStyle(fontSize: 13, color: _kSub),
            ),
            _buildYearDropdown(
              sortedYears,
              selectedYear,
              (year) => setState(() => _monthlySelectedYear = year),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Legend
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.less, style: TextStyle(fontSize: 11, color: _kSub)),
            const SizedBox(width: 4),
            ...List.generate(5, (index) {
              final intensity = (index + 1) * 0.2;
              final color =
                  Color.lerp(
                    _kSecondary.withValues(alpha: 0.3),
                    _kPrimary,
                    intensity,
                  )!;
              return Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
            const SizedBox(width: 4),
            Text(l10n.more, style: TextStyle(fontSize: 11, color: _kSub)),
          ],
        ),
        const SizedBox(height: 16),
        // 3x4 grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
            childAspectRatio: 2.2,
          ),
          itemCount: 12,
          itemBuilder: (context, index) {
            final month = index + 1;
            final count = yearData[month] ?? 0;
            final intensity =
                maxCount > 0 ? (count / maxCount).clamp(0.0, 1.0) : 0.0;
            final cellColor =
                count == 0
                    ? _kBarBg
                    : Color.lerp(
                      _kSecondary.withValues(alpha: 0.3),
                      _kPrimary,
                      intensity,
                    )!;

            return Tooltip(
              message: '${_getMonthAbbr(month)} $selectedYear: $count books',
              child: Container(
                decoration: BoxDecoration(
                  color: cellColor,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: _kBorder, width: 1),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _getMonthAbbr(month),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: intensity > 0.5 ? V2Colors.onPrimary : _kText,
                      ),
                    ),
                    if (count > 0)
                      Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: intensity > 0.5 ? V2Colors.onPrimary : _kText,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ─── Daily Heatmap ────────────────────────────────────────────────

  Widget _buildDailyHeatmapContent(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final sortedYears = _dailyHeatmapYears();
    final selectedYear =
        sortedYears.contains(_dailySelectedYear)
            ? _dailySelectedYear
            : sortedYears.first;
    final yearData = widget.dailyHeatmap[selectedYear] ?? {};

    final daysRead = yearData.keys.length;
    final totalDaysInYear =
        DateTime(
          selectedYear + 1,
          1,
          1,
        ).difference(DateTime(selectedYear, 1, 1)).inDays;
    final percentage =
        totalDaysInYear > 0
            ? (daysRead / totalDaysInYear * 100).toStringAsFixed(1)
            : '0';

    final monthAbbrs = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Year selector & summary
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.days_read_summary(
                  daysRead.toString(),
                  totalDaysInYear.toString(),
                  percentage,
                ),
                style: TextStyle(fontSize: 13, color: _kSub),
              ),
            ),
            _buildYearDropdown(
              sortedYears,
              selectedYear,
              (year) => setState(() => _dailySelectedYear = year),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Grid: 12 month columns x 31 day rows
        LayoutBuilder(
          builder: (context, constraints) {
            const dayLabelWidth = 20.0;
            final availableWidth = constraints.maxWidth - dayLabelWidth;
            final cellSize = (availableWidth / 12 - 2).clamp(4.0, 14.0);
            const gap = 3.0;

            return Column(
              children: [
                // Month header row
                Row(
                  children: [
                    const SizedBox(width: dayLabelWidth),
                    ...List.generate(12, (monthIndex) {
                      return SizedBox(
                        width: cellSize + gap,
                        child: Center(
                          child: Text(
                            monthAbbrs[monthIndex],
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: _kSub,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
                const SizedBox(height: 4),
                // 31 day rows
                ...List.generate(31, (dayIndex) {
                  final day = dayIndex + 1;
                  return Row(
                    children: [
                      SizedBox(
                        width: dayLabelWidth,
                        child: Text(
                          '$day',
                          style: TextStyle(fontSize: 7, color: _kSub),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      ...List.generate(12, (monthIndex) {
                        final month = monthIndex + 1;
                        final daysInMonth = DateUtils.getDaysInMonth(
                          selectedYear,
                          month,
                        );
                        if (day > daysInMonth) {
                          return SizedBox(
                            width: cellSize + gap,
                            height: cellSize + gap,
                          );
                        }
                        final dayKey =
                            '$selectedYear-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
                        final didRead = yearData.containsKey(dayKey);
                        return Container(
                          width: cellSize,
                          height: cellSize,
                          margin: const EdgeInsets.all(gap / 2),
                          decoration: BoxDecoration(
                            color: didRead ? _kPrimary : _kBarBg,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      }),
                    ],
                  );
                }),
              ],
            );
          },
        ),
      ],
    );
  }

  // ─── Reading Goals card ─────────────────────────────────────────

  Widget _buildYearChallenges2Card(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NewYearChallengesScreen2(),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: V2Colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _kBorder),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.flag, color: _kSecondary, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.reading_goals,
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _kPrimary,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: _kPrimary, size: 22),
          ],
        ),
      ),
    );
  }

  // ─── Books by Decade ──────────────────────────────────────────────

  Widget _buildBooksByDecadeContent(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final sortedBooksByDecade = _computeSortedBooksByDecade();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // All / Read toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              l10n.all_label,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: !_showReadBooks ? _kPrimary : _kSub,
              ),
            ),
            Switch(
              value: _showReadBooks,
              activeThumbColor: _kPrimary,
              onChanged: (val) {
                setState(() {
                  _showReadBooks = val;
                });
              },
            ),
            Text(
              l10n.read_label,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _showReadBooks ? _kPrimary : _kSub,
              ),
            ),
          ],
        ),
        Text(
          '(${l10n.based_on_publication_year})',
          style: TextStyle(
            fontSize: 12,
            color: _kSub,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 12),
        if (sortedBooksByDecade.isEmpty)
          _buildNoData(l10n)
        else
          ...sortedBooksByDecade.map((entry) {
            final maxValue = sortedBooksByDecade
                .map((e) => e.value)
                .reduce((a, b) => a > b ? a : b);
            final percentage =
                maxValue > 0 ? (entry.value / maxValue).clamp(0.0, 1.0) : 0.0;
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => BooksByDecadeScreen(
                            initialDecade: entry.key,
                            showReadOnly: _showReadBooks,
                          ),
                    ),
                  );
                },
                behavior: HitTestBehavior.opaque,
                child: Row(
                  children: [
                    SizedBox(
                      width: 60,
                      child: Text(
                        entry.key,
                        style: TextStyle(
                          fontFamily: V2Typography.family,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _kSub,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildBar(
                        percentage: percentage,
                        value: '${entry.value}',
                        barColor: _kSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        if (sortedBooksByDecade.isNotEmpty) ...[
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => BooksByDecadeScreen(
                        initialDecade: sortedBooksByDecade.first.key,
                        showReadOnly: _showReadBooks,
                      ),
                ),
              );
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'View more',
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _kPrimary,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, color: _kPrimary, size: 18),
              ],
            ),
          ),
        ],
      ],
    );
  }

  List<MapEntry<String, int>> _computeSortedBooksByDecade() {
    final Map<String, int> booksByDecade = {};
    for (var book in widget.books) {
      final isRead = book.readCount != null && book.readCount! > 0;
      final shouldInclude = _showReadBooks ? isRead : true;
      if (shouldInclude && book.originalPublicationYear != null) {
        int pubYear = book.originalPublicationYear!;
        if (pubYear > 9999) pubYear = pubYear ~/ 10000;
        final decade = (pubYear ~/ 10) * 10;
        final decadeLabel = '${decade}s';
        final multiplier =
            (book.isBundle == true &&
                    book.bundleCount != null &&
                    book.bundleCount! > 0)
                ? book.bundleCount!
                : 1;
        booksByDecade[decadeLabel] =
            (booksByDecade[decadeLabel] ?? 0) + multiplier;
      }
    }
    return booksByDecade.entries.toList()..sort((a, b) {
      final aD = int.parse(a.key.replaceAll('s', ''));
      final bD = int.parse(b.key.replaceAll('s', ''));
      return bD.compareTo(aD);
    });
  }

  // ─── Shared helpers ───────────────────────────────────────────────

  Widget _buildBar({
    required double percentage,
    required String value,
    required Color barColor,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final barPixelWidth = constraints.maxWidth * percentage;
        final textColor = barPixelWidth >= 8 ? Colors.white : _kText;
        return Stack(
          children: [
            Container(
              height: 22,
              decoration: BoxDecoration(
                color: _kBarBg,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            FractionallySizedBox(
              widthFactor: percentage,
              child: Container(
                height: 22,
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            Container(
              height: 22,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  color: textColor,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildYearDropdown(
    List<int> sortedYears,
    int selectedYear,
    ValueChanged<int> onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: _kBorder),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButton<int>(
        value: selectedYear,
        underline: const SizedBox.shrink(),
        isDense: true,
        dropdownColor: V2Colors.surface,
        style: TextStyle(
          fontFamily: V2Typography.family,
          fontSize: 13,
          color: _kText,
        ),
        items:
            sortedYears.map((year) {
              return DropdownMenuItem<int>(value: year, child: Text('$year'));
            }).toList(),
        onChanged: (year) {
          if (year != null) onChanged(year);
        },
      ),
    );
  }

  Widget _buildNoData(AppLocalizations l10n) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(l10n.no_data, style: TextStyle(fontSize: 14, color: _kSub)),
      ),
    );
  }

  String _getMonthAbbr(int month) {
    const monthAbbrs = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return monthAbbrs[month];
  }
}
