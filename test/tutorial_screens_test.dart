import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myrandomlibrary/l10n/app_localizations.dart';
import 'package:myrandomlibrary/providers/role_provider.dart';
import 'package:myrandomlibrary/providers/theme_provider.dart';
import 'package:myrandomlibrary/screens/get_started_screen.dart';
import 'package:myrandomlibrary/screens/tutorial_screen.dart';
import 'package:myrandomlibrary/widgets/contextual_hint_banner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeRoleProvider extends ChangeNotifier implements RoleProvider {
  final bool _admin;
  _FakeRoleProvider(this._admin);

  @override
  bool get isAdmin => _admin;

  @override
  bool get isPremium => _admin;

  @override
  bool get isLoading => false;

  @override
  UserRole get role => _admin ? UserRole.admin : UserRole.basic;

  @override
  Future<void> forceRefresh() async {}
}

Widget _wrap(Widget child, {bool isAdmin = false, ThemeProvider? theme}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider<RoleProvider>.value(
        value: _FakeRoleProvider(isAdmin),
      ),
      if (theme != null)
        ChangeNotifierProvider<ThemeProvider>.value(value: theme),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('GetStartedScreen', () {
    testWidgets('navigates across all 4 slides with Next and Back', (
      tester,
    ) async {
      final theme = ThemeProvider();
      await tester.pumpWidget(_wrap(const GetStartedScreen(), theme: theme));
      await tester.pumpAndSettle();

      expect(find.text('Your library, organized in seconds'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.text('Back'), findsNothing);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Track progress & time your reads'), findsOneWidget);
      expect(find.text('Back'), findsOneWidget);

      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Your library, organized in seconds'), findsOneWidget);

      for (int i = 0; i < 3; i++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }

      expect(find.text('Add your first book'), findsOneWidget);
      expect(find.text('Import from Goodreads / CSV'), findsOneWidget);
      expect(find.text('Restore Cloud Backup'), findsOneWidget);
      expect(find.text('Get Started'), findsOneWidget);
      expect(find.text('Skip'), findsNothing);
    });

    testWidgets('replay mode pops with chosen OnboardingStartAction', (
      tester,
    ) async {
      OnboardingStartAction? popped;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder:
                (ctx) => Scaffold(
                  body: ElevatedButton(
                    onPressed: () async {
                      popped = await Navigator.of(ctx).push(
                        MaterialPageRoute(
                          builder:
                              (_) => const GetStartedScreen(isReplay: true),
                        ),
                      );
                    },
                    child: const Text('Launch'),
                  ),
                ),
          ),
        ),
      );

      await tester.tap(find.text('Launch'));
      await tester.pumpAndSettle();

      for (int i = 0; i < 3; i++) {
        await tester.tap(find.text('Next'));
        await tester.pumpAndSettle();
      }

      await tester.tap(find.text('Import from Goodreads / CSV'));
      await tester.pumpAndSettle();

      expect(popped, OnboardingStartAction.importCsv);
    });
  });

  group('TutorialScreen', () {
    testWidgets('hides admin-only sections for non-admin users', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const TutorialScreen(), isAdmin: false));
      await tester.pumpAndSettle();

      expect(find.text('Replay Welcome Guide'), findsOneWidget);
      expect(find.text('My Books: TBR, Lists & Clubs'), findsOneWidget);
      expect(find.text('Library Tools'), findsNothing);
    });

    testWidgets('shows Library Tools for admin users', (tester) async {
      await tester.pumpWidget(_wrap(const TutorialScreen(), isAdmin: true));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Library Tools'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Library Tools'), findsOneWidget);
    });

    testWidgets('search filters and auto-expands matching topics', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const TutorialScreen(), isAdmin: false));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'backup');
      await tester.pumpAndSettle();

      expect(find.text('2 matching topics'), findsOneWidget);
      expect(find.text('Settings & Cloud Sync'), findsOneWidget);
      expect(find.text('Import & Export (CSV)'), findsOneWidget);
      expect(find.text('Open Cloud Sync'), findsOneWidget);
      expect(find.text('Open Import / Export'), findsOneWidget);
      expect(find.text('Navigation & Home'), findsNothing);
    });

    testWidgets('tapping deep-link button pops with TutorialDeepLink', (
      tester,
    ) async {
      TutorialDeepLink? result;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder:
                (ctx) => Scaffold(
                  body: ElevatedButton(
                    onPressed: () async {
                      result = await Navigator.of(ctx).push<TutorialDeepLink>(
                        MaterialPageRoute(
                          builder: (_) => const TutorialScreen(),
                        ),
                      );
                    },
                    child: const Text('Open'),
                  ),
                ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('My Books: TBR, Lists & Clubs'));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Open My Books'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open My Books'));
      await tester.pumpAndSettle();

      expect(result?.tabIndex, 2);
      expect(result?.settingsSection, isNull);
    });

    testWidgets('search matches Spanish accented topics without accents', (
      tester,
    ) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<RoleProvider>(
              create: (_) => _FakeRoleProvider(false),
            ),
            ChangeNotifierProvider<ThemeProvider>(
              create: (_) => ThemeProvider(),
            ),
          ],
          child: const MaterialApp(
            locale: Locale('es'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: TutorialScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'cronometro');
      await tester.pumpAndSettle();

      expect(
        find.textContaining('cronómetro', findRichText: true),
        findsWidgets,
      );
      expect(find.textContaining('No hay temas'), findsNothing);
    });
  });

  group('ContextualHintBanner', () {
    testWidgets('dismisses and persists state in SharedPreferences', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const Scaffold(
            body: ContextualHintBanner(
              hintKey: 'test_hint',
              title: 'Organize lists',
              body: 'Group books and share PNGs.',
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Organize lists'), findsOneWidget);

      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();

      expect(find.text('Organize lists'), findsNothing);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getBool(ContextualHintBanner.prefKey('test_hint')), isTrue);
    });
  });
}
