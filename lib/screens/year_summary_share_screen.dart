import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/helpers/year_summary_calculator.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';

/// Preview of a year's reading summary rendered as a shareable PNG card.
class YearSummaryShareScreen extends StatefulWidget {
  final YearSummaryData summary;

  const YearSummaryShareScreen({super.key, required this.summary});

  @override
  State<YearSummaryShareScreen> createState() => _YearSummaryShareScreenState();
}

class _YearSummaryShareScreenState extends State<YearSummaryShareScreen> {
  final _cardKey = GlobalKey();
  bool _ready = false;
  bool _sharing = false;
  bool _precacheStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_precacheStarted) {
      _precacheStarted = true;
      _precacheCovers();
    }
  }

  Future<void> _precacheCovers() async {
    final urls =
        <String?>[
          ...widget.summary.highestRatedBooks.take(4).map((b) => b.coverUrl),
          widget.summary.shortestBook?.coverUrl,
          widget.summary.longestBook?.coverUrl,
        ].whereType<String>().where((u) => u.isNotEmpty).toSet();

    await Future.wait(
      urls.map(
        (u) => precacheImage(
          NetworkImage(u),
          context,
          onError: (_, __) {},
        ).timeout(const Duration(seconds: 10), onTimeout: () {}),
      ),
    );
    if (mounted) setState(() => _ready = true);
  }

  Future<void> _share(Rect origin) async {
    final shareText = AppLocalizations.of(
      context,
    )!.year_summary_share_header(widget.summary.year.toString());
    setState(() => _sharing = true);
    try {
      final boundary =
          _cardKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();

      final fileName = 'year_summary_${widget.summary.year}.png';
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              data!.buffer.asUint8List(),
              mimeType: 'image/png',
              name: fileName,
            ),
          ],
          fileNameOverrides: [fileName],
          text: shareText,
          sharePositionOrigin: origin,
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          l10n.year_summary_share,
          style: TextStyle(
            fontFamily: V2Typography.family,
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: V2Colors.primary,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: V2Colors.border),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: RepaintBoundary(
              key: _cardKey,
              child: YearSummaryShareCard(summary: widget.summary),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Builder(
            builder:
                (buttonContext) => FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: V2Colors.primary,
                    foregroundColor: V2Colors.onPrimary,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed:
                      !_ready || _sharing
                          ? null
                          : () {
                            final box =
                                buttonContext.findRenderObject() as RenderBox;
                            _share(box.localToGlobal(Offset.zero) & box.size);
                          },
                  icon:
                      _ready && !_sharing
                          ? const Icon(Icons.share)
                          : SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: V2Colors.onPrimary,
                            ),
                          ),
                  label: Text(
                    _ready
                        ? l10n.year_summary_share_image
                        : l10n.year_summary_share_preparing,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}

/// Self-contained recap card rendered at a fixed logical width for crisp PNG export.
class YearSummaryShareCard extends StatelessWidget {
  final YearSummaryData summary;
  static const double width = 360;

  const YearSummaryShareCard({super.key, required this.summary});

  String _formatNumber(int n) => NumberFormat.decimalPattern().format(n);

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final mins = (seconds % 3600) ~/ 60;
    if (hours > 0 && mins > 0) return '${hours}h ${mins}m';
    if (hours > 0) return '${hours}h';
    if (mins > 0) return '${mins}m';
    return '—';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final numFmt = NumberFormat.decimalPattern();
    final primary = V2Colors.primary;
    final secondary = V2Colors.secondary;
    final bg = V2Colors.background;
    final surface = V2Colors.surface;
    final border = V2Colors.border;
    final textSec = V2Colors.textSecondary;

    final maxMonthCount = summary.booksPerMonth.values.fold<int>(
      0,
      (a, b) => a > b ? a : b,
    );
    final locale = Localizations.localeOf(context).toString();
    final monthInitials = List.generate(
      12,
      (i) =>
          DateFormat.MMM(
            locale,
          ).format(DateTime(2024, i + 1, 1)).substring(0, 1).toUpperCase(),
    );

    final topCovers = summary.highestRatedBooks.take(4).toList();

