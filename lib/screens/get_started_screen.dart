import 'package:flutter/material.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/providers/theme_provider.dart';
import 'package:myrandomlibrary/screens/new_ui/new_navigation_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Action chosen on the final onboarding slide.
enum OnboardingStartAction {
  none,
  addBook,
  importCsv,
  restoreBackup,
  goToLibrary,
}

class GetStartedScreen extends StatefulWidget {
  final bool isReplay;

  const GetStartedScreen({super.key, this.isReplay = false});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const int _pageCount = 4;
  static const String _onboardingKey = 'has_seen_onboarding';

  Future<void> _completeOnboarding([
    OnboardingStartAction action = OnboardingStartAction.none,
  ]) async {
    if (!widget.isReplay) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_onboardingKey, true);
    }
    if (!mounted) return;
    if (widget.isReplay) {
      Navigator.of(context).pop(action);
      return;
    }

    int initialIndex = 0;
    String? initialSettingsSection;
    bool openAddBookOnLaunch = false;
    switch (action) {
      case OnboardingStartAction.addBook:
        openAddBookOnLaunch = true;
      case OnboardingStartAction.importCsv:
        initialIndex = 4;
        initialSettingsSection = 'import_export';
      case OnboardingStartAction.restoreBackup:
        initialIndex = 4;
        initialSettingsSection = 'cloud_sync';
      case OnboardingStartAction.goToLibrary:
      case OnboardingStartAction.none:
        break;
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder:
            (_) => NewNavigationScreen(
              initialIndex: initialIndex,
              initialSettingsSection: initialSettingsSection,
              openAddBookOnLaunch: openAddBookOnLaunch,
            ),
      ),
    );
  }

  Future<void> _goToPage(int page) async {
    await _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLastPage = _currentPage == _pageCount - 1;

    return Theme(
      data: Theme.of(context).copyWith(
        textTheme: Theme.of(
          context,
        ).textTheme.apply(fontFamily: V2Typography.family),
      ),
      child: Scaffold(
        backgroundColor: V2Colors.background,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final horizontalPadding =
                  constraints.maxWidth >= 600 ? 48.0 : 20.0;
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      16,
                      horizontalPadding,
                      8,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: V2Colors.primary,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.auto_stories_rounded,
                            color: V2Colors.onPrimary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.app_title,
                            style: TextStyle(
                              fontFamily: V2Typography.family,
                              color: V2Colors.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                          ),
                        ),
                        if (!isLastPage)
                          TextButton(
                            onPressed: () => _completeOnboarding(),
                            style: TextButton.styleFrom(
                              foregroundColor: V2Colors.textMuted,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                            ),
                            child: Text(
                              l10n.onboarding_skip,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        else
                          Text(
                            '${_currentPage + 1}/$_pageCount',
                            style: TextStyle(
                              color: V2Colors.textMuted,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged:
                          (index) => setState(() => _currentPage = index),
                      children: [
                        _buildFeatureSlide(
                          horizontalPadding: horizontalPadding,
                          visual: _buildSlide1Visual(l10n),
                          title: l10n.onboarding_slide1_title,
                          description: l10n.onboarding_slide1_desc,
                        ),
                        _buildFeatureSlide(
                          horizontalPadding: horizontalPadding,
                          visual: _buildSlide2Visual(l10n),
                          title: l10n.onboarding_slide2_title,
                          description: l10n.onboarding_slide2_desc,
                        ),
                        _buildFeatureSlide(
                          horizontalPadding: horizontalPadding,
                          visual: _buildSlide3Visual(l10n),
                          title: l10n.onboarding_slide3_title,
                          description: l10n.onboarding_slide3_desc,
                        ),
                        _buildFinalSlide(
                          context,
                          l10n,
                          horizontalPadding: horizontalPadding,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      12,
                      horizontalPadding,
                      22,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_pageCount, (index) {
                            final isActive = index == _currentPage;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: isActive ? 26 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color:
                                    isActive
                                        ? V2Colors.primary
                                        : V2Colors.border,
                                borderRadius: BorderRadius.circular(99),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 18),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 520),
                          child: Row(
                            children: [
                              if (_currentPage > 0) ...[
                                OutlinedButton(
                                  onPressed: () => _goToPage(_currentPage - 1),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(84, 52),
                                    foregroundColor: V2Colors.textPrimary,
                                    backgroundColor: V2Colors.surface,
                                    side: BorderSide(color: V2Colors.border),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  child: Text(l10n.onboarding_back),
                                ),
                                const SizedBox(width: 10),
                              ],
                              Expanded(
                                child: FilledButton.icon(
                                  onPressed:
                                      isLastPage
                                          ? () => _completeOnboarding()
                                          : () => _goToPage(_currentPage + 1),
                                  icon: Icon(
                                    isLastPage
                                        ? Icons.check_rounded
                                        : Icons.arrow_forward_rounded,
                                    size: 19,
                                  ),
                                  iconAlignment: IconAlignment.end,
                                  label: Text(
                                    isLastPage ? l10n.get_started : l10n.next,
                                  ),
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size(
                                      double.infinity,
                                      52,
                                    ),
                                    backgroundColor: V2Colors.primary,
                                    foregroundColor: V2Colors.onPrimary,
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    elevation: 0,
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
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureSlide({
    required double horizontalPadding,
    required Widget visual,
    required String title,
    required String description,
  }) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 8,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: V2Colors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: V2Colors.border),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0F000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: visual,
              ),
              const SizedBox(height: 24),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: V2Colors.textPrimary,
                  letterSpacing: -0.5,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 14,
                  color: V2Colors.textSecondary,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlide1Visual(AppLocalizations l10n) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: V2Colors.chip,
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.qr_code_scanner_rounded,
                size: 14,
                color: V2Colors.primary,
              ),
              const SizedBox(width: 6),
              Text(
                l10n.onboarding_slide1_badge,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: V2Colors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: V2Colors.surfaceMuted,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: V2Colors.secondary.withValues(alpha: 0.6),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Icon(Icons.view_week_rounded, size: 24, color: V2Colors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '978-0-7653-2635-5',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.onboarding_slide1_scan_sub,
                      style: TextStyle(fontSize: 11, color: V2Colors.textMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: V2Colors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: V2Colors.borderSoft),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 68,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [V2Colors.primary, V2Colors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.auto_stories,
                      size: 14,
                      color: V2Colors.onPrimary,
                    ),
                    Text(
                      '1007p',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'The Way of Kings',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Brandon Sanderson · #1',
                      style: TextStyle(fontSize: 12, color: V2Colors.textMuted),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _miniTag(l10n.genre, accent: true),
                        _miniTag(l10n.format),
                        _miniTag(l10n.saga),
                      ],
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

  Widget _miniTag(String text, {bool accent = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color:
            accent ? V2Colors.primary.withValues(alpha: 0.12) : V2Colors.chip,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          color: accent ? V2Colors.primary : V2Colors.chipText,
        ),
      ),
    );
  }

  Widget _buildSlide2Visual(AppLocalizations l10n) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: V2Colors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: V2Colors.borderSoft),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 62,
                decoration: BoxDecoration(
                  color: V2Colors.primaryAlt,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(
                  Icons.menu_book_rounded,
                  color: V2Colors.onPrimary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dune',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '280 / 412 · 68%',
                      style: TextStyle(fontSize: 12, color: V2Colors.textMuted),
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: 0.68,
                        minHeight: 7,
                        backgroundColor: V2Colors.divider,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          V2Colors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: V2Colors.surfaceTimer,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: V2Colors.borderSoft),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.onboarding_slide2_timer_label,
                      style: TextStyle(fontSize: 11, color: V2Colors.textMuted),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '00:24:18',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: V2Colors.primary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: V2Colors.primary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Icon(
                  Icons.pause_rounded,
                  size: 16,
                  color: V2Colors.onPrimary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: V2Colors.successBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: V2Colors.successBorder),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 16,
                      color: V2Colors.success,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        l10n.onboarding_slide2_logged,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: V2Colors.success,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                flex: 0,
                child: Text(
                  l10n.onboarding_slide2_streak,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: V2Colors.success,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSlide3Visual(AppLocalizations l10n) {
    final tiles = [
      (
        Icons.bookmark_outline_rounded,
        l10n.onboarding_slide3_tbr_title,
        l10n.onboarding_slide3_tbr_sub,
      ),
      (
        Icons.grid_view_rounded,
        l10n.onboarding_slide3_lists_title,
        l10n.onboarding_slide3_lists_sub,
      ),
      (
        Icons.shuffle_rounded,
        l10n.onboarding_slide3_random_title,
        l10n.onboarding_slide3_random_sub,
      ),
      (
        Icons.bar_chart_rounded,
        l10n.onboarding_slide3_summary_title,
        l10n.onboarding_slide3_summary_sub,
      ),
    ];

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _bentoTile(tiles[0].$1, tiles[0].$2, tiles[0].$3)),
            const SizedBox(width: 10),
            Expanded(child: _bentoTile(tiles[1].$1, tiles[1].$2, tiles[1].$3)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _bentoTile(tiles[2].$1, tiles[2].$2, tiles[2].$3)),
            const SizedBox(width: 10),
            Expanded(child: _bentoTile(tiles[3].$1, tiles[3].$2, tiles[3].$3)),
          ],
        ),
      ],
    );
  }

  Widget _bentoTile(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: V2Colors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: V2Colors.borderSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: V2Colors.chip,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: V2Colors.primary),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: V2Colors.textPrimary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: V2Colors.textMuted,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinalSlide(
    BuildContext context,
    AppLocalizations l10n, {
    required double horizontalPadding,
  }) {
    ThemeProvider? themeProvider;
    try {
      themeProvider = context.watch<ThemeProvider>();
    } catch (_) {
      themeProvider = null;
    }
    final activeMode = themeProvider?.themeMode ?? AppThemeMode.system;

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 8,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: V2Colors.surface,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: V2Colors.border),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0F000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (themeProvider != null) ...[
                      Text(
                        l10n.onboarding_slide4_theme_label.toUpperCase(),
                        style: V2Typography.overline,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: V2Colors.surfaceMuted,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: V2Colors.borderSoft),
                        ),
                        child: Row(
                          children: [
                            _themeModeChip(
                              label: l10n.theme_light,
                              selected: activeMode == AppThemeMode.light,
                              onTap:
                                  () => themeProvider!.setThemeMode(
                                    AppThemeMode.light,
                                  ),
                            ),
                            _themeModeChip(
                              label: l10n.theme_dark,
                              selected: activeMode == AppThemeMode.dark,
                              onTap:
                                  () => themeProvider!.setThemeMode(
                                    AppThemeMode.dark,
                                  ),
                            ),
                            _themeModeChip(
                              label: l10n.theme_system,
                              selected: activeMode == AppThemeMode.system,
                              onTap:
                                  () => themeProvider!.setThemeMode(
                                    AppThemeMode.system,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                    Text(
                      l10n.onboarding_slide4_begin_label.toUpperCase(),
                      style: V2Typography.overline,
                    ),
                    const SizedBox(height: 10),
                    _actionOptionCard(
                      icon: Icons.add_rounded,
                      title: l10n.onboarding_action_add_title,
                      subtitle: l10n.onboarding_action_add_sub,
                      primary: true,
                      onTap:
                          () => _completeOnboarding(
                            OnboardingStartAction.addBook,
                          ),
                    ),
                    const SizedBox(height: 10),
                    _actionOptionCard(
                      icon: Icons.file_download_outlined,
                      title: l10n.onboarding_action_import_title,
                      subtitle: l10n.onboarding_action_import_sub,
                      onTap:
                          () => _completeOnboarding(
                            OnboardingStartAction.importCsv,
                          ),
                    ),
                    const SizedBox(height: 10),
                    _actionOptionCard(
                      icon: Icons.cloud_outlined,
                      title: l10n.onboarding_action_backup_title,
                      subtitle: l10n.onboarding_action_backup_sub,
                      onTap:
                          () => _completeOnboarding(
                            OnboardingStartAction.restoreBackup,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed:
                    () =>
                        _completeOnboarding(OnboardingStartAction.goToLibrary),
                style: TextButton.styleFrom(
                  foregroundColor: V2Colors.textMuted,
                ),
                child: Text(
                  '${l10n.onboarding_go_to_library} →',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _themeModeChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(9),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: selected ? V2Colors.surface : Colors.transparent,
                borderRadius: BorderRadius.circular(9),
                boxShadow:
                    selected
                        ? const [
                          BoxShadow(
                            color: Color(0x14000000),
                            blurRadius: 4,
                            offset: Offset(0, 1),
                          ),
                        ]
                        : null,
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  color: selected ? V2Colors.primary : V2Colors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _actionOptionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool primary = false,
  }) {
    final bg = primary ? V2Colors.primary : V2Colors.background;
    final fg = primary ? V2Colors.onPrimary : V2Colors.textPrimary;
    final subFg =
        primary
            ? V2Colors.onPrimary.withValues(alpha: 0.85)
            : V2Colors.textMuted;
    final iconBg =
        primary ? V2Colors.onPrimary.withValues(alpha: 0.18) : V2Colors.chip;
    final iconFg = primary ? V2Colors.onPrimary : V2Colors.primary;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: primary ? V2Colors.primary : V2Colors.borderSoft,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: iconFg),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: subFg),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, size: 20, color: subFg),
            ],
          ),
        ),
      ),
    );
  }
}
