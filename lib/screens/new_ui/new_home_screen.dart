import 'package:flutter/material.dart';
import 'package:myrandomlibrary/config/v2_design_system.dart';
import 'package:myrandomlibrary/db/database_helper.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/model/book.dart';

import 'package:myrandomlibrary/providers/book_provider.dart';
import 'package:myrandomlibrary/providers/role_provider.dart';
import 'package:myrandomlibrary/repositories/book_repository.dart';
import 'package:myrandomlibrary/screens/add_book.dart';
import 'package:myrandomlibrary/utils/format_saga_helper.dart';
import 'package:myrandomlibrary/utils/status_helper.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myrandomlibrary/widgets/book_card_v2.dart';
import 'package:myrandomlibrary/widgets/contextual_hint_banner.dart';
import 'package:myrandomlibrary/widgets/shimmer_loading.dart';

// ── Figma design tokens ────────────────────────────────────────────────────────
Color get _kPrimary => V2Colors.primary;
Color get _kBg => V2Colors.background;
Color get _kBorder => V2Colors.borderNeutral;
Color get _kDivider => V2Colors.divider;
Color get _kText => V2Colors.textSubtle;
Color get _kInactiveText => V2Colors.textSecondary;
Color get _kFabSmall => V2Colors.control;
Color get _kChipBg => V2Colors.chip.withValues(alpha: .5);
Color get _kChipBorder => V2Colors.border.withValues(alpha: .5);
Color get _kChipSelected => V2Colors.chipSelected;

class NewHomeScreen extends StatefulWidget {
  final void Function(VoidCallback)? onRegisterClearSearch;

  const NewHomeScreen({super.key, this.onRegisterClearSearch});

  @override
  State<NewHomeScreen> createState() => _NewHomeScreenState();
}