    return Container(
      width: width,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [primary, V2Colors.primaryAlt],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.year_summary_share_header(summary.year.toString()),
                  style: TextStyle(
                    fontFamily: V2Typography.family,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: V2Colors.onPrimary,
                    letterSpacing: -0.3,
                  ),
                ),
                if (summary.yearlyWinner != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        size: 14,
                        color: V2Colors.onPrimary.withValues(alpha: 0.9),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          summary.yearlyWinner!.bookName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: V2Typography.family,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: V2Colors.onPrimary.withValues(alpha: 0.9),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 2x2 Headline Grid
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ShareStatTile(
                    label: l10n.year_summary_books_read,
                    value: _formatNumber(summary.booksRead),
                    sub:
                        '${_formatNumber(summary.totalPages)} ${l10n.pages.toLowerCase()}',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _ShareStatTile(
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
          const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ShareStatTile(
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
                const SizedBox(width: 10),
                Expanded(
                  child: _ShareStatTile(
                    label: l10n.year_summary_reading_time,
                    value:
                        summary.totalReadingSeconds > 0
                            ? _formatDuration(summary.totalReadingSeconds)
                            : '${summary.daysReadCount}d',
                    sub:
                        summary.longestStreakDays > 0
                            ? l10n.year_summary_days_streak(
                              summary.daysReadCount,
                              summary.longestStreakDays,
                            )
                            : l10n.year_summary_days_read(
                              summary.daysReadCount,
                            ),
                  ),
                ),
              ],
            ),
          ),

          // Top Genres
          if (summary.topGenres.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: V2Colors.borderSoft),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.year_summary_top_genres,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...summary.topGenres.take(3).toList().asMap().entries.map((
                    entry,
                  ) {
                    final idx = entry.key;
                    final g = entry.value;
                    final maxCount = summary.topGenres.first.count;
                    final ratio = maxCount > 0 ? g.count / maxCount : 0.0;
                    final barColor =
                        idx == 0
                            ? primary
                            : (idx == 1
                                ? secondary
                                : secondary.withValues(alpha: 0.5));
                    return Padding(
                      padding: EdgeInsets.only(bottom: idx < 2 ? 6 : 0),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 82,
                            child: Text(
                              g.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: V2Typography.family,
                                fontSize: 11,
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
                                minHeight: 7,
                                backgroundColor: V2Colors.divider,
                                valueColor: AlwaysStoppedAnimation(barColor),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${g.count} (${g.percentage.round()}%)',
                            style: TextStyle(
                              fontFamily: V2Typography.family,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: textSec,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],

          // Quick Taste Pills (Language, Format, Top Author)
          if (summary.languageCounts.isNotEmpty ||
              summary.formatCounts.isNotEmpty ||
              summary.topAuthors.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                if (summary.languageCounts.isNotEmpty)
                  _SharePill(
                    '${summary.languageCounts.first.label} (${summary.languageCounts.first.percentage.round()}%)',
                  ),
                if (summary.formatCounts.isNotEmpty)
                  _SharePill(
                    '${summary.formatCounts.first.label} (${summary.formatCounts.first.percentage.round()}%)',
                  ),
                if (summary.topAuthors.isNotEmpty)
                  _SharePill(
                    '${summary.topAuthors.first.author} (${summary.topAuthors.first.count})',
                  ),
              ],
            ),
          ],

          // Mini 12-month bar chart
          if (maxMonthCount > 0) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: V2Colors.borderSoft),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.year_summary_books_per_month,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 48,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(12, (i) {
                        final m = i + 1;
                        final count = summary.booksPerMonth[m] ?? 0;
                        final isPeak = count == maxMonthCount && count > 0;
                        final h =
                            maxMonthCount > 0
                                ? (count / maxMonthCount) * 32
                                : 0.0;
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  height: count > 0 ? h.clamp(4.0, 32.0) : 2,
                                  decoration: BoxDecoration(
                                    color:
                                        count == 0
                                            ? V2Colors.divider
                                            : (isPeak
                                                ? primary
                                                : secondary.withValues(
                                                  alpha: 0.55,
                                                )),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(3),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  monthInitials[i],
                                  style: TextStyle(
                                    fontFamily: V2Typography.family,
                                    fontSize: 9,
                                    fontWeight:
                                        isPeak
                                            ? FontWeight.w800
                                            : FontWeight.w500,
                                    color: isPeak ? primary : textSec,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Top Rated Covers Strip
          if (topCovers.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:
                  topCovers.map((b) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: AspectRatio(
                                aspectRatio: 2 / 3,
                                child:
                                    b.coverUrl != null && b.coverUrl!.isNotEmpty
                                        ? Image.network(
                                          b.coverUrl!,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (_, __, ___) => _CoverFallback(
                                                title: b.title,
                                              ),
                                        )
                                        : _CoverFallback(title: b.title),
                              ),
                            ),
                            if (b.rating != null) ...[
                              const SizedBox(height: 3),
                              Text(
                                '${b.rating!.toStringAsFixed(1)} ★',
                                style: TextStyle(
                                  fontFamily: V2Typography.family,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: V2Colors.rating,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ],

          // Footer branding
          const SizedBox(height: 14),
          Center(
            child: Text(
              l10n.app_title,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: V2Colors.textMuted,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ShareStatTile extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final Color? valueColor;

  const _ShareStatTile({
    required this.label,
    required this.value,
    required this.sub,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: V2Colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: V2Colors.borderSoft),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: V2Colors.textSecondary,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontFamily: V2Typography.family,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: valueColor ?? V2Colors.primary,
            ),
          ),
          if (sub.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              sub,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: V2Typography.family,
                fontSize: 9.5,
                color: V2Colors.textMuted,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SharePill extends StatelessWidget {
  final String text;
  const _SharePill(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: V2Colors.chip,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: V2Colors.border),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: V2Typography.family,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: V2Colors.primary,
        ),
      ),
    );
  }
}

class _CoverFallback extends StatelessWidget {
  final String title;
  const _CoverFallback({required this.title});

  @override
  Widget build(BuildContext context) {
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
          fontSize: 8.5,
          fontWeight: FontWeight.w700,
          color: V2Colors.onPrimary,
        ),
      ),
    );
  }
}
