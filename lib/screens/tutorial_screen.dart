import 'package:flutter/material.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/providers/role_provider.dart';
import 'package:myrandomlibrary/screens/add_book.dart';
import 'package:myrandomlibrary/screens/get_started_screen.dart';
import 'package:provider/provider.dart';

/// Normalizes text for accent- and case-insensitive search (1-to-1 char mapping).
String _normalizeTutorialSearch(String text) {
  const accents = 'ÀÁÂÃÄÅàáâãäåÒÓÔÕÖØòóôõöøÈÉÊËèéêëÇçÌÍÎÏìíîïÙÚÛÜùúûüÿÑñ';
  const withoutAccents =
      'AAAAAAaaaaaaOOOOOOooooooEEEEeeeeCcIIIIiiiiUUUUuuuuyNn';

  final lower = text.toLowerCase();
  final buffer = StringBuffer();
  for (int i = 0; i < lower.length; i++) {
    final ch = lower[i];
    final idx = accents.indexOf(ch);
    buffer.write(idx >= 0 ? withoutAccents[idx] : ch);
  }
  return buffer.toString();
}

/// Deep-link destination returned to [SettingsScreen] when the user taps a
/// "Go there" action inside [TutorialScreen].
class TutorialDeepLink {
  final int? tabIndex;
  final String? settingsSection;

