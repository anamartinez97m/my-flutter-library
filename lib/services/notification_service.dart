import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:myrandomlibrary/db/database_helper.dart';
import 'package:myrandomlibrary/repositories/book_repository.dart';
import 'package:myrandomlibrary/repositories/reading_session_repository.dart';
import 'package:myrandomlibrary/screens/new_ui/new_book_detail.dart';
import 'package:myrandomlibrary/utils/release_date_helper.dart';

/// Top-level function required for background notification action handling.
/// Must be a top-level or static function.
@pragma('vm:entry-point')
void _onBackgroundNotificationAction(NotificationResponse response) {
  // Ensure Flutter binding is initialized — this is required in background isolates
  // for sqflite (getDatabasesPath) and other platform channels to work.
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint(
    '📖 Background notification action: ${response.actionId}, payload: ${response.payload}',
  );

  if (response.payload != null &&
      response.payload!.startsWith('reading_reminder_')) {
    final match = RegExp(
      r'reading_reminder_(\d+)',
    ).firstMatch(response.payload!);
    if (match == null) return;

    final bookId = int.tryParse(match.group(1)!);
    if (bookId == null) return;

    if (response.actionId == 'yes') {
      _handleBackgroundYesAction(bookId);
    }
  }
}

/// Separate async function for background "Yes" action to ensure proper execution.
@pragma('vm:entry-point')
Future<void> _handleBackgroundYesAction(int bookId) async {
  try {
    final db = await DatabaseHelper.instance.database;
    final sessionRepository = ReadingSessionRepository(db);
    await sessionRepository.createDidReadSession(bookId, true);
    debugPrint('📖 Background: marked book $bookId as read today');
  } catch (e) {
    debugPrint('❌ Background error handling reading reminder action: $e');
  }
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  /// Payload stored when navigation is attempted before navigator is ready (cold start)
  String? _pendingNavigationPayload;

  // Legacy repeating reading reminders: 100000 + bookId
  static const int _readingReminderBaseId = 100000;

  // Daily one-shot reading reminders: 1000000 + bookId * 400 + day of year
  static const int _readingReminderDailyBaseId = 1000000;

  // Legacy: book IDs that had a repeating reading reminder scheduled
  static const String prefReadingReminderBookIds = 'reading_reminder_book_ids';

  // Notification IDs of the currently scheduled daily reading reminders
  static const String prefReadingReminderIds = 'reading_reminder_ids';

  // SharedPreferences keys
  static const String prefReadingReminderEnabled = 'reading_reminder_enabled';
  static const String prefReadingReminderHour = 'reading_reminder_hour';
  static const String prefReadingReminderMinute = 'reading_reminder_minute';
  static const String prefReadingReminderAllBooks =
      'reading_reminder_all_books';
  static const String prefChampionshipReminderEnabled =
      'championship_reminder_enabled';
  static const String prefChampionshipReminderHour =
      'championship_reminder_hour';
  static const String prefChampionshipReminderMinute =
      'championship_reminder_minute';
  static const int _championshipReminderId = 200000;

  /// Global navigator key used to navigate from notification taps
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Optional localized title builder — set once from a context-aware widget.
  /// Falls back to English when not set (e.g. during app startup before widgets).
  static String Function(String bookTitle)? _readingReminderTitleBuilder;

  static void setReadingReminderTitleBuilder(
    String Function(String bookTitle) builder,
  ) {
    _readingReminderTitleBuilder = builder;
  }

  Future<void> initialize() async {
    if (_initialized) return;

    // Initialize timezone
    tz.initializeTimeZones();

    // Set the local timezone to the device's timezone
    // This is crucial for scheduled notifications to fire at the correct time
    // Using flutter_timezone to get proper IANA name (e.g. 'Europe/Madrid')
    // instead of DateTime.now().timeZoneName which returns abbreviations
    // like 'CEST'/'CET' that the timezone package doesn't recognize
    try {
      final String timeZoneName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timeZoneName));
      debugPrint('✅ Timezone set to: $timeZoneName');
    } catch (e) {
      // Fallback to UTC if timezone name is not recognized
      debugPrint('⚠️ Could not set timezone, using UTC: $e');
      tz.setLocalLocation(tz.getLocation('UTC'));
    }

    // Android initialization settings
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    // iOS initialization settings
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
      onDidReceiveBackgroundNotificationResponse:
          _onBackgroundNotificationAction,
    );

    // Capture payload if app was launched (cold-started) by tapping a notification
    try {
      final launchDetails =
          await _notifications.getNotificationAppLaunchDetails();
      if (launchDetails?.didNotificationLaunchApp == true) {
        final payload = launchDetails!.notificationResponse?.payload;
        if (payload != null) {
          _pendingNavigationPayload = payload;
          debugPrint(
            '📖 App launched from notification, pending payload: $payload',
          );
        }
      }
    } catch (e) {
      debugPrint('⚠️ Could not get notification launch details: $e');
    }

    _initialized = true;
  }

  /// Call this once the navigator is mounted (e.g. in addPostFrameCallback)
  /// to handle navigation from cold-start notification taps.
  Future<void> processPendingNavigation() async {
    if (_pendingNavigationPayload == null) return;
    final payload = _pendingNavigationPayload!;
    _pendingNavigationPayload = null;

    if (payload.startsWith('reading_reminder_')) {
      final match = RegExp(r'reading_reminder_(\d+)').firstMatch(payload);
      if (match != null) {
        final bookId = int.tryParse(match.group(1)!);
        if (bookId != null) {
          await _navigateToBookFromPayload('book_release_$bookId');
        }
      }
    } else {
      await _navigateToBookFromPayload(payload);
    }
  }

  void _onNotificationTapped(NotificationResponse response) {
    debugPrint(
      'Notification tapped: ${response.payload}, actionId: ${response.actionId}',
    );

    // Handle reading reminder Yes/No actions
    if (response.payload != null &&
        response.payload!.startsWith('reading_reminder_')) {
      _handleReadingReminderAction(response.payload!, response.actionId);
      return;
    }

    _navigateToBookFromPayload(response.payload);
  }

  /// Handle Yes/No actions from reading reminder notifications
  Future<void> _handleReadingReminderAction(
    String payload,
    String? actionId,
  ) async {
    final match = RegExp(r'reading_reminder_(\d+)').firstMatch(payload);
    if (match == null) return;

    final bookId = int.tryParse(match.group(1)!);
    if (bookId == null) return;

    if (actionId == 'yes') {
      try {
        final db = await DatabaseHelper.instance.database;
        final sessionRepository = ReadingSessionRepository(db);
        await sessionRepository.createDidReadSession(bookId, true);
        debugPrint('📖 Reading reminder: marked book $bookId as read today');
      } catch (e) {
        debugPrint('❌ Error handling reading reminder action: $e');
      }
    } else {
      // Tapped on the notification body → navigate to book detail
      _navigateToBookFromPayload('book_release_$bookId');
    }
  }

  /// Opens the book detail screen, waiting for the navigator on cold start.
  Future<void> navigateToBook(int bookId) =>
      _navigateToBookFromPayload('book_release_$bookId');

  Future<void> _navigateToBookFromPayload(String? payload) async {
    if (payload == null) return;

    // Extract book ID from payload (format: 'book_release_<bookId>')
    final match = RegExp(r'book_release_(\d+)').firstMatch(payload);
    if (match == null) return;

    final bookId = int.tryParse(match.group(1)!);
    if (bookId == null) return;

    try {
      final db = await DatabaseHelper.instance.database;
      final repository = BookRepository(db);
      final book = await repository.getBookById(bookId);
      if (book == null) {
        debugPrint('⚠️ Book not found for notification tap: $bookId');
        return;
      }

      final navigator = navigatorKey.currentState;
      if (navigator != null) {
        navigator.push(
          MaterialPageRoute(
            builder: (context) => NewBookDetailScreen(book: book),
          ),
        );
      } else {
        // Navigator not ready yet — store for processPendingNavigation()
        debugPrint(
          '⚠️ Navigator not available, storing payload for later: $payload',
        );
        _pendingNavigationPayload = payload;
      }
    } catch (e) {
      debugPrint('❌ Error navigating to book from notification: $e');
    }
  }

  Future<bool> requestPermissions() async {
    if (!_initialized) await initialize();

    // Request permissions for iOS
    final iosPlugin =
        _notifications
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >();
    if (iosPlugin != null) {
      await iosPlugin.requestPermissions(alert: true, badge: true, sound: true);
    }

    // Request permissions for Android 13+
    final androidPlugin =
        _notifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
    if (androidPlugin != null) {
      final granted = await androidPlugin.requestNotificationsPermission();
      return granted ?? false;
    }

    return true;
  }

  /// Request exact alarm permissions for Android 12+ (API 31+)
  /// This is required for scheduling notifications at exact times
  Future<bool> _hasExactAlarmPermission() async {
    try {
      return (await Permission.scheduleExactAlarm.status).isGranted;
    } catch (_) {
      return false;
    }
  }

  Future<bool> requestExactAlarmPermission() async {
    try {
      // Check if we're on Android 12+ where exact alarms need permission
      final status = await Permission.scheduleExactAlarm.status;

      if (status.isGranted) {
        debugPrint('✅ Exact alarm permission already granted');
        return true;
      }

      if (status.isDenied) {
        // Request the permission
        final result = await Permission.scheduleExactAlarm.request();
        debugPrint('🔔 Exact alarm permission request result: $result');
        return result.isGranted;
      }

      // If permanently denied, we can't request again
      // User needs to go to settings manually
      if (status.isPermanentlyDenied) {
        debugPrint('⚠️ Exact alarm permission permanently denied');
        return false;
      }

      return false;
    } catch (e) {
      debugPrint('❌ Error requesting exact alarm permission: $e');
      return false;
    }
  }

  Future<void> scheduleBookReleaseNotification({
    required int bookId,
    required String bookTitle,
    required DateTime scheduledDate,
    DateTime? releaseDate,
  }) async {
    if (!_initialized) await initialize();

    // Convert to TZDateTime with local timezone
    final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

    // zonedSchedule throws for past dates (e.g. a book already released).
    if (!tzScheduledDate.isAfter(tz.TZDateTime.now(tz.local))) {
      await _notifications.cancel(bookId);
      return;
    }

    // Calculate days remaining until release (compare calendar dates, not datetimes)
    String notificationBody;
    if (releaseDate != null) {
      final releaseDateOnly = DateTime(
        releaseDate.year,
        releaseDate.month,
        releaseDate.day,
      );
      final scheduledDateOnly = DateTime(
        scheduledDate.year,
        scheduledDate.month,
        scheduledDate.day,
      );
      final daysRemaining =
          releaseDateOnly.difference(scheduledDateOnly).inDays;
      if (daysRemaining == 0) {
        notificationBody = '$bookTitle is being released today!';
      } else if (daysRemaining == 1) {
        notificationBody = '$bookTitle will be released tomorrow!';
      } else if (daysRemaining > 1) {
        notificationBody =
            '$bookTitle will be released in $daysRemaining days!';
      } else {
        // Release date is in the past (shouldn't happen, but handle it)
        notificationBody = '$bookTitle has been released!';
      }
    } else {
      // Fallback if no release date provided
      notificationBody = '$bookTitle is being released today!';
    }

    // Debug logging
    debugPrint('📅 Scheduling notification for book: $bookTitle (ID: $bookId)');
    debugPrint('📅 Input DateTime: $scheduledDate');
    debugPrint('📅 Release Date: $releaseDate');
    debugPrint('📅 TZDateTime: $tzScheduledDate');
    debugPrint('📅 Current time: ${DateTime.now()}');
    debugPrint('📅 Current TZ time: ${tz.TZDateTime.now(tz.local)}');
    debugPrint('📅 Timezone: ${tz.local.name}');
    debugPrint(
      '📅 Is in future: ${tzScheduledDate.isAfter(tz.TZDateTime.now(tz.local))}',
    );
    debugPrint('📅 Notification body: $notificationBody');

    const androidDetails = AndroidNotificationDetails(
      'book_releases',
      'Book Releases',
      channelDescription: 'Notifications for upcoming book releases',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Request exact alarm permission first
    final hasExactAlarmPermission = await requestExactAlarmPermission();
    debugPrint('📅 Exact alarm permission: $hasExactAlarmPermission');

    try {
      // Try with exact timing if permission granted
      if (hasExactAlarmPermission) {
        await _notifications.zonedSchedule(
          bookId, // Use bookId as notification ID
          'Book Release Reminder',
          notificationBody,
          tzScheduledDate,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: 'book_release_$bookId',
        );
        debugPrint('✅ Notification scheduled with exact timing');
      } else {
        // Use inexact timing if permission not granted
        await _notifications.zonedSchedule(
          bookId,
          'Book Release Reminder',
          notificationBody,
          tzScheduledDate,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: 'book_release_$bookId',
        );
        debugPrint(
          '⚠️ Notification scheduled with inexact timing (permission not granted)',
        );
      }

      // Verify the notification was scheduled
      final pendingNotifications =
          await _notifications.pendingNotificationRequests();
      final thisNotification = pendingNotifications.where(
        (n) => n.id == bookId,
      );
      if (thisNotification.isNotEmpty) {
        debugPrint('✅ Verified: Notification is in pending list');
      } else {
        debugPrint('⚠️ Warning: Notification not found in pending list');
      }
      debugPrint(
        '📅 Total pending notifications: ${pendingNotifications.length}',
      );
    } catch (e) {
      // If exact alarms still fail, fall back to inexact timing
      debugPrint('❌ Error scheduling notification: $e');
      await _notifications.zonedSchedule(
        bookId,
        'Book Release Reminder',
        notificationBody,
        tzScheduledDate,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: 'book_release_$bookId',
      );
    }
  }

  Future<void> cancelNotification(int bookId) async {
    if (!_initialized) await initialize();
    await _notifications.cancel(bookId);
  }

  /// Re-creates upcoming release notifications from the database, so books
  /// added by CSV import or backup restore get theirs too.
  Future<int> rescheduleBookReleaseNotifications() async {
    if (!_initialized) await initialize();
    final db = await DatabaseHelper.instance.database;
    final rows = await db.query(
      'book',
      columns: ['book_id', 'name', 'notification_datetime', 'release_date'],
      where: 'notification_enabled = 1 AND notification_datetime IS NOT NULL',
    );
    final now = DateTime.now();
    var scheduled = 0;
    for (final row in rows) {
      final scheduledDate = parseStoredDate(
        row['notification_datetime'] as String?,
      );
      if (scheduledDate == null || !scheduledDate.isAfter(now)) continue;
      try {
        await scheduleBookReleaseNotification(
          bookId: row['book_id'] as int,
          bookTitle: row['name'] as String? ?? '',
          scheduledDate: scheduledDate,
          releaseDate: parseStoredDate(row['release_date'] as String?),
        );
        scheduled++;
      } catch (e) {
        debugPrint('Error rescheduling release notification: $e');
      }
    }
    return scheduled;
  }

  Future<void> cancelAllNotifications() async {
    if (!_initialized) await initialize();
    await _notifications.cancelAll();
  }

  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    if (!_initialized) await initialize();
    return await _notifications.pendingNotificationRequests();
  }

  // ===== READING REMINDER METHODS =====

  /// Days of one-shot reading reminders kept scheduled ahead. Reminders are
  /// not OS-repeating so today's can be skipped once the book has been read;
  /// the window is refilled every time the app opens or a session is saved.
  static const int readingReminderWindowDays = 60;

  // Pending reminder budget across all books, leaving room for release and
  // championship notifications: Android caps an app at 500 alarms, iOS keeps
  // at most 64 pending notifications.
  static const int _androidMaxReadingReminders = 400;
  static const int _iosMaxReadingReminders = 48;

  /// Times at which the daily reading reminder should fire, starting today.
  /// Today is skipped when its time has passed or the book was read today.
  static List<DateTime> readingReminderDates({
    required DateTime now,
    required int hour,
    required int minute,
    required bool readToday,
    int days = readingReminderWindowDays,
  }) {
    final dates = <DateTime>[];
    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(
        now.year,
        now.month,
        now.day + offset,
        hour,
        minute,
      );
      if (offset == 0 && (readToday || !date.isAfter(now))) continue;
      dates.add(date);
    }
    return dates;
  }

  Future<int> _readingRemindersQueue = Future.value(0);

  /// Reschedules reading reminders after reading activity (chrono, "read
  /// today", logged/edited sessions) or when the app comes back to the
  /// foreground. Safe to call from any platform; errors are only logged.
  /// Pass [canRequestPermission] false when no activity is showing (e.g. from
  /// the home widget), so the exact-alarm permission is only checked.
  Future<void> refreshReadingReminders({
    bool canRequestPermission = true,
  }) async {
    if (kIsWeb ||
        (defaultTargetPlatform != TargetPlatform.android &&
            defaultTargetPlatform != TargetPlatform.iOS)) {
      return;
    }
    try {
      await scheduleReadingReminders(
        canRequestPermission: canRequestPermission,
      );
    } catch (e) {
      debugPrint('❌ Error refreshing reading reminders: $e');
    }
  }

  /// Schedules daily reading reminder notifications.
  /// Returns the number of books for which reminders were scheduled (0 if disabled).
  Future<int> scheduleReadingReminders({bool canRequestPermission = true}) {
    final run = _readingRemindersQueue
        .catchError((_) => 0)
        .then((_) => _scheduleReadingReminders(canRequestPermission));
    _readingRemindersQueue = run;
    return run;
  }

  Future<int> _scheduleReadingReminders(bool canRequestPermission) async {
    if (!_initialized) await initialize();

    final prefs = await SharedPreferences.getInstance();
    final enabled = prefs.getBool(prefReadingReminderEnabled) ?? false;

    // Cancel all existing reading reminders first
    await cancelAllReadingReminders();

    if (!enabled) {
      debugPrint('📖 Reading reminders disabled, all canceled');
      return 0;
    }

    final hour = prefs.getInt(prefReadingReminderHour) ?? 21;
    final minute = prefs.getInt(prefReadingReminderMinute) ?? 0;
    final allBooks = prefs.getBool(prefReadingReminderAllBooks) ?? true;

    try {
      final db = await DatabaseHelper.instance.database;
      final repository = BookRepository(db);
      final startedBooks = await repository.getStartedBooks();

      debugPrint(
        '📖 Found ${startedBooks.length} started book(s) in DB, allBooks=$allBooks',
      );

      if (startedBooks.isEmpty) {
        debugPrint('📖 No started books found for reading reminders');
        return 0;
      }

      final booksToRemind =
          (allBooks ? startedBooks : [startedBooks.first])
              .where((b) => b.bookId != null)
              .toList();
      if (booksToRemind.isEmpty) return 0;

      final now = tz.TZDateTime.now(tz.local);
      final readToday = await ReadingSessionRepository(
        db,
      ).getBookIdsReadOn(DateTime(now.year, now.month, now.day));

      final maxReminders =
          defaultTargetPlatform == TargetPlatform.iOS
              ? _iosMaxReadingReminders
              : _androidMaxReadingReminders;
      final days = (maxReminders ~/ booksToRemind.length).clamp(
        1,
        readingReminderWindowDays,
      );

      final hasExactAlarmPermission =
          canRequestPermission
              ? await requestExactAlarmPermission()
              : await _hasExactAlarmPermission();
      final scheduledIds = <String>[];

      for (final book in booksToRemind) {
        final bookId = book.bookId!;
        final dates = readingReminderDates(
          now: now,
          hour: hour,
          minute: minute,
          readToday: readToday.contains(bookId),
          days: days,
        );
        for (final date in dates) {
          final id = _readingReminderId(bookId, date);
          await _scheduleReadingReminder(
            notificationId: id,
            bookId: bookId,
            bookTitle: book.name ?? 'Unknown',
            scheduledDate: tz.TZDateTime(
              tz.local,
              date.year,
              date.month,
              date.day,
              date.hour,
              date.minute,
            ),
            exact: hasExactAlarmPermission,
          );
          scheduledIds.add(id.toString());
        }
      }

      // Store scheduled notification IDs for reliable cancellation later
      await prefs.setStringList(prefReadingReminderIds, scheduledIds);

      debugPrint(
        '📖 Scheduled ${scheduledIds.length} reading reminder(s) for '
        '${booksToRemind.length} book(s) at $hour:${minute.toString().padLeft(2, '0')}'
        ' (already read today: ${readToday.length})',
      );
      return booksToRemind.length;
    } catch (e) {
      debugPrint('❌ Error scheduling reading reminders: $e');
      return 0;
    }
  }

  /// Unique per book and calendar day, so rescheduling replaces rather than
  /// duplicates. Stays below the championship ID range offset by bookId.
  int _readingReminderId(int bookId, DateTime date) =>
      _readingReminderDailyBaseId +
      bookId * 400 +
      (date.difference(DateTime(date.year)).inHours / 24).round();

  /// Schedule a single one-shot reading reminder for a specific book
  Future<void> _scheduleReadingReminder({
    required int notificationId,
    required int bookId,
    required String bookTitle,
    required tz.TZDateTime scheduledDate,
    required bool exact,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'reading_reminders',
      'Reading Reminders',
      channelDescription: 'Daily reminders to track your reading progress',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      actions: <AndroidNotificationAction>[
        const AndroidNotificationAction(
          'yes',
          'Yes',
          showsUserInterface: false,
          cancelNotification: true,
        ),
      ],
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    try {
      await _notifications.zonedSchedule(
        notificationId,
        _readingReminderTitleBuilder?.call(bookTitle) ??
            'Have you read today?: $bookTitle',
        'Tap to open book details',
        scheduledDate,
        notificationDetails,
        androidScheduleMode:
            exact
                ? AndroidScheduleMode.exactAllowWhileIdle
                : AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: 'reading_reminder_$bookId',
      );
    } catch (e) {
      debugPrint('❌ Error scheduling reading reminder for book $bookId: $e');
    }
  }

  /// Cancel all reading reminder notifications
  Future<void> cancelAllReadingReminders() async {
    if (!_initialized) await initialize();

    // Cancel by stored IDs (reliable on all Android versions)
    final prefs = await SharedPreferences.getInstance();
    for (final idStr in prefs.getStringList(prefReadingReminderIds) ?? []) {
      final id = int.tryParse(idStr);
      if (id != null) await _notifications.cancel(id);
    }
    await prefs.remove(prefReadingReminderIds);

    // Legacy repeating reminders (one per book at 100000 + bookId)
    for (final idStr in prefs.getStringList(prefReadingReminderBookIds) ?? []) {
      final bookId = int.tryParse(idStr);
      if (bookId != null) {
        await _notifications.cancel(_readingReminderBaseId + bookId);
      }
    }
    await prefs.remove(prefReadingReminderBookIds);

    // Also scan pending notifications as fallback (catches any stragglers)
    final pendingNotifications =
        await _notifications.pendingNotificationRequests();
    for (final notification in pendingNotifications) {
      if (notification.payload != null &&
          notification.payload!.startsWith('reading_reminder_')) {
        await _notifications.cancel(notification.id);
      }
    }
    debugPrint('📖 Canceled all reading reminder notifications');
  }

  static DateTime nextChampionshipReminderDate({
    required DateTime now,
    required int hour,
    required int minute,
  }) {
    var scheduledDate = DateTime(now.year, now.month, 1, hour, minute);
    if (!scheduledDate.isAfter(now)) {
      scheduledDate = DateTime(now.year, now.month + 1, 1, hour, minute);
    }
    return scheduledDate;
  }

  Future<void> scheduleChampionshipReminder() async {
    if (!_initialized) await initialize();

    final prefs = await SharedPreferences.getInstance();
    await _notifications.cancel(_championshipReminderId);
    if (!(prefs.getBool(prefChampionshipReminderEnabled) ?? false)) return;

    final hour = prefs.getInt(prefChampionshipReminderHour) ?? 21;
    final minute = prefs.getInt(prefChampionshipReminderMinute) ?? 0;
    final now = tz.TZDateTime.now(tz.local);
    final nextDate = nextChampionshipReminderDate(
      now: now,
      hour: hour,
      minute: minute,
    );
    final scheduledDate = tz.TZDateTime(
      tz.local,
      nextDate.year,
      nextDate.month,
      nextDate.day,
      nextDate.hour,
      nextDate.minute,
    );

    const androidDetails = AndroidNotificationDetails(
      'championship_reminders',
      'Championship Reminders',
      channelDescription: 'Monthly reminders for the book championship',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    final hasExactAlarmPermission = await requestExactAlarmPermission();

    await _notifications.zonedSchedule(
      _championshipReminderId,
      'Book championship reminder',
      'Review this month’s book championship',
      scheduledDate,
      const NotificationDetails(android: androidDetails, iOS: iosDetails),
      androidScheduleMode:
          hasExactAlarmPermission
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfMonthAndTime,
      payload: 'championship_reminder',
    );
  }

  Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    if (!_initialized) await initialize();

    const androidDetails = AndroidNotificationDetails(
      'general',
      'General Notifications',
      channelDescription: 'General app notifications',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      id,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
