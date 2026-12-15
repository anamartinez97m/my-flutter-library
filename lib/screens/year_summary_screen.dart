import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/db/database_helper.dart';
import 'package:myrandomlibrary/helpers/year_summary_calculator.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/model/book.dart';
import 'package:myrandomlibrary/model/book_competition.dart';
import 'package:myrandomlibrary/model/read_date.dart';
import 'package:myrandomlibrary/model/reading_session.dart';
import 'package:myrandomlibrary/repositories/book_competition_repository.dart';
import 'package:myrandomlibrary/repositories/year_challenge_repository.dart';
import 'package:myrandomlibrary/screens/new_ui/new_book_detail.dart';
import 'package:myrandomlibrary/screens/year_summary_share_screen.dart';

class YearSummaryScreen extends StatefulWidget {
  final int initialYear;
  final List<Book> books;
  final Map<int, List<ReadDate>> bookReadDates;
  final Map<int, List<ReadingSession>> bookSessions;
  final Map<String, int?> formatSagaMapping;

  const YearSummaryScreen({
    super.key,
    required this.initialYear,
    required this.books,
    required this.bookReadDates,
    required this.bookSessions,
    required this.formatSagaMapping,
  });

  @override
  State<YearSummaryScreen> createState() => _YearSummaryScreenState();
}

class _YearSummaryScreenState extends State<YearSummaryScreen> {
  late int _selectedYear;
  late List<int> _availableYears;

  Set<int> _clubBookIds = {};
  final Map<int, BookCompetition?> _winnerByYear = {};
  final Map<int, Map<String, dynamic>?> _challengeByYear = {};
  bool _isLoadingExtras = true;

  @override
  void initState() {
    super.initState();
    final years = YearSummaryCalculator.availableYears(
      widget.books,
      widget.bookReadDates,
    );
    final currentYear = DateTime.now().year;
    if (!years.contains(currentYear)) {
      years.insert(0, currentYear);
    }
    _availableYears = years;
    _selectedYear =
        _availableYears.contains(widget.initialYear)
            ? widget.initialYear
            : _availableYears.first;
    _loadExtras(_selectedYear);
  }