class _NewHomeScreenState extends State<NewHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedSearchButtonIndex = 0;

  List<Map<String, dynamic>> _formatList = [];
  List<Map<String, dynamic>> _languageList = [];
  List<Map<String, dynamic>> _genreList = [];
  List<Map<String, dynamic>> _tropeList = [];
  List<Map<String, dynamic>> _placeList = [];
  List<Map<String, dynamic>> _statusList = [];
  List<Map<String, dynamic>> _editorialList = [];
  List<Map<String, dynamic>> _sagaList = [];
  List<Map<String, dynamic>> _sagaUniverseList = [];
  List<Map<String, dynamic>> _formatSagaList = [];

  String? _selectedFormat,
      _selectedLanguage,
      _selectedGenre,
      _selectedTrope,
      _selectedPlace,
      _selectedStatus,
      _selectedTitle,
      _selectedIsbnAsin,
      _selectedAuthor,
      _selectedEditorial,
      _selectedSaga,
      _selectedSagaUniverse,
      _selectedFormatSaga,
      _selectedPagesEmpty,
      _selectedIsBundle,
      _selectedIsTandem,
      _selectedSagaFormatWithoutSaga,
      _selectedSagaFormatWithoutNSaga,
      _selectedSagaWithoutFormatSaga,
      _selectedPublicationYearEmpty,
      _selectedRating,
      _selectedPrice;

  static const Set<String> _advancedFilterKeys = {
    'title',
    'isbn',
    'author',
    'genre',
    'trope',
    'editorial',
    'saga',
    'saga_universe',
    'saga_format_without_saga',
    'saga_format_without_nsaga',
    'saga_without_format_saga',
    'publication_year_empty',
  };

  Set<String> _enabledFilters = {};
  Set<String> _enabledCardFields = {
    'title',
    'author',
    'saga',
    'format',
    'language',
  };

  void clearSearch() {
    if (_searchController.text.isNotEmpty) {
      setState(() => _searchController.clear());
      Provider.of<BookProvider?>(
        context,
        listen: false,
      )?.searchBooks('', searchIndex: _selectedSearchButtonIndex);
    }
  }

  @override
  void initState() {
    super.initState();
    widget.onRegisterClearSearch?.call(clearSearch);
    _loadEnabledFilters();
    _loadEnabledCardFields();
    _loadFilterOptions();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = Provider.of<BookProvider?>(context, listen: false);
      if (p != null) {
        setState(() {
          _selectedFormat = p.currentFilters['format'];
          _selectedLanguage = p.currentFilters['language'];
          _selectedGenre = p.currentFilters['genre'];
          _selectedTrope = p.currentFilters['trope'];
          _selectedPlace = p.currentFilters['place'];
          _selectedStatus = p.currentFilters['status'];
          _selectedTitle = p.currentFilters['title'];
          _selectedIsbnAsin = p.currentFilters['isbn'];
          _selectedAuthor = p.currentFilters['author'];
          _selectedEditorial = p.currentFilters['editorial'];
          _selectedSaga = p.currentFilters['saga'];
          _selectedSagaUniverse = p.currentFilters['saga_universe'];
          _selectedFormatSaga = p.currentFilters['format_saga'];
          _selectedPagesEmpty = p.currentFilters['pages_empty'];
          _selectedIsBundle = p.currentFilters['is_bundle'];
          _selectedIsTandem = p.currentFilters['is_tandem'];
          _selectedSagaFormatWithoutSaga =
              p.currentFilters['saga_format_without_saga'];
          _selectedSagaFormatWithoutNSaga =
              p.currentFilters['saga_format_without_nsaga'];
          _selectedSagaWithoutFormatSaga =
              p.currentFilters['saga_without_format_saga'];
          _selectedPublicationYearEmpty =
              p.currentFilters['publication_year_empty'];
          _selectedRating = p.currentFilters['rating'];
          _selectedPrice = p.currentFilters['price'];
        });
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadEnabledFilters() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('enabled_filters');
    setState(() {
      _enabledFilters =
          saved?.toSet() ??
          {
            'title',
            'isbn',
            'author',
            'status',
            'format',
            'genre',
            'trope',
            'language',
            'place',
            'editorial',
            'saga',
            'saga_universe',
            'format_saga',
            'pages_empty',
            'is_bundle',
            'is_tandem',
            'saga_without_format_saga',
            'publication_year_empty',
            'rating',
          };
    });
  }

  bool _isFilterEnabled(String key) =>
      _enabledFilters.contains(key) &&
      (!_advancedFilterKeys.contains(key) ||
          context.read<RoleProvider>().isAdmin);

  Future<void> _loadEnabledCardFields() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('enabled_card_fields');
    if (!mounted) return;
    setState(() {
      _enabledCardFields =
          saved?.toSet() ?? {'title', 'author', 'saga', 'format', 'language'};
    });
  }

  Future<void> _loadFilterOptions() async {
    try {
      final db = await DatabaseHelper.instance.database;
      final repo = BookRepository(db);
      final format = await repo.getLookupValues('format');
      final language = await repo.getLookupValues('language');
      final genre = await repo.getLookupValues('genre');
      final trope = await repo.getLookupValues('trope');
      final place = await repo.getLookupValues('place');
      final status = await repo.getLookupValues('status');
      final editorial = await repo.getLookupValues('editorial');
      final formatSaga = await repo.getLookupValues('format_saga');
      final sagas = await db.rawQuery('''
        SELECT DISTINCT saga as name FROM book
        WHERE saga IS NOT NULL AND saga != '' ORDER BY saga
      ''');
      final sagaUniverses = await db.rawQuery('''
        SELECT DISTINCT saga_universe as name FROM book
        WHERE saga_universe IS NOT NULL AND saga_universe != '' ORDER BY saga_universe
      ''');
      if (!mounted) return;
      setState(() {
        _formatList = format;
        _languageList = language;
        _genreList = genre;
        _tropeList = trope;
        _placeList = place;
        _statusList = status;
        _editorialList = editorial;
        _formatSagaList = formatSaga;
        _sagaList = sagas;
        _sagaUniverseList = sagaUniverses;
      });
    } catch (e) {
      debugPrint('Error loading filter options: $e');
    }
  }

  // ── Filter sheet helpers ─────────────────────────────────────────────────────

  InputDecoration _figmaDropdownDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: V2Typography.body.copyWith(
        color: V2Colors.textSecondary,
        fontWeight: FontWeight.w400,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      filled: true,
      fillColor: _kBg,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: V2Colors.borderStrong),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: V2Colors.borderStrong),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: V2Colors.borderStrong),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 17, vertical: 17),
    );
  }

  Widget _filterChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? _kChipSelected : _kChipBg,
          borderRadius: BorderRadius.circular(9999),
          border: selected ? null : Border.all(color: _kChipBorder),
          boxShadow:
              selected
                  ? const [
                    BoxShadow(
                      color: Color(0x0D000000),
                      blurRadius: 2,
                      offset: Offset(0, 1),
                    ),
                  ]
                  : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.55,
            color: selected ? V2Colors.onPrimary : _kInactiveText,
          ),
        ),
      ),
    );
  }

  Widget _singleChoiceChipFilter({
    required BookProvider provider,
    required StateSetter setModalState,
    required String filterKey,
    required String label,
    required String? value,
    required void Function(String?) assign,
    required Map<String, String> options,
    bool adminOnly = false,
  }) {
    if (adminOnly && !context.watch<RoleProvider>().isAdmin) {
      return const SizedBox.shrink();
    }
    if (!_isFilterEnabled(filterKey)) return const SizedBox.shrink();

    void select(String? next) {
      setState(() => assign(next));
      provider.filterBooks(filterKey, next);
      setModalState(() {});
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: _kPrimary,
              letterSpacing: 0.26,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                options.entries
                    .map(
                      (option) => _filterChip(
                        label: option.value,
                        selected: value == option.key,
                        onTap:
                            () =>
                                select(value == option.key ? null : option.key),
                      ),
                    )
                    .toList(),
          ),
        ],
      ),
    );
  }

  Widget _filterDropdown({
    required BuildContext ctx,
    required BookProvider provider,
    required StateSetter setModalState,
    required String filterKey,
    required String label,
    required String? value,
    required void Function(String?) assign,
    required List<DropdownMenuItem<String>> extras,
    bool adminOnly = false,
    bool withEmpty = false,
  }) {
    if (adminOnly && !context.watch<RoleProvider>().isAdmin) {
      return const SizedBox.shrink();
    }
    if (!_isFilterEnabled(filterKey)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(ctx)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        menuMaxHeight: 300,
        decoration: _figmaDropdownDecoration(label),
        items: [
          DropdownMenuItem(value: null, child: Text(l10n.any)),
          if (withEmpty)
            DropdownMenuItem(value: '__EMPTY__', child: Text(l10n.empty)),
          ...extras,
        ],
        onChanged: (v) {
          setState(() => assign(v));
          v != null
              ? provider.filterBooks(filterKey, v)
              : provider.filterBooks(filterKey, null);
          setModalState(() {});
        },
      ),
    );
  }

  Widget _yesNoDropdown({
    required BuildContext ctx,
    required BookProvider provider,
    required StateSetter setModalState,
    required String filterKey,
    required String label,
    required String? value,
    required void Function(String?) assign,
    bool adminOnly = false,
  }) {
    if (adminOnly && !context.watch<RoleProvider>().isAdmin) {
      return const SizedBox.shrink();
    }
    if (!_isFilterEnabled(filterKey)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(ctx)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        menuMaxHeight: 300,
        decoration: _figmaDropdownDecoration(label),
        items: [
          DropdownMenuItem(value: null, child: Text(l10n.any)),
          DropdownMenuItem(value: 'true', child: Text(l10n.yes)),
          DropdownMenuItem(value: 'false', child: Text(l10n.no)),
        ],
        onChanged: (v) {
          setState(() => assign(v));
          v != null
              ? provider.filterBooks(filterKey, v)
              : provider.filterBooks(filterKey, null);
          setModalState(() {});
        },
      ),
    );
  }

  void _showFilterSortSheet(BuildContext context, BookProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (ctx) => DraggableScrollableSheet(
            initialChildSize: 0.85,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            expand: false,
            builder:
                (ctx, scrollController) => StatefulBuilder(
                  builder: (ctx, setModalState) {
                    final l10n = AppLocalizations.of(ctx)!;
                    return ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Container(
                        color: _kBg,
                        child: Column(
                          children: [
                            // ── Header ──────────────────────────────────────
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 16,
                              ),
                              decoration: BoxDecoration(
                                color: _kBg,
                                border: Border(
                                  bottom: BorderSide(color: _kDivider),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.sort_and_filter,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: V2Colors.textPrimary,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => Navigator.pop(ctx),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      child: Icon(
                                        Icons.close,
                                        size: 18,
                                        color: V2Colors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // ── Scrollable content ───────────────────────────
                            Expanded(
                              child: ListView(
                                controller: scrollController,
                                padding: const EdgeInsets.fromLTRB(
                                  20,
                                  24,
                                  20,
                                  16,
                                ),
                                children: [
                                  // Sort section
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.sort,
                                        size: 18,
                                        color: V2Colors.textPrimary,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        l10n.sort_by,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                          color: V2Colors.textPrimary,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 17,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _kBg,
                                      border: Border.all(
                                        color: V2Colors.borderStrong,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: DropdownButtonHideUnderline(
                                            child: DropdownButton<String>(
                                              value: provider.currentSortBy,
                                              isExpanded: true,
                                              disabledHint: Text(
                                                l10n.release_date,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  color: _kInactiveText,
                                                ),
                                              ),
                                              iconDisabledColor: _kInactiveText,
                                              style: TextStyle(
                                                fontSize: 16,
                                                color: V2Colors.textPrimary,
                                              ),
                                              icon: Icon(
                                                Icons.keyboard_arrow_down,
                                                color: V2Colors.textPrimary,
                                              ),
                                              items: [
                                                DropdownMenuItem(
                                                  value: 'name',
                                                  child: Text(l10n.book_name),
                                                ),
                                                DropdownMenuItem(
                                                  value: 'author',
                                                  child: Text(l10n.author),
                                                ),
                                                DropdownMenuItem(
                                                  value: 'created_at',
                                                  child: Text(
                                                    l10n.date_created,
                                                  ),
                                                ),
                                                if (provider
                                                    .isReleaseDateSortLocked)
                                                  DropdownMenuItem(
                                                    value:
                                                        BookProvider
                                                            .releaseDateSort,
                                                    child: Text(
                                                      l10n.release_date,
                                                    ),
                                                  ),
                                              ],
                                              onChanged:
                                                  provider.isReleaseDateSortLocked
                                                      ? null
                                                      : (v) {
                                                        if (v != null) {
                                                          provider.sortBooks(
                                                            v,
                                                            provider
                                                                .currentSortAscending,
                                                          );
                                                          setModalState(() {});
                                                        }
                                                      },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        GestureDetector(
                                          onTap: () {
                                            provider.sortBooks(
                                              provider.currentSortBy,
                                              !provider.currentSortAscending,
                                            );
                                            setModalState(() {});
                                          },
                                          child: Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                              color: _kFabSmall,
                                              border: Border.all(
                                                color: V2Colors.border,
                                              ),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Icon(
                                              provider.currentSortAscending
                                                  ? Icons.arrow_upward
                                                  : Icons.arrow_downward,
                                              size: 16,
                                              color: _kInactiveText,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  Divider(
                                    color: _kDivider,
                                    height: 1,
                                    thickness: 1,
                                  ),
                                  const SizedBox(height: 24),
                                  // Filters heading
                                  Text(
                                    l10n.filters,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: V2Colors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'status',
                                    label: l10n.status,
                                    value: _selectedStatus,
                                    assign: (v) => _selectedStatus = v,
                                    options: {
                                      for (final status in _statusList)
                                        if (status['value'] != null)
                                          status['value'] as String:
                                              StatusHelper.getLocalizedLabel(
                                                status['value'] as String,
                                                l10n,
                                              ),
                                    },
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'is_bundle',
                                    label: l10n.bundle,
                                    value: _selectedIsBundle,
                                    assign: (v) => _selectedIsBundle = v,
                                    options: {
                                      'true': l10n.yes,
                                      'false': l10n.no,
                                      'exclude_individual':
                                          l10n.all_except_individual_bundle_books,
                                    },
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'is_tandem',
                                    label: l10n.tandem,
                                    value: _selectedIsTandem,
                                    assign: (v) => _selectedIsTandem = v,
                                    options: {
                                      'true': l10n.yes,
                                      'false': l10n.no,
                                    },
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'title',
                                    label: l10n.book_name,
                                    value: _selectedTitle,
                                    assign: (v) => _selectedTitle = v,
                                    extras: [],
                                    withEmpty: true,
                                    adminOnly: true,
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'isbn',
                                    label: l10n.isbn_asin,
                                    value: _selectedIsbnAsin,
                                    assign: (v) => _selectedIsbnAsin = v,
                                    extras: [],
                                    withEmpty: true,
                                    adminOnly: true,
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'author',
                                    label: l10n.author,
                                    value: _selectedAuthor,
                                    assign: (v) => _selectedAuthor = v,
                                    extras: [],
                                    withEmpty: true,
                                    adminOnly: true,
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'format',
                                    label: l10n.format,
                                    value: _selectedFormat,
                                    assign: (v) => _selectedFormat = v,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      for (final format in _formatList)
                                        if (format['value'] != null)
                                          format['value'] as String:
                                              format['value'] as String,
                                    },
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'genre',
                                    label: l10n.genre,
                                    value: _selectedGenre,
                                    assign: (v) => _selectedGenre = v,
                                    withEmpty: true,
                                    extras:
                                        _genreList
                                            .where((i) => i['name'] != null)
                                            .map(
                                              (i) => DropdownMenuItem<String>(
                                                value: i['name'] as String,
                                                child: Text(
                                                  i['name'] as String,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'trope',
                                    label: l10n.trope,
                                    value: _selectedTrope,
                                    assign: (v) => _selectedTrope = v,
                                    withEmpty: true,
                                    extras:
                                        _tropeList
                                            .where((i) => i['name'] != null)
                                            .map(
                                              (i) => DropdownMenuItem<String>(
                                                value: i['name'] as String,
                                                child: Text(
                                                  i['name'] as String,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'language',
                                    label: l10n.language,
                                    value: _selectedLanguage,
                                    assign: (v) => _selectedLanguage = v,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      for (final language in _languageList)
                                        if (language['name'] != null)
                                          language['name'] as String:
                                              language['name'] as String,
                                    },
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'place',
                                    label: l10n.place,
                                    value: _selectedPlace,
                                    assign: (v) => _selectedPlace = v,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      for (final place in _placeList)
                                        if (place['name'] != null)
                                          place['name'] as String:
                                              place['name'] as String,
                                    },
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'editorial',
                                    label: l10n.editorial,
                                    value: _selectedEditorial,
                                    assign: (v) => _selectedEditorial = v,
                                    withEmpty: true,
                                    extras:
                                        _editorialList
                                            .where((i) => i['name'] != null)
                                            .map(
                                              (i) => DropdownMenuItem<String>(
                                                value: i['name'] as String,
                                                child: Text(
                                                  i['name'] as String,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'saga',
                                    label: l10n.saga,
                                    value: _selectedSaga,
                                    assign: (v) => _selectedSaga = v,
                                    withEmpty: true,
                                    extras:
                                        _sagaList
                                            .where((i) => i['name'] != null)
                                            .map(
                                              (i) => DropdownMenuItem<String>(
                                                value: i['name'] as String,
                                                child: Text(
                                                  i['name'] as String,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'saga_universe',
                                    label: l10n.saga_universe,
                                    value: _selectedSagaUniverse,
                                    assign: (v) => _selectedSagaUniverse = v,
                                    withEmpty: true,
                                    extras:
                                        _sagaUniverseList
                                            .where((i) => i['name'] != null)
                                            .map(
                                              (i) => DropdownMenuItem<String>(
                                                value: i['name'] as String,
                                                child: Text(
                                                  i['name'] as String,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'format_saga',
                                    label: l10n.format_saga,
                                    value: _selectedFormatSaga,
                                    assign: (v) => _selectedFormatSaga = v,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      for (final i in _formatSagaList)
                                        if (i['value'] != null)
                                          i['value'] as String:
                                              FormatSagaHelper.getLocalizedLabel(
                                                i['value'] as String,
                                                l10n,
                                              ),
                                    },
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'pages_empty',
                                    label: l10n.pages,
                                    value: _selectedPagesEmpty,
                                    assign: (v) => _selectedPagesEmpty = v,
                                    adminOnly: true,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      '<100': l10n.pages_range_under_100,
                                      '100-300': l10n.pages_range_100_300,
                                      '300-500': l10n.pages_range_300_500,
                                      '500-700': l10n.pages_range_500_700,
                                      '700+': l10n.pages_range_700_plus,
                                    },
                                  ),
                                  _yesNoDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'saga_format_without_saga',
                                    label: l10n.saga_format_without_saga,
                                    value: _selectedSagaFormatWithoutSaga,
                                    assign:
                                        (v) =>
                                            _selectedSagaFormatWithoutSaga = v,
                                    adminOnly: true,
                                  ),
                                  _yesNoDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'saga_format_without_nsaga',
                                    label: l10n.saga_format_without_n_saga,
                                    value: _selectedSagaFormatWithoutNSaga,
                                    assign:
                                        (v) =>
                                            _selectedSagaFormatWithoutNSaga = v,
                                    adminOnly: true,
                                  ),
                                  _filterDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'publication_year_empty',
                                    label: l10n.publication_year_empty,
                                    value: _selectedPublicationYearEmpty,
                                    assign:
                                        (v) =>
                                            _selectedPublicationYearEmpty = v,
                                    withEmpty: true,
                                    adminOnly: true,
                                    extras: [],
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'rating',
                                    label: l10n.rating_filter,
                                    value: _selectedRating,
                                    assign: (v) => _selectedRating = v,
                                    options: const {
                                      '0-1': '0–1 ⭐',
                                      '1-2': '1–2 ⭐',
                                      '2-3': '2–3 ⭐',
                                      '3-4': '3–4 ⭐',
                                      '4-5': '4–5 ⭐',
                                    },
                                  ),
                                  _yesNoDropdown(
                                    ctx: ctx,
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'saga_without_format_saga',
                                    label: l10n.saga_without_format_saga,
                                    value: _selectedSagaWithoutFormatSaga,
                                    assign:
                                        (v) =>
                                            _selectedSagaWithoutFormatSaga = v,
                                    adminOnly: true,
                                  ),
                                  _singleChoiceChipFilter(
                                    provider: provider,
                                    setModalState: setModalState,
                                    filterKey: 'price',
                                    label: l10n.filter_price,
                                    value: _selectedPrice,
                                    assign: (v) => _selectedPrice = v,
                                    options: {
                                      '__EMPTY__': l10n.empty,
                                      'free': l10n.price_free,
                                      '<5': l10n.price_range_under_5,
                                      '5-15': l10n.price_range_5_15,
                                      '15-30': l10n.price_range_15_30,
                                      '30+': l10n.price_range_30_plus,
                                    },
                                  ),
                                ],
                              ),
                            ),
                            // ── Footer ──────────────────────────────────────
                            Container(
                              padding: EdgeInsets.fromLTRB(
                                20,
                                11,
                                20,
                                20 + MediaQuery.of(ctx).viewPadding.bottom,
                              ),
                              decoration: BoxDecoration(
                                color: _kBg,
                                border: Border(
                                  top: BorderSide(color: _kDivider),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 44,
                                      child: OutlinedButton(
                                        onPressed: () {
                                          setState(() {
                                            _selectedFormat =
                                                _selectedLanguage =
                                                    _selectedGenre =
                                                        _selectedTrope =
                                                            _selectedPlace =
                                                                _selectedStatus =
                                                                    _selectedTitle =
                                                                        _selectedIsbnAsin =
                                                                            _selectedAuthor =
                                                                                _selectedEditorial =
                                                                                    _selectedSaga =
                                                                                        _selectedSagaUniverse =
                                                                                            _selectedFormatSaga =
                                                                                                _selectedPagesEmpty =
                                                                                                    _selectedIsBundle =
                                                                                                        _selectedIsTandem =
                                                                                                            _selectedSagaFormatWithoutSaga =
                                                                                                                _selectedSagaFormatWithoutNSaga =
                                                                                                                    _selectedSagaWithoutFormatSaga =
                                                                                                                        _selectedPublicationYearEmpty =
                                                                                                                            _selectedRating =
                                                                                                                                _selectedPrice = null;
                                          });
                                          provider.clearAllFilters();
                                          setModalState(() {});
                                          Navigator.pop(ctx);
                                        },
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(
                                            color: V2Colors.textMuted,
                                          ),
                                          shape: const StadiumBorder(),
                                          foregroundColor: _kPrimary,
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.26,
                                          ),
                                        ),
                                        child: Text(l10n.clear),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: SizedBox(
                                      height: 44,
                                      child: ElevatedButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: _kPrimary,
                                          foregroundColor: V2Colors.onPrimary,
                                          shape: const StadiumBorder(),
                                          elevation: 3,
                                          shadowColor: Colors.black.withValues(
                                            alpha: 0.2,
                                          ),
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: 0.26,
                                          ),
                                        ),
                                        child: Text(l10n.apply),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BookProvider?>(context);
    final isAdmin = context.watch<RoleProvider>().isAdmin;
    if (!isAdmin &&
        provider != null &&
        provider.currentFilters.keys.any(_advancedFilterKeys.contains)) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => provider.clearFilters(_advancedFilterKeys),
      );
    }
    if (provider == null || provider.isLoading) {
      return Scaffold(backgroundColor: _kBg, body: ShimmerLoading());
    }

    final l10n = AppLocalizations.of(context)!;
    final searchLabels = [
      l10n.search_by_title,
      l10n.search_by_isbn,
      l10n.search_by_author,
      l10n.saga,
      l10n.search_by_genre,
      l10n.search_by_editorial,
    ];

    return Scaffold(
      backgroundColor: _kBg,
      body: Column(
        children: [
          // ── Search section ─────────────────────────────────────────────────
          Container(
            color: _kBg,
            padding: const EdgeInsets.fromLTRB(0, 12, 0, 8),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.zero,
                      itemCount: searchLabels.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (ctx, i) {
                        final sel = i == _selectedSearchButtonIndex;
                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedSearchButtonIndex = i);
                            provider.searchBooks(
                              _searchController.text.trim(),
                              searchIndex: i,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 17,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: sel ? _kPrimary : V2Colors.surface,
                              border: Border.all(
                                color: sel ? _kPrimary : _kBorder,
                              ),
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: Text(
                              searchLabels[i],
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color:
                                    sel ? V2Colors.onPrimary : _kInactiveText,
                                letterSpacing: 0.26,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: V2Colors.surface,
                      border: Border.all(color: V2Colors.borderStrong),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 16),
                        Icon(Icons.search, color: _kText, size: 18),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged:
                                (v) => provider.searchBooks(
                                  v.trim(),
                                  searchIndex: _selectedSearchButtonIndex,
                                ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              hintText: l10n.search_hint,
                              hintStyle: TextStyle(color: _kText, fontSize: 14),
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            style: TextStyle(
                              fontSize: 14,
                              color: V2Colors.borderStrong,
                            ),
                          ),
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 36,
                            minHeight: 36,
                          ),
                          icon: Icon(Icons.close, size: 14, color: _kText),
                          onPressed: () {
                            _searchController.clear();
                            provider.searchBooks(
                              '',
                              searchIndex: _selectedSearchButtonIndex,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // ── Book list ───────────────────────────────────────────────────────
          Expanded(
            child: Consumer<BookProvider>(
              builder: (ctx, p, _) {
                if (p.books.isEmpty) {
                  if (p.allBooks.isEmpty) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                      child: Column(
                        children: [
                          ContextualHintBanner(
                            hintKey: 'home_empty',
                            title: l10n.hint_home_title,
                            body: l10n.hint_home_body,
                            actionLabel: l10n.hint_home_action,
                            onAction: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const AddBookScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 36),
                          Text(
                            l10n.no_books_found,
                            style: TextStyle(color: V2Colors.textSecondary),
                          ),
                        ],
                      ),
                    );
                  }
                  return Center(child: Text(l10n.no_books_found));
                }
                final bundleBooks = <int, List<Book>>{};
                for (final book in p.allBooks) {
                  final parentId = book.bundleParentId;
                  if (parentId != null) {
                    bundleBooks.putIfAbsent(parentId, () => []).add(book);
                  }
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
                  itemCount: p.books.length,
                  itemBuilder: (ctx, i) {
                    final book = p.books[i];
                    final children = bundleBooks[book.bookId] ?? const <Book>[];
                    final total =
                        children.isNotEmpty
                            ? children.length
                            : book.bundleCount;
                    final read =
                        children
                            .where(
                              (child) =>
                                  child.statusValue?.toLowerCase() == 'yes' ||
                                  child.statusValue?.toLowerCase() ==
                                      'repeated',
                            )
                            .length;
                    return BookCardV2(
                      book: book,
                      enabledCardFields: _enabledCardFields,
                      bundleBooksRead: read,
                      bundleBooksTotal: total,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 42,
            height: 42,
            child: FloatingActionButton(
              heroTag: 'new_filters',
              onPressed: () => _showFilterSortSheet(context, provider),
              backgroundColor: V2Colors.filterFabBackground,
              elevation: 3,
              shape: const CircleBorder(),
              child: Icon(Icons.tune, color: V2Colors.filterFabIcon, size: 17),
            ),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'new_add_book',
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddBookScreen()),
                ),
            backgroundColor: _kPrimary,
            elevation: 6,
            shape: const CircleBorder(),
            child: Icon(Icons.add, color: V2Colors.onPrimary),
          ),
        ],
      ),
    );
  }
}