  const TutorialDeepLink({this.tabIndex, this.settingsSection});
}

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _expandedKey;

  static const List<_TutorialSection> _allSections = [
    _TutorialSection(
      key: 'navigation',
      icon: Icons.cottage_outlined,
      deepLink: TutorialDeepLink(tabIndex: 0),
    ),
    _TutorialSection(
      key: 'adding_books',
      icon: Icons.add_circle_outline,
      opensAddBook: true,
    ),
    _TutorialSection(
      key: 'my_books',
      icon: Icons.bookmark_outline,
      deepLink: TutorialDeepLink(tabIndex: 2),
    ),
    _TutorialSection(key: 'book_detail', icon: Icons.menu_book_outlined),
    _TutorialSection(
      key: 'statistics',
      icon: Icons.bar_chart_outlined,
      deepLink: TutorialDeepLink(tabIndex: 1),
    ),
    _TutorialSection(
      key: 'book_competition',
      icon: Icons.emoji_events_outlined,
      deepLink: TutorialDeepLink(tabIndex: 1),
    ),
    _TutorialSection(
      key: 'random',
      icon: Icons.shuffle_outlined,
      deepLink: TutorialDeepLink(tabIndex: 3),
    ),
    _TutorialSection(
      key: 'settings',
      icon: Icons.cloud_outlined,
      deepLink: TutorialDeepLink(settingsSection: 'cloud_sync'),
    ),
    _TutorialSection(
      key: 'import_export',
      icon: Icons.import_export_rounded,
      deepLink: TutorialDeepLink(settingsSection: 'import_export'),
    ),
    _TutorialSection(
      key: 'library_tools',
      icon: Icons.build_outlined,
      adminOnly: true,
      deepLink: TutorialDeepLink(settingsSection: 'library_tools'),
    ),
    _TutorialSection(key: 'dialogs', icon: Icons.chat_bubble_outline),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _replayOnboarding() async {
    final result = await Navigator.of(context).push<OnboardingStartAction>(
      MaterialPageRoute(builder: (_) => const GetStartedScreen(isReplay: true)),
    );
    if (!mounted || result == null || result == OnboardingStartAction.none) {
      return;
    }
    switch (result) {
      case OnboardingStartAction.addBook:
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const AddBookScreen()));
      case OnboardingStartAction.importCsv:
        Navigator.of(
          context,
        ).pop(const TutorialDeepLink(settingsSection: 'import_export'));
      case OnboardingStartAction.restoreBackup:
        Navigator.of(
          context,
        ).pop(const TutorialDeepLink(settingsSection: 'cloud_sync'));
      case OnboardingStartAction.goToLibrary:
        Navigator.of(context).pop(const TutorialDeepLink(tabIndex: 0));
      case OnboardingStartAction.none:
        break;
    }
  }

  void _handleSectionAction(_TutorialSection section) {
    if (section.opensAddBook) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const AddBookScreen()));
      return;
    }
    if (section.deepLink != null) {
      Navigator.of(context).pop(section.deepLink);
    }
  }

  String _getTitle(AppLocalizations l10n, String key) {
    switch (key) {
      case 'navigation':
        return l10n.tutorial_section_navigation;
      case 'adding_books':
        return l10n.tutorial_section_adding_books;
      case 'book_detail':
        return l10n.tutorial_section_book_detail;
      case 'my_books':
        return l10n.tutorial_section_my_books;
      case 'statistics':
        return l10n.tutorial_section_statistics;
      case 'book_competition':
        return l10n.tutorial_section_book_competition;
      case 'random':
        return l10n.tutorial_section_random;
      case 'settings':
        return l10n.tutorial_section_settings;
      case 'import_export':
        return l10n.tutorial_section_import_export;
      case 'library_tools':
        return l10n.tutorial_section_library_tools;
      case 'dialogs':
        return l10n.tutorial_section_dialogs;
      default:
        return key;
    }
  }

  List<String> _getBullets(
    AppLocalizations l10n,
    String key, {
    required bool isAdmin,
  }) {
    final raw = switch (key) {
      'navigation' => l10n.tutorial_desc_navigation,
      'adding_books' => l10n.tutorial_desc_adding_books,
      'book_detail' => l10n.tutorial_desc_book_detail,
      'my_books' => l10n.tutorial_desc_my_books,
      'statistics' => l10n.tutorial_desc_statistics,
      'book_competition' => l10n.tutorial_desc_book_competition,
      'random' => l10n.tutorial_desc_random,
      'settings' => l10n.tutorial_desc_settings,
      'import_export' => l10n.tutorial_desc_import_export,
      'library_tools' => l10n.tutorial_desc_library_tools,
      'dialogs' => l10n.tutorial_desc_dialogs,
      _ => '',
    };
    final lines =
        raw
            .split('\n')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
    if (key == 'random' && !isAdmin && lines.length > 2) {
      return lines.sublist(0, 2);
    }
    return lines;
  }

  String? _getActionLabel(AppLocalizations l10n, String key) {
    switch (key) {
      case 'navigation':
        return l10n.tutorial_go_home;
      case 'adding_books':
        return l10n.tutorial_go_add_book;
      case 'my_books':
        return l10n.tutorial_go_my_books;
      case 'statistics':
      case 'book_competition':
        return l10n.tutorial_go_statistics;
      case 'random':
        return l10n.tutorial_go_random;
      case 'settings':
        return l10n.tutorial_go_cloud_sync;
      case 'import_export':
        return l10n.tutorial_go_import_export;
      case 'library_tools':
        return l10n.tutorial_go_library_tools;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    bool isAdmin = false;
    try {
      isAdmin = context.watch<RoleProvider>().isAdmin;
    } catch (_) {
      isAdmin = false;
    }

    final trimmedQuery = _query.trim();
    final normalizedQuery = _normalizeTutorialSearch(trimmedQuery);
    final isSearching = normalizedQuery.isNotEmpty;

    final visibleSections =
        _allSections.where((section) {
          if (section.adminOnly && !isAdmin) return false;
          if (!isSearching) return true;
          final title = _normalizeTutorialSearch(_getTitle(l10n, section.key));
          if (title.contains(normalizedQuery)) return true;
          final bullets = _getBullets(l10n, section.key, isAdmin: isAdmin);
          return bullets.any(
            (b) => _normalizeTutorialSearch(b).contains(normalizedQuery),
          );
        }).toList();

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
          l10n.tutorial_title,
          style: TextStyle(
            fontFamily: V2Typography.family,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: V2Colors.primary,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: V2Colors.border.withValues(alpha: 0.5),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 48),
        children: [
          _buildSearchBar(l10n),
          const SizedBox(height: 12),
          if (!isSearching) ...[
            _buildReplayCard(l10n),
            const SizedBox(height: 14),
          ] else ...[
            Padding(
              padding: const EdgeInsets.only(left: 2, bottom: 10),
              child: Text(
                l10n.tutorial_matching_topics(visibleSections.length),
                style: TextStyle(
                  fontFamily: V2Typography.family,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: V2Colors.textMuted,
                ),
              ),
            ),
          ],
          if (visibleSections.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                children: [
                  Icon(
                    Icons.search_off_rounded,
                    size: 40,
                    color: V2Colors.textMuted,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.tutorial_no_matches(trimmedQuery),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: V2Typography.family,
                      fontSize: 14,
                      color: V2Colors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          else
            for (int i = 0; i < visibleSections.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              _TutorialSectionCard(
                section: visibleSections[i],
                title: _getTitle(l10n, visibleSections[i].key),
                bullets: _getBullets(
                  l10n,
                  visibleSections[i].key,
                  isAdmin: isAdmin,
                ),
                actionLabel: _getActionLabel(l10n, visibleSections[i].key),
                highlightQuery: normalizedQuery,
                isExpanded:
                    isSearching || _expandedKey == visibleSections[i].key,
                onToggle: () {
                  if (isSearching) return;
                  setState(() {
                    _expandedKey =
                        _expandedKey == visibleSections[i].key
                            ? null
                            : visibleSections[i].key;
                  });
                },
                onAction: () => _handleSectionAction(visibleSections[i]),
              ),
            ],
        ],
      ),
    );
  }

  Widget _buildSearchBar(AppLocalizations l10n) {
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _query = value),
      style: TextStyle(
        fontFamily: V2Typography.family,
        fontSize: 14,
        color: V2Colors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: l10n.tutorial_search_hint,
        hintStyle: TextStyle(
          fontFamily: V2Typography.family,
          fontSize: 13.5,
          color: V2Colors.textMuted,
        ),
        prefixIcon: Icon(
          Icons.search_rounded,
          color: _query.isNotEmpty ? V2Colors.primary : V2Colors.textMuted,
          size: 20,
        ),
        suffixIcon:
            _query.isNotEmpty
                ? IconButton(
                  icon: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: V2Colors.textMuted,
                  ),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                )
                : null,
        filled: true,
        fillColor: V2Colors.searchBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: V2Colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: V2Colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: V2Colors.primary, width: 1.4),
        ),
      ),
    );
  }

  Widget _buildReplayCard(AppLocalizations l10n) {
    return Material(
      color: V2Colors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: _replayOnboarding,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: V2Colors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: V2Colors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.replay_rounded,
                  color: V2Colors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.tutorial_replay_title,
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.tutorial_replay_subtitle,
                      style: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 12,
                        color: V2Colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: V2Colors.textMuted,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TutorialSection {
  final String key;
  final IconData icon;
  final bool adminOnly;
  final bool opensAddBook;
  final TutorialDeepLink? deepLink;

  const _TutorialSection({
    required this.key,
    required this.icon,
    this.adminOnly = false,
    this.opensAddBook = false,
    this.deepLink,
  });
}

class _TutorialSectionCard extends StatelessWidget {
  final _TutorialSection section;
  final String title;
  final List<String> bullets;
  final String? actionLabel;
  final String highlightQuery;
  final bool isExpanded;
  final VoidCallback onToggle;
  final VoidCallback onAction;

  const _TutorialSectionCard({
    required this.section,
    required this.title,
    required this.bullets,
    required this.actionLabel,
    required this.highlightQuery,
    required this.isExpanded,
    required this.onToggle,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: V2Colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              isExpanded
                  ? V2Colors.border
                  : V2Colors.borderStrong.withValues(alpha: 0.1),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: V2Colors.primary.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      section.icon,
                      color: V2Colors.primary,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildHighlightedText(
                      title,
                      baseStyle: TextStyle(
                        fontFamily: V2Typography.family,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: V2Colors.textPrimary,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: isExpanded ? V2Colors.primary : V2Colors.textMuted,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final bullet in bullets) ...[
                    _buildBulletRow(bullet),
                    const SizedBox(height: 8),
                  ],
                  if (actionLabel != null) ...[
                    const SizedBox(height: 4),
                    TextButton.icon(
                      onPressed: onAction,
                      icon: Icon(
                        Icons.arrow_forward_rounded,
                        size: 15,
                        color: V2Colors.primary,
                      ),
                      iconAlignment: IconAlignment.end,
                      label: Text(
                        actionLabel!,
                        style: TextStyle(
                          fontFamily: V2Typography.family,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: V2Colors.primary,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: V2Colors.chip,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBulletRow(String text) {
    final colonIndex = text.indexOf(':');
    final hasLeadIn = colonIndex > 0 && colonIndex <= 38;
    final bodyStyle = TextStyle(
      fontFamily: V2Typography.family,
      fontSize: 13.5,
      color: V2Colors.textSecondary,
      height: 1.42,
    );
    final leadStyle = bodyStyle.copyWith(
      fontWeight: FontWeight.w700,
      color: V2Colors.textPrimary,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 7, right: 9),
          child: Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: V2Colors.secondary,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Expanded(
          child:
              hasLeadIn
                  ? Text.rich(
                    TextSpan(
                      children: [
                        ..._highlightSpans(
                          text.substring(0, colonIndex + 1),
                          leadStyle,
                        ),
                        ..._highlightSpans(
                          text.substring(colonIndex + 1),
                          bodyStyle,
                        ),
                      ],
                    ),
                  )
                  : _buildHighlightedText(text, baseStyle: bodyStyle),
        ),
      ],
    );
  }

  Widget _buildHighlightedText(String text, {required TextStyle baseStyle}) {
    if (highlightQuery.isEmpty) {
      return Text(text, style: baseStyle);
    }
    return Text.rich(TextSpan(children: _highlightSpans(text, baseStyle)));
  }

  List<TextSpan> _highlightSpans(String text, TextStyle baseStyle) {
    if (highlightQuery.isEmpty) {
      return [TextSpan(text: text, style: baseStyle)];
    }
    final normalizedText = _normalizeTutorialSearch(text);
    final spans = <TextSpan>[];
    int start = 0;
    while (true) {
      final index = normalizedText.indexOf(highlightQuery, start);
      if (index < 0) {
        if (start < text.length) {
          spans.add(TextSpan(text: text.substring(start), style: baseStyle));
        }
        break;
      }
      if (index > start) {
        spans.add(
          TextSpan(text: text.substring(start, index), style: baseStyle),
        );
      }
      final end = (index + highlightQuery.length).clamp(index, text.length);
      spans.add(
        TextSpan(
          text: text.substring(index, end),
          style: baseStyle.copyWith(
            backgroundColor: V2Colors.rating.withValues(alpha: 0.25),
            color: V2Colors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
      start = end;
    }
    return spans;
  }
}