  Future<void> _loadExtras(int year) async {
    try {
      final db = await DatabaseHelper.instance.database;

      if (_clubBookIds.isEmpty) {
        try {
          final clubRows = await db.rawQuery(
            'SELECT DISTINCT book_id FROM reading_clubs',
          );
          _clubBookIds =
              clubRows
                  .map((r) => r['book_id'] as int?)
                  .whereType<int>()
                  .toSet();
        } catch (_) {}
      }

      if (!_winnerByYear.containsKey(year)) {
        try {
          final compRepo = BookCompetitionRepository(db);
          final res = await compRepo.getCompetitionResults(year);
          _winnerByYear[year] = res?.yearlyWinner;
        } catch (_) {
          _winnerByYear[year] = null;
        }
      }

      if (!_challengeByYear.containsKey(year)) {
        try {
          final challengeRepo = YearChallengeRepository(db);
          _challengeByYear[year] = await challengeRepo.getChallengeProgress(
            year,
          );
        } catch (_) {
          _challengeByYear[year] = null;
        }
      }

      if (mounted) {
        setState(() => _isLoadingExtras = false);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoadingExtras = false);
      }
    }
  }

  void _selectYear(int year) {
    if (year == _selectedYear) return;
    setState(() {
      _selectedYear = year;
      _isLoadingExtras =
          !_winnerByYear.containsKey(year) ||
          !_challengeByYear.containsKey(year);
    });
    _loadExtras(year);
  }

  YearSummaryData _computeSummary() {
    return YearSummaryCalculator(
      year: _selectedYear,
      books: widget.books,
      bookReadDates: widget.bookReadDates,
      bookSessions: widget.bookSessions,
      formatSagaMapping: widget.formatSagaMapping,
      clubBookIds: _clubBookIds,
      yearlyWinner: _winnerByYear[_selectedYear],
      challengeProgress: _challengeByYear[_selectedYear],
    ).compute();
  }

  BoxDecoration _cardDeco({double radius = 12}) => BoxDecoration(
    color: V2Colors.surface,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: V2Colors.borderStrong.withValues(alpha: .1)),
    boxShadow: const [
      BoxShadow(color: Color(0x0A000000), blurRadius: 6, offset: Offset(0, 4)),
    ],
  );

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    if (hours > 0 && mins > 0) return '${hours}h ${mins}m';
    if (hours > 0) return '${hours}h';
    if (mins > 0) return '${mins}m';
    return '0m';
  }

  String _formatDecimal(double v) {
    if (v == v.roundToDouble()) return v.round().toString();
    return v.toStringAsFixed(1);
  }

  String _monthShortName(BuildContext context, int month) {
    final locale = Localizations.localeOf(context).toString();
    return DateFormat.MMM(locale).format(DateTime(2024, month, 1));
  }

  String _monthFullName(BuildContext context, int month) {
    final locale = Localizations.localeOf(context).toString();
    final raw = DateFormat.MMMM(locale).format(DateTime(2024, month, 1));
    if (raw.isEmpty) return raw;
    return raw[0].toUpperCase() + raw.substring(1);
  }

  String _slotLabel(AppLocalizations l10n, String slot) {
    switch (slot) {
      case 'late_night':
        return l10n.year_summary_slot_late_night;
      case 'morning':
        return l10n.year_summary_slot_morning;
      case 'afternoon':
        return l10n.year_summary_slot_afternoon;
      default:
        return l10n.year_summary_slot_night;
    }
  }

  void _openBookDetail(Book book) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => NewBookDetailScreen(book: book)),
    );
  }

  void _showBreakdownBooksSheet({
    required String title,
    required List<BookHighlight> items,
  }) {
    if (items.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: V2Colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        final maxHeight = MediaQuery.of(sheetContext).size.height * 0.65;
        return SafeArea(
          top: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: V2Colors.borderStrong.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: V2Typography.family,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: V2Colors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      _buildPill(l10n.year_summary_books_chip(items.length)),
                    ],
                  ),
                ),
                Divider(height: 1, color: V2Colors.border),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, index) {
                      final item = items[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {
                          Navigator.pop(sheetContext);
                          _openBookDetail(item.book);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: V2Colors.surfaceMuted,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: V2Colors.borderSoft),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: SizedBox(
                                  width: 36,
                                  height: 52,
                                  child: _buildCoverImage(
                                    item.coverUrl,
                                    item.title,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: V2Typography.family,
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: V2Colors.textPrimary,
                                      ),
                                    ),
                                    if (item.author != null &&
                                        item.author!.isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        item.author!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: V2Typography.family,
                                          fontSize: 12,
                                          color: V2Colors.textSecondary,
                                        ),
                                      ),
                                    ],
                                    if (item.rating != null ||
                                        (item.pages != null &&
                                            item.pages! > 0)) ...[
                                      const SizedBox(height: 3),
                                      Row(
                                        children: [
                                          if (item.rating != null) ...[
                                            Text(
                                              '${item.rating!.toStringAsFixed(1)} ★',
                                              style: TextStyle(
                                                fontFamily: V2Typography.family,
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: V2Colors.rating,
                                              ),
                                            ),
                                            if (item.pages != null &&
                                                item.pages! > 0)
                                              const SizedBox(width: 8),
                                          ],
                                          if (item.pages != null &&
                                              item.pages! > 0)
                                            Text(
                                              l10n.year_summary_pages_short(
                                                item.pages!,
                                              ),
                                              style: TextStyle(
                                                fontFamily: V2Typography.family,
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w600,
                                                color: V2Colors.textMuted,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.chevron_right_rounded,
                                size: 18,
                                color: V2Colors.textMuted,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Book? _findWinnerBook(BookCompetition winner) {
    for (final b in widget.books) {
      if (b.bookId == winner.winnerBookId) return b;
    }
    for (final b in widget.books) {
      if (b.bookId == winner.bookId) return b;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final summary = _computeSummary();
    final numFmt = NumberFormat.decimalPattern();

    return Scaffold(
      backgroundColor: V2Colors.background,
      appBar: AppBar(
        backgroundColor: V2Colors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: V2Colors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.year_summary_title,
          style: TextStyle(
            fontFamily: V2Typography.family,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: V2Colors.primary,
            letterSpacing: -0.4,
          ),
        ),
        centerTitle: true,
        actions: [
          if (!summary.isEmpty)
            IconButton(
              icon: Icon(Icons.share_outlined, color: V2Colors.primary),
              tooltip: l10n.year_summary_share,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => YearSummaryShareScreen(summary: summary),
                  ),
                );
              },
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: V2Colors.border),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          18,
          16,
          18,
          28 + MediaQuery.of(context).viewPadding.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildYearSelector(),
            const SizedBox(height: 16),
            if (summary.isEmpty)
              _buildEmptyState(l10n)
            else ...[
              _buildHeadlineSection(l10n, summary, numFmt),
              const SizedBox(height: 22),
              _buildTasteSection(l10n, summary),
              const SizedBox(height: 22),
              _buildPaceSection(l10n, summary),
              const SizedBox(height: 22),
              _buildHighlightsSection(l10n, summary, numFmt),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildYearSelector() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _availableYears.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final year = _availableYears[index];
          final selected = year == _selectedYear;
          return GestureDetector(
            onTap: () => _selectYear(year),
            child: AnimatedContainer(
              duration: V2Motion.fast,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? V2Colors.primary : V2Colors.chip,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: selected ? V2Colors.primary : V2Colors.border,
                ),
              ),
              child: Text(
                year.toString(),
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: selected ? V2Colors.onPrimary : V2Colors.primary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
      decoration: _cardDeco(radius: 16),
      child: Column(
        children: [
          Icon(Icons.auto_stories_outlined, size: 42, color: V2Colors.disabled),
          const SizedBox(height: 12),
          Text(
            l10n.year_summary_no_data(_selectedYear.toString()),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: V2Colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // ── Section 1: Headline numbers ────────────────────────────────────────────
  Widget _buildHeadlineSection(
    AppLocalizations l10n,
    YearSummaryData summary,
    NumberFormat numFmt,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildBentoTile(
                  icon: Icons.menu_book_rounded,
                  label: l10n.year_summary_books_read,
                  value: numFmt.format(summary.booksRead),
                  sub:
                      '${numFmt.format(summary.totalPages)} ${l10n.pages.toLowerCase()}',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildBentoTile(
                  icon: Icons.straighten_rounded,
                  label: l10n.year_summary_median_pages,
                  value:
                      summary.medianPages != null
                          ? numFmt.format(summary.medianPages!.round())
                          : '—',
                  sub:
                      summary.averagePages != null
                          ? l10n.year_summary_avg_pages(
                            numFmt.format(summary.averagePages!.round()),
                          )
                          : '',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildBentoTile(
                  icon: Icons.star_rounded,
                  iconColor: V2Colors.rating,
                  label: l10n.average_rating,
                  value:
                      summary.averageRating != null
                          ? '${summary.averageRating!.toStringAsFixed(2)} ★'
                          : '—',
                  valueColor: V2Colors.rating,
                  sub:
                      summary.fiveStarCount > 0
                          ? l10n.year_summary_five_star_count(
                            summary.fiveStarCount,
                          )
                          : '',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildBentoTile(
                  icon: Icons.schedule_rounded,
                  label: l10n.year_summary_reading_time,
                  value:
                      summary.totalReadingSeconds > 0
                          ? _formatDuration(summary.totalReadingSeconds)
                          : (summary.daysReadCount > 0
                              ? '${summary.daysReadCount}d'
                              : '—'),
                  sub:
                      summary.daysReadCount > 0
                          ? l10n.year_summary_days_read(summary.daysReadCount)
                          : '',
                ),
              ),
            ],
          ),
        ),

        // Book of the Year winner
        if (!_isLoadingExtras && summary.yearlyWinner != null) ...[
          const SizedBox(height: 12),
          Builder(
            builder: (context) {
              final winner = summary.yearlyWinner!;
              final winnerBook = _findWinnerBook(winner);
              final card = Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: _cardDeco(),
                child: Row(
                  children: [
                    if (winnerBook != null) ...[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: SizedBox(
                          width: 40,
                          height: 58,
                          child: _buildCoverImage(
                            winnerBook.coverUrl,
                            winner.bookName,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ] else ...[
                      Icon(
                        Icons.emoji_events,
                        color: V2Colors.rating,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (winnerBook != null) ...[
                                Icon(
                                  Icons.emoji_events,
                                  color: V2Colors.rating,
                                  size: 14,
                                ),
                                const SizedBox(width: 5),
                              ],
                              Expanded(
                                child: Text(
                                  l10n.best_book_of_year(
                                    summary.year.toString(),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: V2Typography.family,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: V2Colors.textSecondary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            winner.bookName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: V2Typography.family,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: V2Colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (winnerBook != null) ...[
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: V2Colors.textMuted,
                      ),
                    ],
                  ],
                ),
              );
              if (winnerBook == null) return card;
              return GestureDetector(
                onTap: () => _openBookDetail(winnerBook),
                child: card,
              );
            },
          ),
        ],

        // Year Challenge progress
        if (!_isLoadingExtras &&
            summary.challenge != null &&
            (summary.challenge!.targetBooks > 0 ||
                summary.challenge!.targetPages > 0)) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.flag_rounded, size: 18, color: V2Colors.primary),
                    const SizedBox(width: 8),
                    Text(
                      l10n.year_summary_challenge_title,
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.primary,
                      ),
                    ),
                  ],
                ),
                if (summary.challenge!.targetBooks > 0) ...[
                  const SizedBox(height: 10),
                  _buildChallengeBar(
                    label:
                        '${summary.challenge!.booksRead} / ${summary.challenge!.targetBooks} ${l10n.year_summary_books_read.toLowerCase()}',
                    progress: summary.challenge!.booksProgress,
                  ),
                ],
                if (summary.challenge!.targetPages > 0) ...[
                  const SizedBox(height: 8),
                  _buildChallengeBar(
                    label:
                        '${numFmt.format(summary.challenge!.pagesRead)} / ${numFmt.format(summary.challenge!.targetPages)} ${l10n.pages.toLowerCase()}',
                    progress: summary.challenge!.pagesProgress,
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildBentoTile({
    required IconData icon,
    required String label,
    required String value,
    required String sub,
    Color? iconColor,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: _cardDeco(radius: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 22, color: iconColor ?? V2Colors.primary),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: V2Colors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: valueColor ?? V2Colors.primary,
            ),
          ),
          if (sub.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              sub,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 11,
                color: V2Colors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildChallengeBar({required String label, required double progress}) {
    final pct = (progress * 100).round();
    final done = progress >= 1.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: V2Colors.textPrimary,
              ),
            ),
            Text(
              '$pct%',
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: done ? V2Colors.success : V2Colors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 7,
            backgroundColor: V2Colors.divider,
            valueColor: AlwaysStoppedAnimation(
              done ? V2Colors.success : V2Colors.primary,
            ),
          ),
        ),
      ],
    );
  }

  // ── Section 2: Taste & Breakdown ───────────────────────────────────────────
  Widget _buildTasteSection(AppLocalizations l10n, YearSummaryData summary) {
    final seriesTotal = summary.seriesBooksCount + summary.standaloneBooksCount;
    final seriesRatio =
        seriesTotal > 0 ? summary.seriesBooksCount / seriesTotal : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          l10n.year_summary_taste_section,
          Icons.palette_outlined,
        ),
        const SizedBox(height: 10),

        // Top Genres
        if (summary.topGenres.isNotEmpty) ...[
          _buildRankedBarCard(
            title: l10n.year_summary_top_genres,
            items: summary.topGenres.take(5).toList(),
            onItemTap:
                (label) => _showBreakdownBooksSheet(
                  title: label,
                  items: summary.booksByGenre[label] ?? const [],
                ),
          ),
          const SizedBox(height: 12),
        ],

        // Top Tropes
        if (summary.topTropes.isNotEmpty) ...[
          _buildChipListCard(
            title: l10n.year_summary_top_tropes,
            items: summary.topTropes.take(8).toList(),
            onItemTap:
                (label) => _showBreakdownBooksSheet(
                  title: label,
                  items: summary.booksByTrope[label] ?? const [],
                ),
          ),
          const SizedBox(height: 12),
        ],

        // Top Authors
        if (summary.topAuthors.isNotEmpty) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardSubheading(l10n.year_summary_top_authors),
                const SizedBox(height: 10),
                ...summary.topAuthors.take(5).toList().asMap().entries.map((e) {
                  final idx = e.key;
                  final a = e.value;
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom:
                          idx < (summary.topAuthors.length.clamp(0, 5) - 1)
                              ? 8
                              : 0,
                    ),
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap:
                          () => _showBreakdownBooksSheet(
                            title: a.author,
                            items: summary.booksByAuthor[a.author] ?? const [],
                          ),
                      child: Row(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color:
                                  idx == 0 ? V2Colors.primary : V2Colors.chip,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${idx + 1}',
                              style: TextStyle(
                                fontFamily: V2Typography.family,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color:
                                    idx == 0
                                        ? V2Colors.onPrimary
                                        : V2Colors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              a.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: V2Typography.family,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: V2Colors.textPrimary,
                              ),
                            ),
                          ),
                          if (a.averageRating != null) ...[
                            Text(
                              '${a.averageRating!.toStringAsFixed(1)} ★',
                              style: TextStyle(
                                fontFamily: V2Typography.family,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: V2Colors.rating,
                              ),
                            ),
                            const SizedBox(width: 10),
                          ],
                          _buildPill(l10n.year_summary_books_chip(a.count)),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Languages & Formats
        if (summary.languageCounts.isNotEmpty) ...[
          _buildRankedBarCard(
            title: l10n.year_summary_languages,
            items: summary.languageCounts.take(5).toList(),
            onItemTap:
                (label) => _showBreakdownBooksSheet(
                  title: label,
                  items: summary.booksByLanguage[label] ?? const [],
                ),
          ),
          const SizedBox(height: 12),
        ],
        if (summary.formatCounts.isNotEmpty) ...[
          _buildRankedBarCard(
            title: l10n.year_summary_formats,
            items: summary.formatCounts.take(5).toList(),
            onItemTap:
                (label) => _showBreakdownBooksSheet(
                  title: label,
                  items: summary.booksByFormat[label] ?? const [],
                ),
          ),
          const SizedBox(height: 12),
        ],

        // Series vs Standalone + Completed Sagas
        if (seriesTotal > 0)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardSubheading(l10n.year_summary_series_vs_standalone),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        '${l10n.series}: ${summary.seriesBooksCount} (${(seriesRatio * 100).round()}%)',
                        style: TextStyle(
                          fontFamily: V2Typography.family,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: V2Colors.primary,
                        ),
                      ),
                      Text(
                        '${l10n.standalone}: ${summary.standaloneBooksCount} (${((1 - seriesRatio) * 100).round()}%)',
                        style: TextStyle(
                          fontFamily: V2Typography.family,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: V2Colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: seriesRatio,
                    minHeight: 8,
                    backgroundColor: V2Colors.secondary.withValues(alpha: 0.28),
                    valueColor: AlwaysStoppedAnimation(V2Colors.primary),
                  ),
                ),
                if (summary.sagasCompleted.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    l10n.year_summary_sagas_completed,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: V2Colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: summary.sagasCompleted.map(_buildPill).toList(),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  // ── Section 3: Pace & Habits ───────────────────────────────────────────────
  Widget _buildPaceSection(AppLocalizations l10n, YearSummaryData summary) {
    final maxMonthCount = summary.booksPerMonth.values.fold<int>(
      0,
      (a, b) => a > b ? a : b,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          l10n.year_summary_pace_section,
          Icons.speed_rounded,
        ),
        const SizedBox(height: 10),

        // 12-month bar chart
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: _cardDeco(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCardSubheading(l10n.year_summary_books_per_month),
              if (summary.bestMonth != null) ...[
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _buildPill(
                      l10n.year_summary_best_month(
                        _monthShortName(context, summary.bestMonth!),
                        summary.bestMonthCount,
                      ),
                    ),
                    if (summary.quietestMonth != null &&
                        summary.quietestMonth != summary.bestMonth)
                      _buildPill(
                        l10n.year_summary_quietest_month(
                          _monthShortName(context, summary.quietestMonth!),
                          summary.quietestMonthCount,
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 14),
              SizedBox(
                height: 100,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(12, (i) {
                    final m = i + 1;
                    final count = summary.booksPerMonth[m] ?? 0;
                    final isPeak = count == maxMonthCount && count > 0;
                    final h =
                        maxMonthCount > 0 ? (count / maxMonthCount) * 62 : 0.0;
                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap:
                            count > 0
                                ? () => _showBreakdownBooksSheet(
                                  title:
                                      '${_monthFullName(context, m)} ${summary.year}',
                                  items: summary.booksByMonth[m] ?? const [],
                                )
                                : null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.5),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (count > 0)
                                Text(
                                  '$count',
                                  style: TextStyle(
                                    fontFamily: V2Typography.family,
                                    fontSize: 10,
                                    fontWeight:
                                        isPeak
                                            ? FontWeight.w800
                                            : FontWeight.w600,
                                    color:
                                        isPeak
                                            ? V2Colors.primary
                                            : V2Colors.textSecondary,
                                  ),
                                ),
                              const SizedBox(height: 3),
                              Container(
                                height: count > 0 ? h.clamp(6.0, 62.0) : 3,
                                decoration: BoxDecoration(
                                  color:
                                      count == 0
                                          ? V2Colors.divider
                                          : (isPeak
                                              ? V2Colors.primary
                                              : V2Colors.secondary.withValues(
                                                alpha: 0.55,
                                              )),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(4),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                _monthShortName(
                                  context,
                                  m,
                                ).substring(0, 1).toUpperCase(),
                                style: TextStyle(
                                  fontFamily: V2Typography.family,
                                  fontSize: 10.5,
                                  fontWeight:
                                      isPeak
                                          ? FontWeight.w800
                                          : FontWeight.w500,
                                  color:
                                      isPeak
                                          ? V2Colors.primary
                                          : V2Colors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Days to finish + Fastest & Slowest
        if (summary.medianDaysToFinish != null) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.year_summary_median_days(
                    _formatDecimal(summary.medianDaysToFinish!),
                    _formatDecimal(summary.averageDaysToFinish ?? 0),
                  ),
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: V2Colors.primary,
                  ),
                ),
                if (summary.fastestBook != null ||
                    summary.slowestBook != null) ...[
                  const SizedBox(height: 10),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (summary.fastestBook != null)
                          Expanded(
                            child: _buildCompactExtreme(
                              label: l10n.year_summary_fastest,
                              title: summary.fastestBook!.title,
                              metric: l10n.year_summary_days_short(
                                summary.fastestBook!.daysToFinish ?? 0,
                              ),
                              onTap:
                                  () => _openBookDetail(
                                    summary.fastestBook!.book,
                                  ),
                            ),
                          ),
                        if (summary.fastestBook != null &&
                            summary.slowestBook != null)
                          const SizedBox(width: 10),
                        if (summary.slowestBook != null)
                          Expanded(
                            child: _buildCompactExtreme(
                              label: l10n.year_summary_slowest,
                              title: summary.slowestBook!.title,
                              metric: l10n.year_summary_days_short(
                                summary.slowestBook!.daysToFinish ?? 0,
                              ),
                              onTap:
                                  () => _openBookDetail(
                                    summary.slowestBook!.book,
                                  ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Streak & Peak time + Habits counters
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: _cardDeco(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (summary.longestStreakDays > 0 ||
                  summary.peakTimeOfDaySlot != null) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (summary.longestStreakDays > 0)
                      _buildPill(
                        '${l10n.year_summary_longest_streak}: ${l10n.year_summary_days_short(summary.longestStreakDays)}',
                      ),
                    if (summary.peakTimeOfDaySlot != null)
                      _buildPill(
                        '${l10n.year_summary_peak_time}: ${_slotLabel(l10n, summary.peakTimeOfDaySlot!)}',
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Expanded(
                    child: _buildMiniCounter(
                      l10n.year_summary_rereads,
                      summary.rereadsCount,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMiniCounter(
                      l10n.year_summary_dnfs,
                      summary.dnfCount,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMiniCounter(
                      l10n.year_summary_tandem,
                      summary.tandemCount,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMiniCounter(
                      l10n.year_summary_club_reads,
                      summary.clubBooksCount,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── Section 4: Book Highlights ─────────────────────────────────────────────
  Widget _buildHighlightsSection(
    AppLocalizations l10n,
    YearSummaryData summary,
    NumberFormat numFmt,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeading(
          l10n.year_summary_highlights_section,
          Icons.auto_awesome_outlined,
        ),
        const SizedBox(height: 10),

        // Shortest & Longest
        if (summary.shortestBook != null || summary.longestBook != null) ...[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (summary.shortestBook != null)
                  Expanded(
                    child: _buildHighlightBookCard(
                      label: l10n.year_summary_shortest,
                      highlight: summary.shortestBook!,
                      metric: l10n.year_summary_pages_short(
                        summary.shortestBook!.pages ?? 0,
                      ),
                    ),
                  ),
                if (summary.shortestBook != null && summary.longestBook != null)
                  const SizedBox(width: 12),
                if (summary.longestBook != null)
                  Expanded(
                    child: _buildHighlightBookCard(
                      label: l10n.year_summary_longest,
                      highlight: summary.longestBook!,
                      metric: l10n.year_summary_pages_short(
                        summary.longestBook!.pages ?? 0,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Highest Rated Cover Shelf
        if (summary.highestRatedBooks.isNotEmpty) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardSubheading(l10n.year_summary_highest_rated),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (
                        int index = 0;
                        index < summary.highestRatedBooks.length;
                        index++
                      ) ...[
                        if (index > 0) const SizedBox(width: 10),
                        Builder(
                          builder: (context) {
                            final item = summary.highestRatedBooks[index];
                            return GestureDetector(
                              onTap: () => _openBookDetail(item.book),
                              child: SizedBox(
                                width: 76,
                                child: Column(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: SizedBox(
                                        width: 76,
                                        height: 112,
                                        child: _buildCoverImage(
                                          item.coverUrl,
                                          item.title,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    if (item.rating != null)
                                      Text(
                                        '${item.rating!.toStringAsFixed(1)} ★',
                                        style: TextStyle(
                                          fontFamily: V2Typography.family,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: V2Colors.rating,
                                        ),
                                      ),
                                    Text(
                                      item.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: V2Typography.family,
                                        fontSize: 10.5,
                                        color: V2Colors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],

        // Publication years: Oldest / Newest + New Releases vs Backlist
        if (summary.oldestPublicationBook != null ||
            summary.newestPublicationBook != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: _cardDeco(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCardSubheading(l10n.year_summary_publication_years),
                const SizedBox(height: 8),
                Text(
                  l10n.year_summary_new_releases_vs_backlist(
                    summary.newReleasesCount,
                    summary.year.toString(),
                    summary.backlistCount,
                  ),
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: V2Colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (summary.oldestPublicationBook != null)
                        Expanded(
                          child: _buildCompactExtreme(
                            label: l10n.year_summary_oldest,
                            title: summary.oldestPublicationBook!.title,
                            metric:
                                '${summary.oldestPublicationBook!.publicationYear}',
                            onTap:
                                () => _openBookDetail(
                                  summary.oldestPublicationBook!.book,
                                ),
                          ),
                        ),
                      if (summary.oldestPublicationBook != null &&
                          summary.newestPublicationBook != null)
                        const SizedBox(width: 10),
                      if (summary.newestPublicationBook != null)
                        Expanded(
                          child: _buildCompactExtreme(
                            label: l10n.year_summary_newest,
                            title: summary.newestPublicationBook!.title,
                            metric:
                                '${summary.newestPublicationBook!.publicationYear}',
                            onTap:
                                () => _openBookDetail(
                                  summary.newestPublicationBook!.book,
                                ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // ── Reusable UI helpers ────────────────────────────────────────────────────
  Widget _buildSectionHeading(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 19, color: V2Colors.primary),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontFamily: V2Typography.family,
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: V2Colors.primary,
            letterSpacing: -0.2,
          ),
        ),
      ],
    );
  }

  Widget _buildCardSubheading(String title) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: V2Typography.family,
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        color: V2Colors.primary,
      ),
    );
  }

  Widget _buildRankedBarCard({
    required String title,
    required List<RankedCount> items,
    void Function(String label)? onItemTap,
  }) {
    final maxCount = items.isNotEmpty ? items.first.count : 1;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: _cardDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardSubheading(title),
          const SizedBox(height: 10),
          ...items.asMap().entries.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final ratio = maxCount > 0 ? item.count / maxCount : 0.0;
            final color =
                idx == 0
                    ? V2Colors.primary
                    : (idx == 1
                        ? V2Colors.secondary
                        : V2Colors.secondary.withValues(alpha: 0.5));
            final row = Row(
              children: [
                SizedBox(
                  width: 96,
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: V2Colors.textPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 8,
                      backgroundColor: V2Colors.divider,
                      valueColor: AlwaysStoppedAnimation(color),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 64,
                  child: Text(
                    '${item.count} (${item.percentage.round()}%)',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: V2Colors.textSecondary,
                    ),
                  ),
                ),
              ],
            );
            return Padding(
              padding: EdgeInsets.only(bottom: idx < items.length - 1 ? 8 : 0),
              child:
                  onItemTap == null
                      ? row
                      : GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => onItemTap(item.label),
                        child: row,
                      ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildChipListCard({
    required String title,
    required List<RankedCount> items,
    void Function(String label)? onItemTap,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: _cardDeco(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardSubheading(title),
          const SizedBox(height: 8),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children:
                items.map((item) {
                  final pill = _buildPill('${item.label} (${item.count})');
                  if (onItemTap == null) return pill;
                  return GestureDetector(
                    onTap: () => onItemTap(item.label),
                    child: pill,
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: V2Colors.chip,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: V2Colors.border),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: V2Typography.family,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: V2Colors.primary,
        ),
      ),
    );
  }

  Widget _buildMiniCounter(String label, int count) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
      decoration: BoxDecoration(
        color: V2Colors.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: V2Colors.borderSoft),
      ),
      child: Column(
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: V2Colors.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: V2Colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactExtreme({
    required String label,
    required String title,
    required String metric,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: V2Colors.surfaceMuted,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: V2Colors.borderSoft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: V2Colors.textMuted,
                  ),
                ),
                Text(
                  metric,
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: V2Colors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: V2Colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightBookCard({
    required String label,
    required BookHighlight highlight,
    required String metric,
  }) {
    return GestureDetector(
      onTap: () => _openBookDetail(highlight.book),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: _cardDeco(),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                width: 44,
                height: 64,
                child: _buildCoverImage(highlight.coverUrl, highlight.title),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: V2Colors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    highlight.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: V2Colors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    metric,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: V2Colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoverImage(String? url, String title) {
    if (url != null && url.isNotEmpty) {
      return Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _buildCoverPlaceholder(title),
      );
    }
    return _buildCoverPlaceholder(title);
  }

  Widget _buildCoverPlaceholder(String title) {
    return Container(
      color: V2Colors.primaryAlt,
      padding: const EdgeInsets.all(4),
      alignment: Alignment.center,
      child: Text(
        title,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: V2Typography.family,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: V2Colors.onPrimary,
        ),
      ),
    );
  }
}
