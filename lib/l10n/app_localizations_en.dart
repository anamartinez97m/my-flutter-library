// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_title => 'My Book Vault';

  @override
  String get home => 'Home';

  @override
  String get statistics => 'Statistics';

  @override
  String get random => 'Random';

  @override
  String get settings => 'Settings';

  @override
  String get search_by_title => 'Title';

  @override
  String get search_by_isbn => 'ISBN';

  @override
  String get search_by_author => 'Author';

  @override
  String get search_by_genre => 'Genre';

  @override
  String get search_by_editorial => 'Editorial';

  @override
  String get search_label => 'Search';

  @override
  String get search_hint => 'Search for books...';

  @override
  String get add_book => 'Add Book';

  @override
  String get edit_book => 'Edit Book';

  @override
  String get delete_book => 'Delete Book';

  @override
  String get unknown_title => 'Unknown Title';

  @override
  String get book_name => 'Book Name';

  @override
  String get isbn => 'ISBN';

  @override
  String isbn_with_colon(Object isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String get author => 'Author';

  @override
  String author_with_colon(Object author) {
    return 'Author: $author';
  }

  @override
  String get saga => 'Saga';

  @override
  String get saga_universe => 'Saga Universe';

  @override
  String saga_with_colon(Object saga) {
    return 'Saga: $saga';
  }

  @override
  String get saga_number => 'Saga Number';

  @override
  String get pages => 'Pages';

  @override
  String get publication_year => 'Publication Year';

  @override
  String get editorial => 'Editorial';

  @override
  String get genre => 'Genre';

  @override
  String genre_with_colon(Object genre) {
    return 'Genre: $genre';
  }

  @override
  String get place => 'Place';

  @override
  String get format => 'Format';

  @override
  String format_with_colon(Object format) {
    return 'Format: $format';
  }

  @override
  String get format_saga => 'Format Saga';

  @override
  String get status => 'Reading Status';

  @override
  String get loaned => 'Loaned';

  @override
  String get date_created => 'Created Date';

  @override
  String language_with_colon(Object language) {
    return 'Language: $language';
  }

  @override
  String get my_rating => 'My Rating';

  @override
  String get times_read => 'Times Read';

  @override
  String get date_started_reading => 'Date Started Reading';

  @override
  String get date_finished_reading => 'Date Finished Reading';

  @override
  String get my_review => 'My Review';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get clear => 'Clear';

  @override
  String get apply => 'Apply';

  @override
  String get delete => 'Delete';

  @override
  String get add => 'Add';

  @override
  String get duration_label => 'Duration';

  @override
  String get enter_valid_number => 'Please enter a valid number (1 or greater)';

  @override
  String get import_csv => 'Import from CSV';

  @override
  String get export_csv => 'Export to CSV';

  @override
  String get download_csv_import_template => 'Download CSV import template';

  @override
  String csv_template_saved(Object path) {
    return 'CSV import template saved to $path';
  }

  @override
  String error_downloading_csv_template(Object error) {
    return 'Error downloading CSV template: $error';
  }

  @override
  String get create_backup => 'Create Backup';

  @override
  String get backup_canceled => 'Backup Canceled';

  @override
  String backup_created_successfully(Object backup_path) {
    return 'Backup created successfully!\n $backup_path';
  }

  @override
  String get replace_database => 'Replace Database';

  @override
  String get database_restored_successfully =>
      'Database restored successfully!';

  @override
  String import_backup_error(Object error) {
    return 'Error importing backup: $error';
  }

  @override
  String error_importing_backup(Object error) {
    return 'Error importing backup: $error';
  }

  @override
  String get import_backup => 'Import Backup';

  @override
  String get import_database_backup => 'Import Database Backup';

  @override
  String get import_backup_confirmation =>
      'This will replace your current database with the backup. All current data will be lost. Are you sure?';

  @override
  String get select_backup_file => 'Select backup file';

  @override
  String get delete_all_data => 'Delete All Data';

  @override
  String get creating_backup => 'Creating Backup...';

  @override
  String get importing_books => 'Importing Books...';

  @override
  String get importing_backup => 'Importing Backup...';

  @override
  String get deleting_all_data => 'Deleting All Data...';

  @override
  String get delete_all_data_confirmation =>
      'This will permanently delete ALL books from your library. This action cannot be undone!\n\nAre you sure you want to continue?';

  @override
  String deleted_books(Object count) {
    return 'Deleted $count books successfully';
  }

  @override
  String error_creating_backup(Object error) {
    return 'Error creating backup: $error';
  }

  @override
  String error_importing_csv(Object error) {
    return 'Error importing CSV: $error';
  }

  @override
  String error_deleting_data(Object error) {
    return 'Error deleting data: $error';
  }

  @override
  String import_completed(Object importedCount, Object skippedCount) {
    return 'Import completed!\nImported: $importedCount books\nSkipped: $skippedCount rows';
  }

  @override
  String get import_completed_with_duplicates =>
      'Import completed with duplicates!';

  @override
  String imported_books(Object importedCount) {
    return 'Imported: $importedCount books';
  }

  @override
  String skipped_rows(Object skippedCount) {
    return 'Skipped: $skippedCount rows';
  }

  @override
  String duplicates_found(Object duplicateCount) {
    return 'Duplicates found: $duplicateCount books';
  }

  @override
  String get duplicate_books_not_imported => 'Duplicate books (not imported):';

  @override
  String get books_already_exist =>
      'These books already exist in your library. You can add them manually if needed.';

  @override
  String more_books(Object count) {
    return '... and $count more';
  }

  @override
  String get ok => 'OK';

  @override
  String get permanently_delete_all_books_from_the_database =>
      'Permanently delete all books from the database';

  @override
  String get light_theme_colors => 'Light Theme Colors';

  @override
  String get dark_theme_colors => 'Dark Theme Colors';

  @override
  String get theme_mode => 'Theme Mode';

  @override
  String get create_database_backup => 'Create Database Backup';

  @override
  String get save_a_copy_of_your_library_database =>
      'Save a copy of your library database';

  @override
  String get manage_dropdown_values => 'Manage Dropdown Values';

  @override
  String get manage_dropdown_values_hint =>
      'Manage dropdown values for status, language, place, format, and format saga.';

  @override
  String get import_from_csv_hint =>
      'Custom CSV columns: Title, Author, ISBN, ASIN, Saga, N_Saga, Saga Universe, Format Saga, Status, Editorial, Language, Place, Format, Genre, Pages, Original Publication Year, Loaned, Date Read Initial, Date Read Final, Read Count, My Rating, My Review, Notes, Price, Release Date, Is Bundle, Bundle Count, TBR, Is Tandem, Cover URL, Description, Created At, Acquired Date';

  @override
  String get import_from_csv_tbreleased =>
      'For unreleased books use status tb_released';

  @override
  String get import_from_csv => 'Import book from CSV';

  @override
  String get import_from_csv_file => 'Import books from a CSV file';

  @override
  String get restore_a_copy_of_your_library_database =>
      'Restore a copy of your library database';

  @override
  String get theme => 'Theme';

  @override
  String get theme_light => 'Light';

  @override
  String get theme_dark => 'Dark';

  @override
  String get theme_system => 'Set by system';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get total_books => 'Total Books';

  @override
  String get latest_book_added => 'Latest Book Added';

  @override
  String get books_by_status => 'Books by Status';

  @override
  String get books_by_language => 'Books by Language';

  @override
  String get books_by_format => 'Books by Format';

  @override
  String get no_books_in_database => 'No books in the database';

  @override
  String get top_10_editorials => 'Top 10 Editorials';

  @override
  String get top_10_authors => 'Top 10 Authors';

  @override
  String get get_random_book => 'Get Random Book';

  @override
  String get filters => 'Filters';

  @override
  String get any => 'Any';

  @override
  String get confirm_delete => 'Are you sure you want to delete this book?';

  @override
  String get confirm_delete_all =>
      'This will permanently delete ALL books from your library. This action cannot be undone!\\n\\nAre you sure you want to continue?';

  @override
  String get book_added_successfully => 'Book added successfully!';

  @override
  String get book_updated_successfully => 'Book updated successfully!';

  @override
  String get book_deleted_successfully => 'Book deleted successfully!';

  @override
  String get no_books_found => 'No books found';

  @override
  String get no_data => 'No data';

  @override
  String get reading_information => 'Reading Information (Optional)';

  @override
  String get add_read => 'Add Read';

  @override
  String get tap_hearts_to_rate => 'Tap hearts to rate (tap again for half)';

  @override
  String get top_5_genres => 'Top 5 Genres';

  @override
  String get about_box_children =>
      'Aplicación desarrollada con Flutter/Dart.\n Permite gestionar tu biblioteca personal y recibir recomendaciones de lectura personalizadas.';

  @override
  String get sort_and_filter => 'Sort & Filter';

  @override
  String get empty => 'Empty';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get isbn_asin => 'ISBN/ASIN';

  @override
  String get bundle => 'Bundle';

  @override
  String get part_of_bundle => 'Part of bundle';

  @override
  String get tandem => 'Tandem';

  @override
  String get saga_format_without_saga => 'Saga Format Without Saga';

  @override
  String get saga_format_without_n_saga => 'Saga Format Without N_Saga';

  @override
  String get saga_without_format_saga => 'Saga Without Format Saga';

  @override
  String get publication_year_empty => 'Publication Year';

  @override
  String get rating_filter => 'Rating';

  @override
  String pages_with_colon(Object pages) {
    return 'Pages: $pages';
  }

  @override
  String get max_tbr_books_description =>
      'Maximum number of books you can mark as \'To Be Read\' at once:';

  @override
  String max_tbr_books_subtitle(Object tbrLimit) {
    return 'Maximum books in \'To Be Read\': $tbrLimit';
  }

  @override
  String get set_tbr_limit => 'Set TBR Limit';

  @override
  String get tbr_limit => 'TBR Limit';

  @override
  String get books => 'books';

  @override
  String get please_enter_valid_number =>
      'Please enter a valid number greater than 0';

  @override
  String get maximum_limit_200_books => 'Maximum limit is 200 books';

  @override
  String get range_1_200_books => 'Range: 1-200 books';

  @override
  String get this_is_a_bundle => 'This is a bundle';

  @override
  String get check_if_this_book_contains_multiple_books =>
      'Check if this book contains multiple books in one volume';

  @override
  String get number_of_books_in_bundle => 'Number of Books in Bundle';

  @override
  String get bundle_count_input_hint =>
      'Use the buttons or tap the number to enter a custom amount.';

  @override
  String get view_all_bundle_books => 'View all books';

  @override
  String show_more_bundle_volumes(int count) {
    return 'Show more volumes ($count remaining)';
  }

  @override
  String get saga_numbers_optional => 'Saga Numbers (optional)';

  @override
  String get saga_number_n_saga => 'Saga Number (N_Saga)';

  @override
  String get book_title => 'Book Title';

  @override
  String get authors => 'Author(s)';

  @override
  String get original_publication_year => 'Original Publication Year';

  @override
  String get started => 'Started';

  @override
  String get finished => 'Finished';

  @override
  String get search_books_by_title => 'Search books by title';

  @override
  String get stop_timer => 'Stop Timer';

  @override
  String get do_you_want_to_stop_the_reading_timer =>
      'Do you want to stop the reading timer?';

  @override
  String get stop => 'Stop';

  @override
  String get timer_is_running => 'Timer is Running';

  @override
  String get exit => 'Exit';

  @override
  String get start => 'Start';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get stop_save => 'Stop & Save';

  @override
  String get quick_add => 'Quick Add';

  @override
  String add_book_s(Object count) {
    return 'Add $count Book(s)';
  }

  @override
  String get bundle_book_details => 'Bundle Book Details';

  @override
  String select_label(Object label) {
    return 'Select $label';
  }

  @override
  String get full_date => 'Full Date';

  @override
  String get year_only => 'Year Only';

  @override
  String get add_session => 'Add Session';

  @override
  String get enter_year => 'Enter Year';

  @override
  String get please_enter_valid_year => 'Please enter a valid year';

  @override
  String get edit => 'Edit';

  @override
  String get close => 'Close';

  @override
  String get proceed => 'Proceed';

  @override
  String get create => 'Create';

  @override
  String get confirm => 'Confirm';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get warning => 'Warning';

  @override
  String get info => 'Information';

  @override
  String get loading => 'Loading';

  @override
  String get search => 'Search';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get reset => 'Reset';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get stop_timer_question => 'Stop Timer?';

  @override
  String get confirm_restore => 'Confirm Restore';

  @override
  String get confirm_restore_message =>
      'This will replace your current database. Make sure you have a backup!';

  @override
  String get restore => 'Restore';

  @override
  String get add_another => 'Add Another';

  @override
  String get go_to_home => 'Go to Home';

  @override
  String get missing_information => 'Missing Information';

  @override
  String get enable_release_notification => 'Enable Release Notification';

  @override
  String get add_to_tbr => 'Add to TBR (To Be Read)';

  @override
  String get tbr_limit_reached => 'TBR Limit Reached';

  @override
  String get mark_as_tandem_book => 'Mark as Tandem Book';

  @override
  String get scan_isbn => 'Scan ISBN';

  @override
  String get customize_home_filters => 'Customize Home Filters';

  @override
  String get normal_filters => 'Normal filters';

  @override
  String get advanced_filters => 'Advanced filters';

  @override
  String get select_all => 'Select All';

  @override
  String get clear_all => 'Clear All';

  @override
  String books_removed_from_tbr(Object bookName) {
    return '$bookName removed from TBR';
  }

  @override
  String error_occurred(Object error) {
    return 'Error: $error';
  }

  @override
  String tbr_books_count(Object count) {
    return '$count';
  }

  @override
  String get no_books_from_decade => 'No books read from this decade';

  @override
  String decade_book_count(Object decade, Object totalCount) {
    return '$decade ($totalCount books)';
  }

  @override
  String get import_from_goodreads => 'Import from Goodreads';

  @override
  String get import_all_books => 'Import all books';

  @override
  String get import_books_from_tag => 'Import books from a specific tag';

  @override
  String add_dropdown_value(Object valueType) {
    return 'Add $valueType';
  }

  @override
  String edit_dropdown_value(Object valueType) {
    return 'Edit $valueType';
  }

  @override
  String get cannot_delete => 'Cannot Delete';

  @override
  String get delete_value => 'Delete Value';

  @override
  String get replace_with_existing_value => 'Replace with existing value';

  @override
  String get create_new_value => 'Create new value';

  @override
  String get delete_completely => 'Delete completely (may fail)';

  @override
  String get new_year_challenge => 'New Year Challenge';

  @override
  String edit_year_challenge(Object year) {
    return 'Edit $year Challenge';
  }

  @override
  String get delete_challenge => 'Delete Challenge';

  @override
  String get year_challenges => 'Year Challenges';

  @override
  String best_book_of_year(Object year) {
    return 'Best Book of $year';
  }

  @override
  String get best_book_competition => 'Best Book Competition';

  @override
  String get winner => 'Winner';

  @override
  String get nominees => 'Nominees';

  @override
  String get tournament_tree => 'Tournament Tree';

  @override
  String get quarterly_winners => 'Quarterly Winners';

  @override
  String get semifinals => 'Semifinals';

  @override
  String get last => 'Last';

  @override
  String get monthly_winners => 'Monthly Winners';

  @override
  String no_books_read_year(Object year) {
    return 'No books read in $year';
  }

  @override
  String get no_competition_data => 'No competition data available';

  @override
  String error_loading_competition(Object error) {
    return 'Error loading competition data: $error';
  }

  @override
  String get update_available_title => 'Update Available';

  @override
  String get update_available_message =>
      'A new version of My Book Vault is available. Update now to get the latest features and improvements.';

  @override
  String get update_now => 'Update';

  @override
  String get update_later => 'Later';

  @override
  String get admin_mode => 'Admin Mode';

  @override
  String get admin_mode_subtitle =>
      'Enable advanced features like admin CSV import';

  @override
  String get admin_csv_import => 'Admin CSV Import';

  @override
  String get admin_csv_import_subtitle =>
      'Review and edit each book before importing';

  @override
  String get admin_bundle_csv_import => 'Admin Bundle CSV Import';

  @override
  String get admin_bundle_csv_import_subtitle =>
      'Import and review individual books within bundles';

  @override
  String get default_values => 'Default Values';

  @override
  String get default_values_subtitle =>
      'TBR Limit, Sort Order, Home Filters, Card Fields';

  @override
  String get import_export => 'Import/Export';

  @override
  String get import_export_subtitle => 'CSV & Database Backup';

  @override
  String get customize_home_filters_subtitle =>
      'Select which filters to show in the home screen';

  @override
  String get customize_card_fields => 'Customize Card Fields';

  @override
  String get customize_card_fields_subtitle =>
      'Select which data to show in book cards';

  @override
  String fields_selected(Object count) {
    return '$count fields selected';
  }

  @override
  String get default_sort_order => 'Default Sort Order';

  @override
  String get default_sort_order_subtitle =>
      'Set the default order for your book list';

  @override
  String get sort_by => 'Sort By';

  @override
  String get date_added => 'Date Added';

  @override
  String get ascending => 'Ascending';

  @override
  String get descending => 'Descending';

  @override
  String get export_to_csv => 'Export to CSV';

  @override
  String get export_to_excel => 'Export to Excel';

  @override
  String get preparing_csv_export => 'Preparing CSV export...';

  @override
  String get no_books_to_export => 'No books to export';

  @override
  String get export_canceled => 'Export canceled';

  @override
  String exported_books(Object count, Object path) {
    return 'Exported $count books to:\n$path';
  }

  @override
  String error_exporting_csv(Object error) {
    return 'Error exporting to CSV: $error';
  }

  @override
  String get permission_required => 'Permission Required';

  @override
  String get storage_permission_backup =>
      'Storage permission is needed to create backups. Would you like to grant permission?';

  @override
  String get storage_permission_export =>
      'Storage permission is needed to export CSV files. Would you like to grant permission?';

  @override
  String get grant_permission => 'Grant Permission';

  @override
  String get select_folder_save_backup => 'Select folder to save backup';

  @override
  String get select_csv_file => 'Select CSV file';

  @override
  String get select_folder_save_csv => 'Select folder to save CSV';

  @override
  String get select_folder_save_excel_csv => 'Select folder to save Excel CSV';

  @override
  String get please_select_csv_file => 'Please select a CSV file';

  @override
  String get importing_books_from_csv => 'Importing books from CSV...';

  @override
  String get import_completed_title => 'Import Completed';

  @override
  String import_result_message(
    Object imported,
    Object updated,
    Object skipped,
  ) {
    return 'Imported: $imported books\nUpdated: $updated books\nSkipped: $skipped rows';
  }

  @override
  String get select_tag => 'Select tag';

  @override
  String get deleting_all_books => 'Deleting all books...';

  @override
  String get goodreads_csv_hint =>
      'Goodreads CSV columns: Title, Author, ISBN13, ASIN, My Rating, Publisher, Binding, Number of Pages, Original Publication Year, Date Read, Date Added, Bookshelves, Exclusive Shelf, My Review, Read Count. Books must have \"owned\" or \"read-loaned\" in bookshelves to be imported';

  @override
  String get manage_rating_field_names => 'Manage Rating Field Names';

  @override
  String get manage_rating_field_names_subtitle =>
      'Add, edit, or remove rating criterion names';

  @override
  String get manage_club_names => 'Manage Club Names';

  @override
  String get manage_club_names_subtitle => 'Rename or delete reading clubs';

  @override
  String get theme_main => 'Main';

  @override
  String get theme_ocean => 'Ocean';

  @override
  String get theme_royal => 'Royal';

  @override
  String get warm_earth => 'Warm Earth';

  @override
  String get vibrant_sunset => 'Vibrant Sunset';

  @override
  String get soft_pastel => 'Soft Pastel';

  @override
  String get deep_ocean => 'Deep Ocean';

  @override
  String get custom => 'Custom';

  @override
  String get mystic_purple => 'Mystic Purple';

  @override
  String get deep_sea => 'Deep Sea';

  @override
  String get warm_autumn => 'Warm Autumn';

  @override
  String get edit_custom_light_palette => 'Edit Custom Light Palette';

  @override
  String get edit_custom_dark_palette => 'Edit Custom Dark Palette';

  @override
  String get primary => 'Primary';

  @override
  String get secondary => 'Secondary';

  @override
  String get tertiary => 'Tertiary';

  @override
  String get pick_a_color => 'Pick a Color';

  @override
  String get pick_a_custom_color => 'Pick a Custom Color';

  @override
  String get hue => 'Hue';

  @override
  String get application_name => 'My Book Vault';

  @override
  String get application_legalese =>
      '© 2025 Ana Martínez Montañez. All rights reserved.';

  @override
  String get books_by_decade => 'Books by Decade';

  @override
  String get decade_label => 'Decade: ';

  @override
  String get re_read_books => 'Re-read Books';

  @override
  String get authors_title => 'Authors';

  @override
  String get saga_completion => 'Saga Completion';

  @override
  String get books_by_saga => 'Books by Saga';

  @override
  String get books_by_year => 'Books by Year';

  @override
  String get reading_status_required => 'Reading Status *';

  @override
  String get status_is_required => 'Status is required';

  @override
  String get add_rating_criterion => 'Add Rating Criterion';

  @override
  String get no_books_match_filters => 'No books match the selected filters';

  @override
  String get specific_number_of_books => 'Specific number of books';

  @override
  String get unknown_show_as_question => 'Unknown (show as \"?\")';

  @override
  String get for_sagas_unknown_length =>
      'For sagas with unknown or variable length';

  @override
  String get continue_label => 'Continue';

  @override
  String confirm_delete_value(Object value) {
    return 'Are you sure you want to delete \"$value\"?';
  }

  @override
  String get this_will_fail_constraint =>
      'This will fail if database constraints prevent it';

  @override
  String get field_name => 'Field Name';

  @override
  String get add_rating_field_name => 'Add Rating Field Name';

  @override
  String get edit_rating_field_name => 'Edit Rating Field Name';

  @override
  String get delete_rating_field_name => 'Delete Rating Field Name';

  @override
  String field_name_already_exists(Object name) {
    return 'Field name \"$name\" already exists';
  }

  @override
  String added_value(Object value) {
    return 'Added \"$value\"';
  }

  @override
  String error_adding_field_name(Object error) {
    return 'Error adding field name: $error';
  }

  @override
  String updated_value(Object oldValue, Object newValue) {
    return 'Updated \"$oldValue\" to \"$newValue\"';
  }

  @override
  String error_updating_field_name(Object error) {
    return 'Error updating field name: $error';
  }

  @override
  String confirm_delete_field(Object name) {
    return 'Are you sure you want to delete \"$name\"?';
  }

  @override
  String field_used_in_ratings(Object count) {
    return 'This field is used in $count rating(s). They will be deleted.';
  }

  @override
  String deleted_value(Object value) {
    return 'Deleted \"$value\"';
  }

  @override
  String error_deleting_field_name(Object error) {
    return 'Error deleting field name: $error';
  }

  @override
  String get about_rating_fields => 'About Rating Fields';

  @override
  String get about_rating_fields_description =>
      'These are the criterion names available when rating books. You can add custom names, edit existing ones, and set a percentage weight for each field. When weights are configured and sum to 100%, the general rating will be calculated as a weighted average.';

  @override
  String get no_rating_field_names => 'No rating field names yet';

  @override
  String get default_suggestion => 'Default suggestion';

  @override
  String get add_field_name => 'Add Field Name';

  @override
  String get edit_weight => 'Edit Weight';

  @override
  String get rating_field_weight => 'Weight';

  @override
  String get weight_range_hint => 'Enter a value from 0 to 100';

  @override
  String get weight_saved => 'Weight saved';

  @override
  String total_weight(int weight) {
    return 'Total: $weight%';
  }

  @override
  String get weight_must_sum_to_100 =>
      'Must sum to 100% to activate weighted rating';

  @override
  String get weights_not_configured => 'No weights set — using simple average';

  @override
  String get rename_club => 'Rename Club';

  @override
  String get club_name => 'Club Name';

  @override
  String get rename => 'Rename';

  @override
  String get delete_club => 'Delete Club';

  @override
  String delete_club_message(Object clubName, Object count, Object bookWord) {
    return 'Delete \"$clubName\"?\n\nThis will remove $count $bookWord from this club.';
  }

  @override
  String club_already_exists(Object name) {
    return 'Club \"$name\" already exists';
  }

  @override
  String renamed_club(Object oldName, Object newName) {
    return 'Renamed \"$oldName\" to \"$newName\"';
  }

  @override
  String error_renaming_club(Object error) {
    return 'Error renaming club: $error';
  }

  @override
  String error_deleting_club(Object error) {
    return 'Error deleting club: $error';
  }

  @override
  String get no_clubs_yet => 'No clubs yet';

  @override
  String get add_books_to_clubs_hint => 'Add books to clubs from book details';

  @override
  String get book_word => 'book';

  @override
  String get books_word => 'books';

  @override
  String get target_books_required => 'Target Books *';

  @override
  String get target_pages_optional => 'Target Pages (optional)';

  @override
  String get notes_optional => 'Notes (optional)';

  @override
  String get notes_hint => 'Any notes about this challenge';

  @override
  String get custom_challenges => 'Custom Challenges';

  @override
  String get custom_challenges_hint =>
      'Add custom reading goals (e.g., \"Read 5 classics\", \"Finish 3 series\")';

  @override
  String get goal_name => 'Goal name';

  @override
  String get goal_name_hint => 'e.g., Read 5 classics';

  @override
  String get target => 'Target';

  @override
  String get unit => 'Unit';

  @override
  String get unit_hint => 'e.g., books, chapters, pages';

  @override
  String get enter_valid_target_books => 'Please enter valid target books';

  @override
  String get enter_valid_target_or_custom =>
      'Please enter valid target books or add custom challenges';

  @override
  String get challenge_created => 'Challenge created successfully!';

  @override
  String error_creating_challenge(Object error) {
    return 'Error creating challenge: $error';
  }

  @override
  String get challenge_updated => 'Challenge updated successfully!';

  @override
  String error_updating_challenge(Object error) {
    return 'Error updating challenge: $error';
  }

  @override
  String confirm_delete_challenge(Object year) {
    return 'Are you sure you want to delete the $year challenge?';
  }

  @override
  String get challenge_deleted => 'Challenge deleted';

  @override
  String error_deleting_challenge(Object error) {
    return 'Error deleting challenge: $error';
  }

  @override
  String get current_progress => 'Current Progress';

  @override
  String get update => 'Update';

  @override
  String get challenge_progress_updated => 'Challenge progress updated!';

  @override
  String get current_label => 'Current';

  @override
  String get books_label => 'Books:';

  @override
  String get pages_label => 'Pages:';

  @override
  String get new_challenge => 'New Challenge';

  @override
  String get bundle_reading_sessions => 'Bundle Reading Sessions';

  @override
  String book_n(Object n) {
    return 'Book $n';
  }

  @override
  String session_n(Object n) {
    return 'Session $n';
  }

  @override
  String get no_reading_sessions => 'No reading sessions';

  @override
  String get not_set => 'Not set';

  @override
  String get start_date => 'Start Date';

  @override
  String get end_date => 'End Date';

  @override
  String get started_reading => 'Started reading!';

  @override
  String get marked_as_finished => 'Marked as finished!';

  @override
  String get marked_as_read => 'Marked as read!';

  @override
  String error_refetching_metadata(Object error) {
    return 'Error refetching metadata: $error';
  }

  @override
  String get reading_history => 'Reading History';

  @override
  String get reading_sessions => 'Reading Sessions';

  @override
  String get no_reading_history => 'No reading history';

  @override
  String get no_sessions_recorded => 'No sessions recorded';

  @override
  String get description => 'Description';

  @override
  String get show_more => 'Show more';

  @override
  String get show_less => 'Show less';

  @override
  String get no_description_available => 'No description available';

  @override
  String get books_in_bundle => 'Books in Bundle';

  @override
  String get notes => 'Notes';

  @override
  String get price_label => 'Price';

  @override
  String get acquired_date => 'Acquired Date';

  @override
  String get select_acquired_date => 'Select acquisition date';

  @override
  String get original_book => 'Original Book';

  @override
  String get view_original => 'View Original';

  @override
  String get start_reading => 'Start Reading';

  @override
  String get mark_as_finished => 'Mark as Finished';

  @override
  String get mark_as_read => 'Mark as read';

  @override
  String get confirm_finish_title => 'Finish Reading';

  @override
  String get confirm_mark_read_title => 'Mark as Read';

  @override
  String get reading_clubs => 'Reading Clubs';

  @override
  String get add_to_club => 'Add to Club';

  @override
  String get new_club => 'New Club';

  @override
  String get enter_club_name => 'Enter club name';

  @override
  String get remove_from_club => 'Remove from club?';

  @override
  String removed_from_club(Object club) {
    return 'Removed from $club';
  }

  @override
  String added_to_club(Object club) {
    return 'Added to $club';
  }

  @override
  String total_bundles(Object count) {
    return 'Total bundles: $count';
  }

  @override
  String individual_books_created(Object count) {
    return '📚 Individual books created: $count';
  }

  @override
  String migration_failed(Object error) {
    return 'Migration failed: $error';
  }

  @override
  String get pages_empty => 'Pages Empty';

  @override
  String get is_bundle => 'Is Bundle';

  @override
  String get all_except_individual_bundle_books => 'Hide bundle books';

  @override
  String get is_tandem => 'Is Tandem';

  @override
  String get publication_year_empty_filter => 'Publication Year Empty';

  @override
  String get publication_date => 'Publication Date';

  @override
  String get read_count => 'Read Count';

  @override
  String get reading_progress => 'Reading Progress';

  @override
  String get enter_book_title => 'Enter book title';

  @override
  String get enter_author_names => 'Enter author name(s), separate with commas';

  @override
  String get select_month => 'Select Month';

  @override
  String get no_books_this_month => 'No books read this month';

  @override
  String get select_winner => 'Select Winner';

  @override
  String get confirm_selection => 'Confirm Selection';

  @override
  String get past_years_winners => 'Past Years Winners';

  @override
  String get no_past_winners => 'No past winners yet';

  @override
  String get import_from_tag => 'Import from Tag';

  @override
  String import_options(Object format) {
    return 'Import Options ($format)';
  }

  @override
  String get update_reading_progress => 'Update Reading Progress';

  @override
  String get percentage => 'Percentage';

  @override
  String get pages_label_short => 'Pages';

  @override
  String get progress_percentage => 'Progress (%)';

  @override
  String get current_page => 'Current Page';

  @override
  String total_pages(Object count) {
    return 'Total pages: $count';
  }

  @override
  String get percentage_cannot_exceed_100 => 'Percentage cannot exceed 100';

  @override
  String page_cannot_exceed(Object count) {
    return 'Page number cannot exceed $count';
  }

  @override
  String get progress_updated => 'Progress updated!';

  @override
  String get did_you_read_today => 'I have read today';

  @override
  String get did_you_read_this_book_today => 'Did you read this book today?';

  @override
  String get yes_label => 'YES';

  @override
  String get no_label => 'NO';

  @override
  String get marked_read_today => 'Marked as read today!';

  @override
  String get marked_not_read_today => 'Marked as not read today.';

  @override
  String get edit_reading_sessions => 'Edit Reading Sessions';

  @override
  String session_label(Object index) {
    return 'Session $index';
  }

  @override
  String get date_label => 'Date';

  @override
  String get time_hhmmss => 'Time (HH:MM)';

  @override
  String get duration_hint =>
      'Enter duration as: 1h 30m 5s, 90m, or just seconds';

  @override
  String get sessions_updated => 'Sessions updated!';

  @override
  String get add_reading_session => 'Add Reading Session';

  @override
  String get session_added => 'Session added!';

  @override
  String get reading_time => 'Reading Time';

  @override
  String get reading_time_details => 'Reading Time Details';

  @override
  String book_took_days(Object days, Object dayWord) {
    return 'This book took $days $dayWord to read.';
  }

  @override
  String calculation_method(Object method) {
    return 'Calculation Method: $method';
  }

  @override
  String days_with_time_tracking(Object count) {
    return 'Days with time tracking: $count';
  }

  @override
  String days_with_reading_flag(Object count) {
    return 'Days with reading flag only: $count';
  }

  @override
  String days_marked_as_read(Object count) {
    return 'Days marked as read: $count';
  }

  @override
  String start_date_label(Object date) {
    return 'Start date: $date';
  }

  @override
  String end_date_label(Object date) {
    return 'End date: $date';
  }

  @override
  String bundle_books_calculated(Object count) {
    return 'Bundle: $count books calculated';
  }

  @override
  String get confirm_delete_title => 'Confirm Delete';

  @override
  String get book_details => 'Book Details';

  @override
  String get fetching_cover => 'Fetching cover...';

  @override
  String get no_cover_image => 'No cover image';

  @override
  String get failed_to_load_image => 'Failed to load image';

  @override
  String get added_to_tbr => 'Added to TBR';

  @override
  String get removed_from_tbr => 'Removed from TBR';

  @override
  String get remove_from_tbr => 'Remove from TBR';

  @override
  String get add_to_tbr_short => 'Add to TBR';

  @override
  String get tap_to_update_progress => 'Tap to update progress';

  @override
  String get day_word => 'day';

  @override
  String get days_word => 'days';

  @override
  String get original_publication_year_label => 'Original Publication Year';

  @override
  String get original_publication_date_label => 'Original Publication Date';

  @override
  String get confirm_finish_message => 'Mark this book as finished?';

  @override
  String get confirm_mark_read_message => 'Mark this book as read?';

  @override
  String error_deleting_book(Object error) {
    return 'Error deleting book: $error';
  }

  @override
  String get refresh_metadata => 'Refresh metadata';

  @override
  String get tbr_list_subtitle => 'This book is in your TBR list';

  @override
  String get open_library => 'Open Library';

  @override
  String get google_books => 'Google Books';

  @override
  String get error_loading_bundle_books => 'Error loading bundle books';

  @override
  String get no_books_in_bundle => 'No books in bundle';

  @override
  String get no_status => 'No status';

  @override
  String get created_label => 'Created';

  @override
  String get bundle_timed_reading_sessions => 'Bundle Timed Reading Sessions';

  @override
  String get tbr_label => 'To Be Read';

  @override
  String get release_notification => 'Release Notification';

  @override
  String scheduled_for(Object date) {
    return 'Scheduled for $date';
  }

  @override
  String get my_rating_label => 'My Rating';

  @override
  String get fetching_description => 'Fetching description...';

  @override
  String total_reading_time(Object hours) {
    return 'Total reading time: $hours hours';
  }

  @override
  String get finish_book => 'Finish Book';

  @override
  String get rating_breakdown => 'Rating Breakdown';

  @override
  String get manual_rating => 'Manual rating';

  @override
  String get auto_calculated => 'Auto-calculated';

  @override
  String get read_today_check => 'Read today ✓';

  @override
  String copied_to_clipboard(Object value) {
    return 'Copied: $value';
  }

  @override
  String get tandem_books => 'Tandem Books';

  @override
  String get read_together_with => 'Read together with these books';

  @override
  String get no_tandem_books => 'No other tandem books in this saga';

  @override
  String get rate_reading_experience => 'Rate your reading experience:';

  @override
  String get no_rating_fields =>
      'No rating fields available. You can add them in Settings.';

  @override
  String get write_review_optional => 'Write a review (optional):';

  @override
  String get share_your_thoughts => 'Share your thoughts...';

  @override
  String get saga_completion_setup => 'Saga Completion Setup';

  @override
  String you_are_adding(Object name) {
    return 'You are adding: \"$name\"';
  }

  @override
  String get how_many_books_saga =>
      'How many books should this saga show in statistics?';

  @override
  String get saga_completion_explanation =>
      'The saga completion card will show \"X / Y\" where Y is the number you specify.';

  @override
  String get number_of_books => 'Number of books';

  @override
  String get examples => 'Examples:';

  @override
  String get value_label => 'Value';

  @override
  String get subtitle_label => 'Subtitle';

  @override
  String get value_added_successfully => 'Value added successfully';

  @override
  String get value_updated_successfully => 'Value updated successfully';

  @override
  String get value_deleted_successfully => 'Value deleted successfully';

  @override
  String get core_status_warning =>
      'Core status: Only the label will change, not the database value or logic.';

  @override
  String get core_format_saga_warning =>
      'Core format saga: Only the label can be changed, this value cannot be deleted.';

  @override
  String get core_status_cannot_delete =>
      'This is a core status value and cannot be deleted. The app logic depends on these values: Yes, No, Started, TBReleased, Abandoned, Repeated, and Standby.';

  @override
  String get core_format_saga_cannot_delete =>
      'This is a core format saga value and cannot be deleted. The app logic depends on these values: Standalone, Bilogy, Trilogy, Tetralogy, Pentalogy, Hexalogy, 6+, and Saga.';

  @override
  String get core_value_cannot_delete => 'Core value cannot be deleted';

  @override
  String get select_category => 'Select Category';

  @override
  String value_in_use(Object value, Object count) {
    return 'The value \"$value\" is used by $count book(s).';
  }

  @override
  String dropdown_usage_subtitle(Object count) {
    return 'Used by $count book(s)';
  }

  @override
  String get what_would_you_like_to_do => 'What would you like to do?';

  @override
  String get replace_with_existing => 'Replace with existing value';

  @override
  String get select_replacement => 'Select replacement';

  @override
  String get new_value => 'New value';

  @override
  String get delete_may_fail =>
      'This will fail if database constraints prevent it';

  @override
  String get please_select_replacement => 'Please select a replacement value';

  @override
  String get please_enter_new_value => 'Please enter a new value';

  @override
  String get year_label => 'Year';

  @override
  String get target_books => 'Target Books';

  @override
  String get target_pages => 'Target Pages';

  @override
  String get optional => 'optional';

  @override
  String get any_notes_about_challenge => 'Any notes about this challenge';

  @override
  String get add_custom_reading_goals =>
      'Add custom reading goals (e.g., \"Read 5 classics\", \"Finish 3 series\")';

  @override
  String get no_challenges_yet => 'No challenges yet';

  @override
  String get create_first_challenge => 'Create your first reading challenge!';

  @override
  String get field_name_hint => 'e.g., Romance, Action, Suspense';

  @override
  String updated_field_name(Object oldName, Object newName) {
    return 'Updated \"$oldName\" to \"$newName\"';
  }

  @override
  String confirm_delete_club(Object clubName, Object count) {
    return 'Delete \"$clubName\"?\n\nThis will remove $count book(s) from this club.';
  }

  @override
  String book_count_label(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'books',
      one: 'book',
    );
    return '$count $_temp0';
  }

  @override
  String get what_would_you_like_next => 'What would you like to do next?';

  @override
  String get reading_status => 'Reading Status';

  @override
  String get original_book_required =>
      'Original Book (required for Repeated status)';

  @override
  String get missing_required_fields => 'Missing Required Fields';

  @override
  String get please_fill_required_fields =>
      'Please fill in the following required fields:';

  @override
  String get tandem_requires_saga =>
      'Tandem books must have a Saga or Saga Universe.\n\nPlease fill in at least one of these fields to mark this book as Tandem.';

  @override
  String get search_original_book => 'Search for the original book...';

  @override
  String get original_book_is_required => 'Original book is required';

  @override
  String get asin => 'ASIN';

  @override
  String get search_or_add_author => 'Type to search or add new author';

  @override
  String get select_publisher => 'Select publisher';

  @override
  String get genres => 'Genre(s)';

  @override
  String get search_or_add_genre => 'Type to search or add new genre';

  @override
  String genres_added_from_series(String genres) {
    return 'Added genres from the saga/universe: $genres';
  }

  @override
  String get release_date => 'Release Date';

  @override
  String get select_release_date => 'Select release date';

  @override
  String get get_notified_when_released =>
      'Get notified when this book is released';

  @override
  String get notification_date_time => 'Notification Date & Time';

  @override
  String get publication_month => 'Month';

  @override
  String get publication_day => 'Day';

  @override
  String get notify_on_release_day => 'Release day';

  @override
  String get notify_one_day_before => '1 day before';

  @override
  String get notify_one_week_before => '1 week before';

  @override
  String get notification_after_release_warning =>
      'The notification is after the release date';

  @override
  String get select_notification_date => 'Select notification date and time';

  @override
  String get book_lists => 'Book Lists';

  @override
  String get mark_for_reading_list => 'Mark this book for your reading list';

  @override
  String tbr_limit_message(Object limit) {
    return 'You have reached your TBR limit of $limit books.\n\nPlease uncheck some books in the My Books screen to add more.';
  }

  @override
  String get mark_as_tandem => 'Mark as Tandem Book';

  @override
  String get tandem_description =>
      'Read together with other books in this saga';

  @override
  String get reading_information_optional => 'Reading Information (Optional)';

  @override
  String get rating => 'Rating';

  @override
  String get no_ratings_yet => 'No ratings yet';

  @override
  String get average => 'Average';

  @override
  String get criterion => 'Criterion';

  @override
  String get general_rating => 'General Rating';

  @override
  String get manual => 'manual';

  @override
  String get override_auto_calculation => 'Override auto-calculation';

  @override
  String get manually_set_rating => 'Manually set the general rating';

  @override
  String get write_your_thoughts => 'Write your thoughts about this book...';

  @override
  String get price => 'Price';

  @override
  String get enter_book_price => 'Enter book price';

  @override
  String get acquired_date_hint => 'Year or full date acquired';

  @override
  String get add_notes_hint => 'Add any additional notes about this book...';

  @override
  String get point_camera_at_barcode => 'Point camera at barcode';

  @override
  String get timed_reading_sessions => 'Timed Reading Sessions';

  @override
  String get update_book => 'Update Book';

  @override
  String get reading_session_saved => 'Reading session saved';

  @override
  String get reading_sessions_title => 'Reading Sessions';

  @override
  String reading_sessions_subtitle(Object count, Object total) {
    return '$count logged • Total: $total';
  }

  @override
  String get avg_session => 'Avg session';

  @override
  String get longest_session => 'Longest';

  @override
  String get this_week => 'This week';

  @override
  String get recent_sessions => 'Recent Sessions';

  @override
  String get editing_session => 'EDITING SESSION';

  @override
  String session_number(Object number) {
    return 'Session #$number';
  }

  @override
  String get start_time => 'Start time';

  @override
  String get revert => 'Revert';

  @override
  String get done_editing => 'Done Editing';

  @override
  String get hhmmss_hint => 'HH:MM:SS';

  @override
  String get confirm_delete_session =>
      'Are you sure you want to delete this reading session?';

  @override
  String get view_more => 'View more';

  @override
  String get view_less => 'View less';

  @override
  String get stop_timer_confirm => 'Do you want to stop the reading timer?';

  @override
  String get reading_timer => 'Reading Timer';

  @override
  String get timer_exit_confirm =>
      'If you exit now, this reading time won\'t be saved and the timer will reset.';

  @override
  String get timer_discard_title => 'Discard reading session?';

  @override
  String get exit_label => 'Exit';

  @override
  String get stop_and_save => 'Stop & Save';

  @override
  String get reading_log => 'READING LOG';

  @override
  String get log_reading_session => 'Log Reading Session';

  @override
  String get reading_duration => 'READING DURATION';

  @override
  String get discard => 'Discard';

  @override
  String get log_session => 'Log Session';

  @override
  String get select_date => 'Select date';

  @override
  String get select_time => 'Select time';

  @override
  String get enter_duration => 'Enter duration in minutes';

  @override
  String get duration_must_be_positive => 'Duration must be greater than 0';

  @override
  String get today => 'Today';

  @override
  String get minutes_short => 'min';

  @override
  String get backup_created => 'Backup created successfully';

  @override
  String get restore_canceled => 'Restore canceled';

  @override
  String get restore_warning =>
      'This will replace your current database. Make sure you have a backup!';

  @override
  String get restore_database => 'Restore Database';

  @override
  String get restore_from_backup => 'Restore from a previous backup';

  @override
  String get backup_restored_successfully => 'Backup restored successfully';

  @override
  String get select => 'Select';

  @override
  String get session => 'Session';

  @override
  String book_already_in_club(Object clubName) {
    return 'Book is already in \"$clubName\"';
  }

  @override
  String get club_membership_updated => 'Club membership updated';

  @override
  String remove_book_from_club(Object clubName) {
    return 'Remove this book from \"$clubName\"?';
  }

  @override
  String get remove => 'Remove';

  @override
  String get not_in_any_clubs => 'Not in any clubs yet';

  @override
  String get bundle_description =>
      'Check if this book contains multiple books in one volume';

  @override
  String get eg_3 => 'e.g., 3';

  @override
  String get eg_1_or_1_5 => 'e.g., 1 or 1.5';

  @override
  String get eg_2020 => 'e.g., 2020';

  @override
  String get map_status_values => 'Map Status Values';

  @override
  String get match_csv_status_values =>
      'Match your CSV status values to app statuses:';

  @override
  String get leave_empty_if_not_used => 'Leave empty if not used in your CSV';

  @override
  String get continue_import => 'Continue Import';

  @override
  String get edit_club_membership => 'Edit Club Membership';

  @override
  String get add_to_reading_club => 'Add to Reading Club';

  @override
  String get enter_or_select_club_name => 'Enter or select club name';

  @override
  String get please_enter_club_name => 'Please enter a club name';

  @override
  String get target_date_optional => 'Target Date (Optional)';

  @override
  String get reading_progress_percent => 'Reading Progress (%)';

  @override
  String get please_enter_progress => 'Please enter progress';

  @override
  String get progress_must_be_0_100 => 'Progress must be between 0 and 100';

  @override
  String get track_reading_progress =>
      'Track your reading progress for this club';

  @override
  String get how_import_books => 'How would you like to import your books?';

  @override
  String get select_or_enter_tag => 'Select or enter a tag:';

  @override
  String get available_tags => 'Available tags';

  @override
  String get or_enter_custom_tag => 'Or enter a custom tag';

  @override
  String get eg_owned_wishlist => 'e.g., owned, wishlist';

  @override
  String get please_select_or_enter_tag => 'Please select or enter a tag';

  @override
  String get import_label => 'Import';

  @override
  String get add_books_to => 'Add Books to';

  @override
  String books_selected(Object count) {
    return '$count book(s) selected';
  }

  @override
  String get search_for_books_to_add => 'Search for books to add';

  @override
  String get unknown => 'Unknown';

  @override
  String add_n_books(Object count) {
    return 'Add $count Book(s)';
  }

  @override
  String get book => 'Book';

  @override
  String tbr_limit_set_to(Object limit) {
    return 'TBR limit set to $limit books';
  }

  @override
  String get all_label => 'All';

  @override
  String get read_label => 'Read';

  @override
  String get based_on_publication_year => 'Based on original publication year';

  @override
  String get create_challenge => 'Create Challenge';

  @override
  String get seasonal_reading_patterns => 'Seasonal Reading Patterns';

  @override
  String avg_books_per_season(Object count) {
    return 'Average: $count books per season';
  }

  @override
  String get most => 'Most';

  @override
  String get least => 'Least';

  @override
  String get per_year => 'per year';

  @override
  String get seasonal_reading_preferences => 'Seasonal Reading Preferences';

  @override
  String get you_read_most_in => 'You read most in';

  @override
  String get no_reading_data_available => 'No reading data available';

  @override
  String get reading_goals_progress => 'Reading Goals Progress';

  @override
  String get available_now => 'Available Now';

  @override
  String get set_and_track_reading_goals => 'Set and track reading goals';

  @override
  String get annual_book_page_challenges => 'Annual book and page challenges';

  @override
  String get tap_to_manage_challenges => 'Tap to manage challenges';

  @override
  String get reading_efficiency_score => 'Reading Efficiency Score';

  @override
  String get books_faster_than_average =>
      'of books read faster than your average pace';

  @override
  String get what_does_this_mean => 'What does this mean?';

  @override
  String get efficiency_explanation =>
      'This compares each book\'s reading speed to your overall average. Higher percentages mean you\'re consistently reading at or above your typical pace.';

  @override
  String based_on_n_books(Object count) {
    return 'Based on $count books with complete data';
  }

  @override
  String get average_rating => 'Average Rating';

  @override
  String based_on_rated_books(Object count) {
    return 'Based on $count rated books';
  }

  @override
  String get monthly_reading_heatmap => 'Monthly Reading Heatmap';

  @override
  String get books_finished_per_month => 'Books finished per month';

  @override
  String get less => 'Less';

  @override
  String get more => 'More';

  @override
  String get reading_insights => 'Reading Insights';

  @override
  String get reading_streaks => 'Reading Streaks';

  @override
  String get days => 'days';

  @override
  String get best => 'Best';

  @override
  String get re_reads => 'Re-reads';

  @override
  String get series_vs_standalone => 'Series vs Standalone';

  @override
  String get series => 'series';

  @override
  String get standalone => 'standalone';

  @override
  String get personal_bests => 'Personal Bests';

  @override
  String get most_in_month => 'Most in month';

  @override
  String get fastest => 'Fastest';

  @override
  String get next_milestone_owned => 'Next Milestone (Books Owned)';

  @override
  String get to_go => 'to go';

  @override
  String get next_milestone_read => 'Next Milestone (Books Read)';

  @override
  String get binge_reading_series => 'Binge Reading (Series)';

  @override
  String get binge_reading_description =>
      'of books finished within 14 days of previous';

  @override
  String get best_past_books => 'Best Past Books';

  @override
  String get best_past_books_2 => 'Best Past Books 2';

  @override
  String get reading_goals_progress_title => 'Reading Goals Progress';

  @override
  String no_challenge_set_for_year(Object year) {
    return 'No challenge set for $year';
  }

  @override
  String get reading_goals => 'Reading Goals';

  @override
  String get dnf_rate => 'DNF Rate';

  @override
  String get books_by_rating_distribution => 'Books by Rating Distribution';

  @override
  String get page_count_distribution => 'Page Count Distribution';

  @override
  String get book_extremes => 'Book Extremes';

  @override
  String get oldest => 'Oldest';

  @override
  String get newest => 'Newest';

  @override
  String get shortest => 'Shortest';

  @override
  String get longest => 'Longest';

  @override
  String no_books_read_in_year(Object year) {
    return 'No books read in $year';
  }

  @override
  String and_n_more(Object count) {
    return 'and $count more';
  }

  @override
  String get reading_time_of_day => 'Reading Time of Day';

  @override
  String get coming_soon => 'Coming Soon';

  @override
  String get track_when_you_read_most => 'Track when you read most';

  @override
  String get morning_afternoon_night_owl => 'Morning, afternoon, or night owl?';

  @override
  String get requires_chronometer => 'Requires chronometer feature';

  @override
  String get saga_completion_rate => 'Saga Completion Rate';

  @override
  String get completion_rate => 'Completion Rate';

  @override
  String get status_breakdown => 'Status Breakdown';

  @override
  String n_series_completed(Object count) {
    return '$count Series Completed';
  }

  @override
  String get completed => 'Completed';

  @override
  String get in_progress => 'In Progress';

  @override
  String get not_started => 'Not Started';

  @override
  String get my_books => 'My Books';

  @override
  String get no_re_read_books_yet => 'No re-read books yet';

  @override
  String read_n_times(Object count) {
    return 'Read $count times';
  }

  @override
  String get decade => 'Decade';

  @override
  String get past_years_competitions => 'Past Years Competitions';

  @override
  String get no_past_competitions_found => 'No past competitions found';

  @override
  String get no_winner_set => 'No winner set';

  @override
  String get no_books_for_author => 'No books found for this author';

  @override
  String get no_books_for_genre => 'No books found for this genre';

  @override
  String get no_books_for_editorial => 'No books found for this editorial';

  @override
  String get books_by_genre => 'Genre';

  @override
  String get books_by_editorial => 'Editorial';

  @override
  String added_books_to_saga(Object count, Object type) {
    return 'Added $count book(s) to $type';
  }

  @override
  String no_books_in_saga(Object type) {
    return 'No books found in this $type';
  }

  @override
  String get no_completed_sagas => 'No completed sagas yet';

  @override
  String get no_sagas_in_progress => 'No sagas in progress';

  @override
  String get no_unstarted_sagas => 'No unstarted sagas';

  @override
  String get complete_label => 'complete';

  @override
  String get year => 'Year';

  @override
  String get no_books_in_year => 'No books read in this year';

  @override
  String get year_winner => 'Year Winner';

  @override
  String get final_round => 'Final';

  @override
  String get please_select_book => 'Please select a book';

  @override
  String select_winner_title(Object period) {
    return 'Select $period Winner';
  }

  @override
  String selected_as_winner(Object name) {
    return '$name selected as winner!';
  }

  @override
  String get no_monthly_winners_quarter =>
      'No monthly winners for this quarter';

  @override
  String get no_quarterly_winners => 'No quarterly winners available';

  @override
  String get no_semifinal_winners => 'No semifinal winners available';

  @override
  String select_yearly_winner(Object year) {
    return 'Select $year Yearly Winner';
  }

  @override
  String get semifinal => 'Semifinal';

  @override
  String get no_books_currently_reading => 'No books currently reading';

  @override
  String get no_books_on_standby => 'No books on standby';

  @override
  String get reading_label => 'Reading';

  @override
  String get standby_label => 'Standby';

  @override
  String get tbr_title => 'To Be Read (TBR)';

  @override
  String get no_books_in_tbr => 'No books in TBR';

  @override
  String get add_books_to_clubs => 'Add books to clubs from book details';

  @override
  String get clubs => 'Clubs';

  @override
  String get random_book_picker => 'Random Book Picker';

  @override
  String get random_book_description =>
      'Apply filters and get a random book suggestion';

  @override
  String get and_all_genres => 'AND: must have all selected genres';

  @override
  String get or_any_genre => 'OR: matches any selected genre';

  @override
  String get and_not_practical => 'AND: not practical (book has one status)';

  @override
  String get or_any_status => 'OR: matches any selected status';

  @override
  String get tbr_filter_label => 'TBR (To Be Read)';

  @override
  String get yes_in_tbr => 'Yes - In TBR';

  @override
  String get no_not_in_tbr => 'No - Not in TBR';

  @override
  String get publication_year_decade => 'Publication Year (by decade)';

  @override
  String get or_select_specific_books => 'Or select specific books';

  @override
  String get search_select_books_description =>
      'Search and select books by title to pick randomly from your custom list';

  @override
  String get select_books => 'Select Books';

  @override
  String get type_to_search_books => 'Type to search books by title';

  @override
  String random_from_selected(Object count) {
    return 'Random from Selected ($count)';
  }

  @override
  String get try_another => 'Try Another';

  @override
  String get tap_to_view_details => 'Tap card to view details';

  @override
  String get discover_next_read => 'Discover Your Next Read';

  @override
  String get set_preferences_description =>
      'Set your preferences and let the vault decide.';

  @override
  String get avoid_from_recommendation => 'Avoid from recommendation';

  @override
  String get avoid_recommendation_description =>
      'Books matching any selected option will be excluded.';

  @override
  String get select_books_card_subtitle =>
      'Choose specific shelves or collections';

  @override
  String get surprise_me => 'Surprise Me';

  @override
  String see_all_count(Object count) {
    return 'See all ($count)';
  }

  @override
  String get select_genres => 'Select Genres';

  @override
  String get search_genres => 'Search genres...';

  @override
  String get popular_genres => 'Popular Genres';

  @override
  String get all_genres => 'All Genres';

  @override
  String select_field_options(Object field) {
    return 'Select $field';
  }

  @override
  String search_field_options(Object field) {
    return 'Search $field...';
  }

  @override
  String get most_used_label => 'Most Used';

  @override
  String all_field_options(Object field) {
    return 'All $field';
  }

  @override
  String get clear_filters => 'Clear Filters';

  @override
  String get anywhere_label => 'Anywhere';

  @override
  String get resume_import => 'Resume Import?';

  @override
  String get start_fresh => 'Start Fresh';

  @override
  String get import_all => 'Import All';

  @override
  String get no_csv_file_selected => 'No CSV file selected';

  @override
  String get clear_reviewed_books => 'Clear Reviewed Books?';

  @override
  String get clear_reviewed_books_description =>
      'This will clear all tracked reviewed books from all import sessions. Use this if the count seems wrong.';

  @override
  String get cleared_reviewed_books => 'Cleared all reviewed books tracking';

  @override
  String get clear_reviewed_books_cache => 'Clear Reviewed Books Cache';

  @override
  String book_x_of_y(Object current, Object total) {
    return 'Book $current of $total';
  }

  @override
  String n_to_import(Object count) {
    return '$count to import';
  }

  @override
  String get import_up_to_here => 'Import Up To Here';

  @override
  String get ignore => 'Ignore';

  @override
  String get next_label => 'Next';

  @override
  String get import_this_book => 'Import this book';

  @override
  String get storage_permission_needed =>
      'Storage permission is needed to create backups. Would you like to grant permission?';

  @override
  String get import_error => 'Import Error';

  @override
  String get cloud_sync => 'Cloud Sync';

  @override
  String get cloud_sync_subtitle => 'Backup and restore via Google';

  @override
  String get sign_in_with_google => 'Sign in with Google';

  @override
  String get sign_out => 'Sign Out';

  @override
  String signed_in_as(Object email) {
    return 'Signed in as $email';
  }

  @override
  String get backup_to_cloud => 'Backup to Cloud';

  @override
  String get restore_from_cloud => 'Restore from Cloud';

  @override
  String get upload_your_library => 'Upload your library to Google Cloud';

  @override
  String get download_your_library => 'Download your library from Google Cloud';

  @override
  String last_backup(Object date) {
    return 'Last backup: $date';
  }

  @override
  String get no_cloud_backup => 'No cloud backup found';

  @override
  String get cloud_backup_success => 'Backup uploaded successfully';

  @override
  String get cloud_restore_success => 'Library restored from cloud';

  @override
  String get cloud_restore_warning =>
      'This will replace ALL your current data with the cloud backup. This cannot be undone.';

  @override
  String get cloud_backup_in_progress => 'Uploading backup...';

  @override
  String get cloud_restore_in_progress => 'Downloading backup...';

  @override
  String get sign_in_required => 'Please sign in to use cloud backup';

  @override
  String get sign_in_failed => 'Sign in failed';

  @override
  String get no_internet => 'No internet connection';

  @override
  String cloud_backup_books(Object count) {
    return '$count books';
  }

  @override
  String get auto_backup => 'Auto Backup';

  @override
  String get auto_backup_subtitle =>
      'Automatically back up locally and to cloud when you open the app';

  @override
  String auto_backup_enabled(Object frequency) {
    return 'Auto backup enabled: $frequency';
  }

  @override
  String get auto_backup_disabled => 'Auto backup disabled';

  @override
  String get backup_frequency_off => 'Off';

  @override
  String get backup_frequency_daily => 'Daily';

  @override
  String get backup_frequency_weekly => 'Weekly';

  @override
  String get backup_frequency_monthly => 'Monthly';

  @override
  String get reading_reminders => 'Notifications';

  @override
  String get reading_reminders_subtitle => 'Reading and championship reminders';

  @override
  String get enable_reading_reminders => 'Enable Reading Reminders';

  @override
  String get enable_reading_reminders_subtitle =>
      'Get a daily notification asking if you\'ve read today';

  @override
  String get reminder_time => 'Reminder Time';

  @override
  String get reminder_time_subtitle => 'Time to receive the daily notification';

  @override
  String get reminder_books_option => 'Which Books to Remind';

  @override
  String get reminder_all_started => 'All started books';

  @override
  String get reminder_last_started => 'Last started book only';

  @override
  String get reminder_all_started_subtitle =>
      'One notification per book with Started status';

  @override
  String get reminder_last_started_subtitle =>
      'Only the most recently started book';

  @override
  String get have_you_read_today => 'Have you read today?';

  @override
  String have_you_read_today_book(Object bookTitle) {
    return 'Have you read today?: $bookTitle';
  }

  @override
  String get tap_to_open_book => 'Tap to open book details';

  @override
  String get reading_reminder_enabled => 'Reading reminders enabled';

  @override
  String get reading_reminder_disabled => 'Reading reminders disabled';

  @override
  String get no_started_books_for_reminder =>
      'No books with Started status to remind about';

  @override
  String get enable_championship_reminders => 'Enable championship reminders';

  @override
  String get championship_reminders_subtitle =>
      'Receive a notification on the 1st of every month';

  @override
  String get championship_reminder_time => 'Championship reminder time';

  @override
  String get fetch_book_info => 'Fetch book info';

  @override
  String get fetching_book_info => 'Fetching book info...';

  @override
  String get book_info_found => 'Book info found and fields filled';

  @override
  String get no_book_info_found => 'No book info found for this ISBN';

  @override
  String get isbn_required_for_fetch => 'Enter an ISBN first';

  @override
  String get review_pages_warning =>
      'Review the number of pages, it may not be correct';

  @override
  String get section_reading_activity => 'Reading Activity';

  @override
  String get section_library_breakdown => 'Library Breakdown';

  @override
  String get section_top_rankings => 'Top Rankings';

  @override
  String get section_ratings_pages => 'Ratings & Pages';

  @override
  String get section_sagas_series => 'Sagas & Series';

  @override
  String get section_reading_patterns => 'Reading Patterns & Insights';

  @override
  String get section_coming_soon => 'Coming Soon';

  @override
  String get section_best_book_champions => 'Best Book Champions';

  @override
  String get quick_stat_total_owned => 'Owned';

  @override
  String get quick_stat_total_read => 'Read';

  @override
  String get quick_stat_this_year => 'This Year';

  @override
  String get quick_stat_avg_rating => 'Avg Rating';

  @override
  String get quick_stat_streak => 'Streak';

  @override
  String get quick_stat_best_streak => 'Best Streak';

  @override
  String get quick_stat_velocity => 'Velocity';

  @override
  String get quick_stat_avg_days => 'Avg Days';

  @override
  String get quick_stat_books_year => 'Books/Year';

  @override
  String get quick_stat_dnf => 'DNF';

  @override
  String get quick_stat_rereads => 'Re-reads';

  @override
  String get quick_stat_series => 'Series';

  @override
  String get quick_stat_sagas_done => 'Sagas Done';

  @override
  String get quick_stat_milestone_owned => 'To Milestone';

  @override
  String get quick_stat_milestone_read => 'To Read Goal';

  @override
  String get quick_stat_choose => 'Choose a stat';

  @override
  String get quick_stat_long_press_hint => 'Long press to change';

  @override
  String get no_data_available => 'No data available';

  @override
  String get books_read_per_year => 'Books Read Per Year';

  @override
  String get pages_read_per_year => 'Pages Read Per Year';

  @override
  String get reading_efficiency => 'Reading Efficiency';

  @override
  String get reading_efficiency_1 => 'Reading Efficiency 1';

  @override
  String get reading_efficiency_2 => 'Reading Efficiency 2';

  @override
  String get reading_efficiency_3 => 'Reading Efficiency 3';

  @override
  String get reading_efficiency_4 => 'Reading Efficiency 4';

  @override
  String get reading_efficiency_5 => 'Reading Efficiency 5';

  @override
  String get reading_velocity => 'Reading Velocity';

  @override
  String get avg_days_to_finish => 'Avg. Days to Finish';

  @override
  String get avg_books_per_year => 'Avg. Books Per Year';

  @override
  String get books_by_place => 'Books by Place';

  @override
  String get format_by_language => 'Format by Language';

  @override
  String get avg_days_by_format_language =>
      'Avg. Days to Read by Format & Language';

  @override
  String get daily_reading_heatmap => 'Days read in a year';

  @override
  String days_read_summary(Object days, Object total, Object percent) {
    return 'Read $days days out of $total ($percent%)';
  }

  @override
  String get quick_stat_days_read => 'Days Read';

  @override
  String get show_price_statistics => 'Show Price Statistics';

  @override
  String get show_price_statistics_subtitle =>
      'Display a price statistics section in your stats dashboard';

  @override
  String get currency_setting => 'Currency Symbol';

  @override
  String get currency_setting_subtitle =>
      'Choose which currency symbol to display for prices';

  @override
  String get custom_currency_hint => 'Custom symbol';

  @override
  String get no_price_data =>
      'No books with price data yet. Add prices to your books to see statistics.';

  @override
  String get section_price_statistics => 'Price Statistics';

  @override
  String get price_by_format => 'Average Price by Format';

  @override
  String get price_by_year => 'Spending by Year';

  @override
  String get price_by_month => 'Spending by Month';

  @override
  String get price_extremes => 'Price Highlights';

  @override
  String get total_spent => 'Total Spent';

  @override
  String get most_expensive => 'Most Expensive';

  @override
  String get least_expensive => 'Least Expensive';

  @override
  String get price_range_evolution => 'Price Range Evolution';

  @override
  String get total_spent_all_time => 'Total Spent (All Time)';

  @override
  String get free_books => 'Free Books';

  @override
  String free_books_count(int count, int total) {
    return '$count of $total books';
  }

  @override
  String get time_slot_morning => 'Morning';

  @override
  String get time_slot_afternoon => 'Afternoon';

  @override
  String get time_slot_night => 'Night';

  @override
  String get time_slot_late_night => 'Early Hours';

  @override
  String get no_session_data =>
      'No reading session data yet. Use the chronometer to track your reading sessions.';

  @override
  String favorite_reading_time(Object slot) {
    return 'Favorite: $slot';
  }

  @override
  String get full_catalog => 'Full Catalog';

  @override
  String get my_library_view => 'My Library';

  @override
  String get fetching_author_books => 'Fetching author books...';

  @override
  String get no_catalog_results => 'No books found for this author';

  @override
  String get loading_more => 'Loading more...';

  @override
  String get standby_suggestion_title => 'Move to Standby?';

  @override
  String get standby_suggestion_body =>
      'It\'s been more than a week since you last read this book. Would you like to move it to Standby? This won\'t affect your reading statistics.';

  @override
  String get move_to_standby => 'Move to Standby';

  @override
  String get keep_reading => 'Keep Reading';

  @override
  String get move_back_to_reading => 'Resume Reading';

  @override
  String get moved_back_to_reading => 'Book moved back to Reading';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearance_subtitle => 'Theme and language settings';

  @override
  String get library_display => 'Library Display';

  @override
  String get library_display_subtitle =>
      'Home Filters, Card Fields, TBR Limit, Date Format, Week Start';

  @override
  String get date_format => 'Date Format';

  @override
  String get week_starts_on => 'Week starts on';

  @override
  String get monday => 'Monday';

  @override
  String get sunday => 'Sunday';

  @override
  String get library_customization => 'Library Customization';

  @override
  String get library_customization_subtitle =>
      'Rating fields, clubs, dropdowns, price & currency';

  @override
  String get library_tools => 'Library Tools';

  @override
  String get library_tools_subtitle =>
      'Bulk edit, fill empty fields, smart suggestions';

  @override
  String get assign_books_to_value => 'Assign Books to Value';

  @override
  String get assign_books_to_value_hint =>
      'Pick a value, then select books to assign it to';

  @override
  String get fill_empty_fields => 'Fill Empty Fields';

  @override
  String get fill_empty_fields_hint =>
      'Find books with missing data and fill them in groups';

  @override
  String get smart_suggestions => 'Smart Suggestions';

  @override
  String get smart_suggestions_hint =>
      'Auto-detect patterns and suggest bulk fixes';

  @override
  String get select_field => 'Select Field';

  @override
  String get select_value => 'Select Value';

  @override
  String get no_values_available => 'No values available';

  @override
  String get books_available => 'books available';

  @override
  String get all_books_already_have_value =>
      'All books already have this value!';

  @override
  String get deselect_all => 'Deselect All';

  @override
  String apply_to_n_books(int count) {
    return 'Apply to $count books';
  }

  @override
  String bulk_updated_books(int count) {
    return 'Updated $count book(s) successfully';
  }

  @override
  String reverse_assign_info(String value, String field) {
    return 'Showing books that don\'t have \"$value\" as $field';
  }

  @override
  String get select_field_to_fill => 'Select a field to fill';

  @override
  String get no_books_with_empty_field => 'All books have this field filled!';

  @override
  String books_without_field(int count, String field) {
    return '$count books without $field';
  }

  @override
  String group_n_of_total(int current, int total) {
    return 'Group $current of $total';
  }

  @override
  String other_books_have(String values) {
    return 'Other books by this author have: $values';
  }

  @override
  String get apply_to_group => 'Apply to Group';

  @override
  String get next_group => 'Next Group';

  @override
  String get previous_group => 'Previous Group';

  @override
  String get no_groups_found => 'No groups found';

  @override
  String get ungrouped => 'Other Books';

  @override
  String books_in_group(int count) {
    return '$count books';
  }

  @override
  String get select_value_to_apply => 'Select a value to apply';

  @override
  String get wizard_complete => 'All groups processed!';

  @override
  String get wizard_complete_message =>
      'You can go back to review or close this screen';

  @override
  String get generating_suggestions => 'Analyzing your library...';

  @override
  String get no_suggestions =>
      'No suggestions found. Your library data looks consistent!';

  @override
  String suggestion_confidence(int percent) {
    return '$percent% confidence';
  }

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get review => 'Review';

  @override
  String get accept_all => 'Accept All';

  @override
  String n_suggestions_found(int count) {
    return '$count suggestions found';
  }

  @override
  String get suggestion_applied => 'Suggestion applied successfully';

  @override
  String get suggestion_rejected => 'Suggestion dismissed';

  @override
  String apply_value_to_books(String value, String field, int count) {
    return 'Apply \"$value\" ($field) to $count book(s)';
  }

  @override
  String get affected_books => 'Affected books:';

  @override
  String get all_suggestions_processed =>
      'All suggestions have been processed!';

  @override
  String get library_overview => 'Library Overview';

  @override
  String get books_by_author => 'Author';

  @override
  String get filter_title => 'Title';

  @override
  String get filter_isbn_asin => 'ISBN/ASIN';

  @override
  String get filter_author => 'Author';

  @override
  String get filter_status => 'Status';

  @override
  String get filter_format => 'Format';

  @override
  String get filter_genre => 'Genre';

  @override
  String get filter_language => 'Language';

  @override
  String get filter_place => 'Place';

  @override
  String get filter_editorial => 'Editorial';

  @override
  String get filter_saga => 'Saga';

  @override
  String get filter_saga_universe => 'Saga Universe';

  @override
  String get filter_format_saga => 'Format Saga';

  @override
  String get filter_pages_empty => 'Pages';

  @override
  String get filter_is_bundle => 'Is Bundle';

  @override
  String get filter_is_tandem => 'Is Tandem';

  @override
  String get filter_saga_format_without_saga => 'Saga Format Without Saga';

  @override
  String get filter_saga_format_without_nsaga => 'Saga Format Without N_Saga';

  @override
  String get filter_saga_without_format_saga => 'Saga Without Format Saga';

  @override
  String get filter_publication_year_empty => 'Publication Year Empty';

  @override
  String get filter_rating => 'Rating';

  @override
  String get filter_price => 'Price';

  @override
  String get pages_range_under_100 => '< 100 pages';

  @override
  String get pages_range_100_300 => '100–300 pages';

  @override
  String get pages_range_300_500 => '300–500 pages';

  @override
  String get pages_range_500_700 => '500–700 pages';

  @override
  String get pages_range_700_plus => '700+ pages';

  @override
  String get price_no_price => 'No price';

  @override
  String get price_free => 'Free (0)';

  @override
  String get price_range_under_5 => '< 5';

  @override
  String get price_range_5_15 => '5–15';

  @override
  String get price_range_15_30 => '15–30';

  @override
  String get price_range_30_plus => '30+';

  @override
  String get card_field_title => 'Title';

  @override
  String get card_field_author => 'Author';

  @override
  String get card_field_saga => 'Saga';

  @override
  String get card_field_format => 'Format';

  @override
  String get card_field_language => 'Language';

  @override
  String get card_field_isbn => 'ISBN/ASIN';

  @override
  String get card_field_pages => 'Pages';

  @override
  String get card_field_genre => 'Genre';

  @override
  String get card_field_editorial => 'Editorial';

  @override
  String get card_field_publication_year => 'Publication Year';

  @override
  String get card_field_publication_date => 'Publication Date';

  @override
  String get card_field_rating => 'Rating';

  @override
  String get card_field_read_count => 'Read Count';

  @override
  String get card_field_status => 'Status';

  @override
  String get card_field_progress => 'Reading Progress';

  @override
  String get dropdown_status => 'Status';

  @override
  String get dropdown_format_saga => 'Format Saga';

  @override
  String get dropdown_language => 'Language';

  @override
  String get dropdown_place => 'Place';

  @override
  String get dropdown_format => 'Format';

  @override
  String get dropdown_authors => 'Authors';

  @override
  String get dropdown_genres => 'Genres';

  @override
  String get dropdown_editorials => 'Editorials';

  @override
  String get dropdown_saga => 'Saga';

  @override
  String get dropdown_saga_universe => 'Saga Universe';

  @override
  String isbn_asin_label(Object value) {
    return 'ISBN/ASIN: $value';
  }

  @override
  String pages_field_label(Object value) {
    return 'Pages: $value';
  }

  @override
  String genre_field_label(Object value) {
    return 'Genre: $value';
  }

  @override
  String editorial_field_label(Object value) {
    return 'Editorial: $value';
  }

  @override
  String published_field_label(Object value) {
    return 'Published: $value';
  }

  @override
  String publication_date_field_label(Object value) {
    return 'Publication Date: $value';
  }

  @override
  String publication_days_remaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$count $_temp0 remaining';
  }

  @override
  String get release_countdown => 'Time until release';

  @override
  String get release_countdown_days => 'Days';

  @override
  String get release_countdown_hours => 'Hours';

  @override
  String get release_countdown_minutes => 'Minutes';

  @override
  String get release_countdown_seconds => 'Seconds';

  @override
  String release_countdown_card_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'days',
      one: 'day',
    );
    return '$count $_temp0';
  }

  @override
  String get release_countdown_card_until => 'until release';

  @override
  String release_countdown_card_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hours',
      one: 'hour',
    );
    return '$count $_temp0';
  }

  @override
  String release_countdown_card_minutes(int count) {
    return '$count min';
  }

  @override
  String get release_countdown_card_out_today => 'Out today!';

  @override
  String get release_countdown_card_released => 'Released';

  @override
  String get release_countdown_card_update_status => 'update status?';

  @override
  String read_count_field_label(Object value) {
    return 'Read count: $value';
  }

  @override
  String status_field_label(Object value) {
    return 'Status: $value';
  }

  @override
  String get press_enter_to_add => 'Press Enter to add a new entry';

  @override
  String get pages_per_hour => 'pages/hour';

  @override
  String get pages_per_day => 'pages/day';

  @override
  String get hours_per_book => 'hours/book';

  @override
  String get books_per_year => 'books/year';

  @override
  String based_on_books_with_data(Object count) {
    return 'Based on $count books with reading data';
  }

  @override
  String get avg_time_to_finish => 'Average time to finish a book';

  @override
  String based_on_years_of_data(Object count) {
    return 'Based on $count years of reading data';
  }

  @override
  String n_books_faster_than_average(Object count) {
    return '$count books faster than your average pace';
  }

  @override
  String n_books_slower_than_average(Object count) {
    return '$count books slower than your average pace';
  }

  @override
  String pace_profile_summary(Object faster, Object slower, Object total) {
    return '$faster faster · $slower slower · $total total';
  }

  @override
  String projected_books_this_year(Object count) {
    return 'On track for about $count books this year';
  }

  @override
  String finish_book_every_n_days(Object days) {
    return 'You finish a book every $days days on average';
  }

  @override
  String get season_winter => 'Winter';

  @override
  String get season_spring => 'Spring';

  @override
  String get season_summer => 'Summer';

  @override
  String get season_fall => 'Fall';

  @override
  String n_books_percentage(Object count, Object percentage) {
    return '$count ($percentage%)';
  }

  @override
  String n_books_label(Object count, Object percentage) {
    return '$count books ($percentage%)';
  }

  @override
  String get status_label_yes => 'Read';

  @override
  String get status_label_no => 'Not Read';

  @override
  String get status_label_started => 'Started';

  @override
  String get status_label_tbreleased => 'TBReleased';

  @override
  String get status_label_repeated => 'Repeated';

  @override
  String get status_label_abandoned => 'Abandoned / DNF';

  @override
  String get status_label_standby => 'Standby';

  @override
  String get format_saga_label_standalone => 'Standalone';

  @override
  String get format_saga_label_bilogy => 'Bilogy';

  @override
  String get format_saga_label_trilogy => 'Trilogy';

  @override
  String get format_saga_label_tetralogy => 'Tetralogy';

  @override
  String get format_saga_label_pentalogy => 'Pentalogy';

  @override
  String get format_saga_label_hexalogy => 'Hexalogy';

  @override
  String get format_saga_label_saga => 'Saga';

  @override
  String pages_count(Object count) {
    return '$count pages';
  }

  @override
  String get get_started => 'Get Started';

  @override
  String get tutorial_title => 'Tutorial';

  @override
  String get tutorial_subtitle => 'Learn how to use the app';

  @override
  String get tutorial_section_navigation => 'Navigation & Home';

  @override
  String get tutorial_section_adding_books => 'Adding & Editing Books';

  @override
  String get tutorial_section_book_detail => 'Book Detail, Timer & Tandem';

  @override
  String get tutorial_section_my_books => 'My Books: TBR, Lists & Clubs';

  @override
  String get tutorial_section_statistics => 'Statistics & Year Summary';

  @override
  String get tutorial_section_book_competition => 'Book Competition';

  @override
  String get tutorial_section_random => 'Random Picker';

  @override
  String get tutorial_section_settings => 'Settings & Cloud Sync';

  @override
  String get tutorial_section_import_export => 'Import & Export (CSV)';

  @override
  String get tutorial_section_library_tools => 'Library Tools';

  @override
  String get tutorial_section_dialogs => 'Key Dialogs & Flows';

  @override
  String get tutorial_desc_navigation =>
      'Bottom tabs: switch between Home, Statistics, My Books, Random, and Settings.\nSearch & filters: search by title, author, or ISBN, and filter or sort by status, format, genre, saga, language, and more.\nQuick add: tap the + button on Home to add a book by barcode, ISBN, or manually.';

  @override
  String get tutorial_desc_adding_books =>
      'ISBN & barcode autofill: enter an ISBN or scan the barcode to fetch cover, title, author, publisher, pages, language, and description.\nSeries & genres: picking an existing saga or universe auto-fills its format and merges in series genres.\nBundles & release dates: toggle Bundle to link books in a box set, and set full or partial Release Dates (Year / Month / Day).';

  @override
  String get tutorial_desc_book_detail =>
      'Reading progress: tap the progress bar on Started or Standby books to update by page number or percentage.\nChronometer: time your reading sessions with the built-in timer; minimizing keeps it running and X lets you discard.\nTandem & Universe order: sync chapters across parallel books in Tandem Reading, or view and reorder a Saga Universe.\nWeighted ratings: score books across customizable criteria in Settings and refresh covers or descriptions anytime.';

  @override
  String get tutorial_desc_my_books =>
      'Reading & Standby: switch between active and paused reads with live progress bars.\nTBR queue: line up your next reads and cap the queue size in Settings → Library Display.\nCustom Lists: group Books, Authors, Sagas, Genres, or Tropes with custom icons and share any list as a PNG cover grid.\nReading Clubs: track shared target finish dates and daily page goals.';

  @override
  String get tutorial_desc_statistics =>
      'Quick Stats: long-press any of the four dashboard tiles to swap the metric it displays.\nYear Summary: review your yearly highlights, top books, and reading breakdown, and export a shareable PNG recap.\nChart sections: explore Reading Activity, Library Breakdown, Top Rankings, Ratings & Pages, Sagas & Series, Reading Patterns, and Price Statistics.';

  @override
  String get tutorial_desc_book_competition =>
      'Monthly rounds: vote for your favourite book among each month\'s candidates.\nTournament bracket: winners advance through monthly, quarterly, semifinal, and yearly rounds.\nPast years: open the competition from Statistics to revisit previous years\' champions.';

  @override
  String get tutorial_desc_random =>
      'Select Books: pick specific books from your library and let the app choose one at random.\nFilters: narrow down by status, genre, language, pages, or TBR, then roll for a recommendation.\nMood discovery: when enabled, describe the vibe you want for tailored suggestions.';

  @override
  String get tutorial_desc_settings =>
      'Appearance & dates: pick from 4 palettes (Light, Dark, or System) and configure your Date Format and week start.\nLibrary Display & Customization: set TBR limits, Home filters and card fields, default sort, rating criteria, and dropdown values.\nCloud Sync: sign in with Google to back up or restore your library and configure automatic backup frequency.\nReading Reminders & Widgets: schedule daily reading notifications and keep your home screen widget updated.';

  @override
  String get tutorial_desc_import_export =>
      'Goodreads & custom CSV import: bring in your existing library with column mapping and status translation.\nCSV export: export your full library anytime as a local CSV backup.';

  @override
  String get tutorial_desc_library_tools =>
      'Assign Books to Value: pick a field and value, then bulk-tag multiple books at once.\nFill Empty Fields Wizard: fill missing fields grouped by author with suggestions from peer books.\nSmart Suggestions & CSV bulk edit: fix saga/format inconsistencies one by one or bulk-update prices and genres by Book ID.';

  @override
  String get tutorial_desc_dialogs =>
      'Reading sessions: log daily reading or use the chronometer directly from a book\'s detail screen.\nReading Clubs: attach a club name and target date to any book to track daily progress.\nDelete All Data: permanently clears your local library from Settings after confirmation.';

  @override
  String get new_session => 'New Session';

  @override
  String get export_log => 'Export Log';

  @override
  String get personal_best => 'PERSONAL BEST';

  @override
  String get done => 'Done';

  @override
  String get view_universe_reading_order => 'View universe reading order';

  @override
  String get universe_reading_order => 'Universe Reading Order';

  @override
  String get edit_reading_order => 'Edit reading order';

  @override
  String get finish_editing => 'Finish editing';

  @override
  String get reorder_books => 'Reorder books';

  @override
  String get add_relation => 'Add relation';

  @override
  String get delete_relation => 'Delete relation';

  @override
  String get select_first_book => 'Select the first book';

  @override
  String get select_second_book => 'Select a second book';

  @override
  String get relation_type => 'Relation type';

  @override
  String get relation_next => 'Next';

  @override
  String get relation_related => 'Related';

  @override
  String get relation_optional => 'Optional';

  @override
  String get reading_order_saved => 'Reading order saved';

  @override
  String get relation_added => 'Relation added';

  @override
  String get relation_deleted => 'Relation deleted';

  @override
  String get confirm_delete_relation => 'Delete this relation?';

  @override
  String get unordered => 'Unordered';

  @override
  String get standalone_books => 'Standalone books';

  @override
  String get no_books_in_universe => 'No books found in this universe';

  @override
  String get error_loading_reading_order => 'Could not load the reading order';

  @override
  String get drag_to_reorder => 'Drag books to set their reading order';

  @override
  String get retry => 'Retry';

  @override
  String get universe_reading_position =>
      'Universe reading position (optional)';

  @override
  String get universe_reading_position_hint =>
      'Position in the universe reading order';

  @override
  String get tandem_reading => 'Tandem Reading';

  @override
  String get tandem_readings => 'Tandem Readings';

  @override
  String get create_tandem => 'Create Tandem';

  @override
  String get edit_tandem => 'Edit Tandem';

  @override
  String get delete_tandem => 'Delete Tandem';

  @override
  String get delete_tandem_confirm =>
      'Are you sure you want to delete this tandem reading?';

  @override
  String get select_book_a => 'Select Book A';

  @override
  String get select_book_b => 'Select Book B';

  @override
  String get tandem_title_optional => 'Tandem title (optional)';

  @override
  String get add_step => 'Add Step';

  @override
  String get edit_step => 'Edit Step';

  @override
  String get delete_step => 'Delete Step';

  @override
  String get delete_step_confirm =>
      'Are you sure you want to delete this step?';

  @override
  String get start_chapter => 'Start Chapter';

  @override
  String get end_chapter => 'End Chapter';

  @override
  String get end_chapter_hint =>
      'For a single chapter, leave End Chapter blank.';

  @override
  String chapter_singular(Object number) {
    return 'Chapter $number';
  }

  @override
  String chapter_range(Object start, Object end) {
    return 'Chapters $start-$end';
  }

  @override
  String tandem_progress(Object completed, Object total) {
    return '$completed / $total steps completed';
  }

  @override
  String tandem_progress_percent(Object percent) {
    return '$percent%';
  }

  @override
  String get no_tandem_readings => 'No tandem readings';

  @override
  String get same_book_error => 'Both books cannot be the same';

  @override
  String get select_both_books_error => 'Please select both books';

  @override
  String get invalid_chapter_range =>
      'End chapter must be equal or greater than start chapter';

  @override
  String get chapter_must_be_positive => 'Chapter number must be at least 1';

  @override
  String get mark_as_unread => 'Mark as unread';

  @override
  String get tandem_deleted => 'Tandem reading deleted';

  @override
  String get step_deleted => 'Step deleted';

  @override
  String get tandem_created => 'Tandem reading created';

  @override
  String get no_steps_yet => 'No steps added yet. Tap + to add the first step.';

  @override
  String tandem_with(Object bookName) {
    return 'Tandem with $bookName';
  }

  @override
  String get universe_placeholders => 'Universe Placeholders';

  @override
  String get universe_placeholders_subtitle =>
      'Manage books missing from universe reading orders';

  @override
  String get add_placeholder => 'Add placeholder';

  @override
  String get placeholder_book => 'Placeholder book';

  @override
  String get not_in_library => 'Not in library';

  @override
  String get in_library => 'In library';

  @override
  String get promote_to_library => 'Add to library';

  @override
  String get delete_placeholder => 'Delete placeholder';

  @override
  String get edit_placeholder => 'Edit placeholder';

  @override
  String get placeholder_title_required => 'A title is required';

  @override
  String get required_field => 'Required field';

  @override
  String get reading_order_position => 'Reading order position';

  @override
  String get cover_url => 'Cover URL';

  @override
  String missing_earlier_entries(Object sagas) {
    return 'Missing earlier entries in: $sagas';
  }

  @override
  String get theme_discovery_title => 'What are you in the mood for?';

  @override
  String get theme_discovery_subtitle =>
      'Find books in your library by theme, mood or topic';

  @override
  String get theme_discovery_hint => 'Halloween, witches, cozy autumn…';

  @override
  String get theme_discovery_helper =>
      'Type a theme, mood or topic to search your library.';

  @override
  String get theme_discovery_suggestions => 'Try one of these:';

  @override
  String theme_discovery_no_results(Object query) {
    return 'No books in your library match \"$query\"';
  }

  @override
  String get theme_discovery_show_more => 'Show more';

  @override
  String theme_discovery_loosely_related(int count) {
    return 'Loosely related ($count)';
  }

  @override
  String theme_discovery_match_percent(int percent) {
    return '$percent% match';
  }

  @override
  String theme_discovery_results_count(int count) {
    return '$count matching books';
  }

  @override
  String theme_discovery_reason_in_field(Object term, Object field) {
    return '\"$term\" in $field';
  }

  @override
  String get discovery_field_title => 'title';

  @override
  String get discovery_field_genre => 'genre';

  @override
  String get discovery_field_saga => 'saga';

  @override
  String get discovery_field_description => 'description';

  @override
  String get discovery_field_author => 'author';

  @override
  String get discovery_field_notes => 'your notes';

  @override
  String get random_mood => 'Mood';

  @override
  String get random_books_card_subtitle =>
      'Get a random book from a list you choose';

  @override
  String get random_filters_card_subtitle =>
      'Filter your library by format, genre, pages and more';

  @override
  String get unsaved_changes_title => 'Unsaved changes';

  @override
  String get unsaved_changes_message =>
      'You have unsaved changes, are you sure you want to go back?';

  @override
  String get keep_editing => 'Keep editing';

  @override
  String get contact_me => 'Contact Me';

  @override
  String get contact_me_subtitle => 'Send feedback, ideas or report a bug';

  @override
  String get contact_me_intro =>
      'Found a bug, have an idea or just want to share feedback? Fill in the form and it will be sent to me by email.';

  @override
  String get contact_me_summary => 'Short summary';

  @override
  String get contact_me_description => 'Description';

  @override
  String get contact_me_required => 'This field is required';

  @override
  String get contact_me_sent => 'Thanks! Your message has been sent.';

  @override
  String get contact_me_send => 'Send';

  @override
  String contact_me_no_email_app(Object email) {
    return 'No email app found. You can write to $email directly.';
  }

  @override
  String get export_prices_genres => 'Export prices & genres';

  @override
  String get import_prices_genres => 'Import prices & genres';

  @override
  String get prices_genres_import_title => 'Update books?';

  @override
  String prices_genres_import_summary(
    Object changed,
    Object unchanged,
    Object unknown,
  ) {
    return '$changed books will be updated.\n$unchanged unchanged, $unknown book IDs not found.';
  }

  @override
  String prices_genres_new_genres(Object genres) {
    return 'New genres that will be created: $genres';
  }

  @override
  String prices_genres_skipped_rows(Object count) {
    return '$count rows skipped:';
  }

  @override
  String get prices_genres_import_note =>
      'Only genre, price and acquired date are updated. Empty cells are left as they are. Nothing is deleted.';

  @override
  String get prices_genres_apply => 'Update';

  @override
  String prices_genres_updated(Object count) {
    return 'Updated $count books';
  }

  @override
  String get prices_genres_no_changes => 'No changes found in the file';

  @override
  String prices_genres_import_error(Object error) {
    return 'Error importing CSV: $error';
  }

  @override
  String get lists => 'Lists';

  @override
  String get no_lists_yet => 'No lists yet';

  @override
  String get lists_hint => 'Group books, authors, sagas or genres';

  @override
  String get new_list => 'New list';

  @override
  String get edit_list => 'Edit list';

  @override
  String get list_name => 'Name';

  @override
  String get list_name_required => 'Enter a name';

  @override
  String get list_type => 'Type';

  @override
  String get list_icon => 'Icon';

  @override
  String get list_type_locked =>
      'The type can\'t be changed after the list is created';

  @override
  String get list_type_books => 'Books';

  @override
  String get list_type_authors => 'Authors';

  @override
  String get list_type_sagas => 'Sagas';

  @override
  String get list_type_genres => 'Genres';

  @override
  String get see_all_lists => 'See all';

  @override
  String get delete_list => 'Delete list';

  @override
  String delete_list_confirm(String name) {
    return 'Delete \"$name\"? The books, authors, sagas and genres stay in your library.';
  }

  @override
  String get remove_from_list => 'Remove from list';

  @override
  String remove_from_list_confirm(String name) {
    return 'Remove \"$name\" from this list?';
  }

  @override
  String get list_empty => 'This list is empty';

  @override
  String get list_empty_hint => 'Tap + to add items';

  @override
  String get add_to_list => 'Add to list';

  @override
  String add_selected(int count) {
    return 'Add ($count)';
  }

  @override
  String get already_in_list => 'Already in this list';

  @override
  String get nothing_to_add => 'Nothing to add';

  @override
  String items_added(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items added',
      one: '1 item added',
    );
    return '$_temp0';
  }

  @override
  String list_item_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'Empty',
    );
    return '$_temp0';
  }

  @override
  String list_books_read(int read, int total) {
    return '$read of $total read';
  }

  @override
  String get list_sort_manual => 'Manual (drag to reorder)';

  @override
  String get list_sort_name_asc => 'Name A–Z';

  @override
  String get list_sort_name_desc => 'Name Z–A';

  @override
  String get list_sort_newest => 'Newest added first';

  @override
  String get list_sort_oldest => 'Oldest added first';

  @override
  String get list_saved => 'List saved';

  @override
  String get list_deleted => 'List deleted';

  @override
  String get share_list => 'Share list';

  @override
  String get share_list_image => 'Share image';

  @override
  String get share_list_preparing => 'Preparing image…';

  @override
  String get trope => 'Trope';

  @override
  String get tropes => 'Trope(s)';

  @override
  String get search_or_add_trope => 'Type to search or add new trope';

  @override
  String get dropdown_tropes => 'Tropes';

  @override
  String get trope_no_commas => 'Trope names can\'t contain commas';

  @override
  String get discovery_field_trope => 'trope';

  @override
  String get list_type_tropes => 'Tropes';

  @override
  String get breakdown_tropes => 'Tropes';

  @override
  String get select_tropes => 'Select Tropes';

  @override
  String get search_tropes => 'Search tropes...';

  @override
  String get popular_tropes => 'Popular Tropes';

  @override
  String get all_tropes => 'All Tropes';

  @override
  String get and_all_tropes => 'AND: must have all selected tropes';

  @override
  String get or_any_trope => 'OR: matches any selected trope';

  @override
  String get top_tropes_by_rating => 'Top Tropes by Rating';

  @override
  String get top_tropes_by_rating_hint =>
      'Read books only, at least 3 rated books per trope';

  @override
  String get reading_club => 'Reading club';

  @override
  String get book_list_field => 'List';

  @override
  String get type_or_pick_value => 'Type a new value or pick one';

  @override
  String get acquired_date_format_hint => 'YYYY or YYYY-MM-DD';

  @override
  String get invalid_value => 'Invalid value';

  @override
  String tbr_bulk_over_limit(int total, int limit) {
    return 'This would leave $total books in your TBR, over your limit of $limit. Select fewer books or raise the limit.';
  }

  @override
  String other_books_in_saga_have(String values) {
    return 'Other books in this saga have: $values';
  }

  @override
  String get fill_per_book_section => 'Type a value per book';

  @override
  String get fill_per_book_hint =>
      'For fields that are different for every book. You get the books with the field empty and type each value.';

  @override
  String save_n_books(int count) {
    return 'Save $count book(s)';
  }

  @override
  String merge_variants_title(String variants, String value, String field) {
    return 'Merge $variants into \"$value\" ($field)';
  }

  @override
  String suggestion_merge_desc(int count) {
    return 'These values only differ in accents, capital letters or punctuation. $count book(s) will use the merged value.';
  }

  @override
  String saga_duplicate_number_title(String saga, String number, int count) {
    return 'Saga \"$saga\": $count books share number $number';
  }

  @override
  String saga_missing_number_title(String saga, int count) {
    return 'Saga \"$saga\": $count book(s) without a number';
  }

  @override
  String get suggestion_saga_numbering_desc =>
      'The other books in the saga are numbered. Tap a book to open it and fix its number.';

  @override
  String suggestion_author_peers_desc(
    int count,
    int total,
    String author,
    String value,
    String field,
  ) {
    return '$count/$total books by $author have \"$value\" as $field';
  }

  @override
  String suggestion_saga_peers_desc(
    int count,
    int total,
    String saga,
    String value,
    String field,
  ) {
    return '$count/$total books in the saga \"$saga\" have \"$value\" as $field';
  }

  @override
  String get suggestion_saga_duplicate_desc =>
      'Two books in a saga shouldn\'t share a number. Tap a book to open it and fix its number.';

  @override
  String get spelling_variants => 'Spelling variants';

  @override
  String get needs_review => 'Needs review';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get review_books => 'Review books';

  @override
  String club_daily_pages_percent(int pages, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: '$pages pages',
      one: '1 page',
    );
    return '$_temp0 ($percent%) a day';
  }

  @override
  String club_daily_percent(String percent) {
    return '$percent% a day';
  }

  @override
  String club_days_left(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String get club_target_passed => 'Target date passed';

  @override
  String get club_book_finished => 'Book finished';

  @override
  String get club_add_target_hint => 'Add a target date to see your daily goal';

  @override
  String get book_details_section_reading => 'Reading';

  @override
  String get book_details_section_author_genre => 'Author & genre';

  @override
  String get book_details_section_series => 'Series';

  @override
  String get book_details_section_edition => 'Edition';

  @override
  String get book_details_section_my_copy => 'My copy';

  @override
  String get release_date_precision_year => 'Year';

  @override
  String get release_date_select_month => 'Select month';

  @override
  String release_date_hint_year(String example) {
    return 'Shown as \"$example\". Type the year.';
  }

  @override
  String release_date_hint_month(String example) {
    return 'Shown as \"$example\". Pick the month and year.';
  }

  @override
  String release_date_hint_day(String example) {
    return 'Shown as \"$example\". Pick the exact day.';
  }

  @override
  String get cover_and_description => 'Cover & Description';

  @override
  String get cover_image_url => 'Cover image URL';

  @override
  String get cover_image_url_hint => 'Paste a link to the cover image';

  @override
  String get book_description => 'Description';

  @override
  String get manual_metadata_hint =>
      'If you change these, refreshing the book won\'t replace them. Clear both to fetch them again.';

  @override
  String get metadata_set_manually =>
      'The cover and description were set manually. Clear them in Edit Book to fetch them again.';

  @override
  String get catalog_owned => 'Owned';

  @override
  String get catalog_missing => 'Missing';

  @override
  String get catalog_search_hint => 'Search this author\'s books';

  @override
  String get catalog_filter_all => 'All';

  @override
  String get catalog_filter_unread => 'Unread';

  @override
  String catalog_language(String language) {
    return 'Language: $language';
  }

  @override
  String get catalog_any_language => 'Any language';

  @override
  String get catalog_sort_oldest => 'Oldest first';

  @override
  String get catalog_sort_newest => 'Newest first';

  @override
  String get catalog_sort_title => 'Title A–Z';

  @override
  String catalog_sources(String sources) {
    return 'Sources: $sources';
  }

  @override
  String catalog_source_unavailable(String source) {
    return '$source unavailable';
  }

  @override
  String get catalog_other_books => 'Other books';

  @override
  String get catalog_all_books => 'All books';

  @override
  String get catalog_year_unknown => 'Year unknown';

  @override
  String catalog_saga_owned(int count) {
    return '$count in your library';
  }

  @override
  String get catalog_owned_tag => 'In library';

  @override
  String get catalog_library_only_tag => 'Only in your library';

  @override
  String get catalog_add_to_library => 'Add to my library';

  @override
  String get catalog_add_tbreleased => 'Add as TBReleased';

  @override
  String get catalog_link_existing => 'This is a book I already have…';

  @override
  String get catalog_pick_book => 'Which of your books is it?';

  @override
  String get catalog_not_my_copy => 'Not my copy';

  @override
  String get catalog_hide => 'Hide from this list';

  @override
  String get catalog_unhide => 'Show in this list again';

  @override
  String catalog_show_hidden(int count) {
    return 'Show hidden ($count)';
  }

  @override
  String get catalog_dont_show_hidden => 'Don\'t show hidden';

  @override
  String get catalog_open_book => 'Open book';

  @override
  String get catalog_no_matches => 'No books match';

  @override
  String get catalog_load_failed =>
      'Couldn\'t reach Open Library or Google Books. Pull to retry.';

  @override
  String get widget_header => 'CURRENTLY READING';

  @override
  String get widget_start_timer => 'Start timer';

  @override
  String get widget_no_books => 'No books in progress';

  @override
  String get widget_open_app => 'Tap to open My Book Vault';

  @override
  String get widget_pick_title => 'Choose a book';

  @override
  String get widget_pick_empty =>
      'Mark a book as Started in My Book Vault to show it here.';

  @override
  String widget_timer_running(String title) {
    return 'Timer already running for $title';
  }

  @override
  String widget_session_saved(String duration) {
    return 'Reading session saved: $duration';
  }

  @override
  String get widget_paused => 'Paused';

  @override
  String get widget_previous_book => 'Previous book';

  @override
  String get widget_next_book => 'Next book';

  @override
  String get widget_timer_channel => 'Reading timer';

  @override
  String widget_pages_progress(int current, int total) {
    return 'p. $current / $total';
  }

  @override
  String widget_pages_only(int current) {
    return 'p. $current';
  }

  @override
  String widget_time_left_minutes(int minutes) {
    return '~$minutes min left';
  }

  @override
  String widget_time_left_hours(int hours) {
    return '~$hours h left';
  }

  @override
  String widget_time_left_hours_minutes(int hours, int minutes) {
    return '~$hours h $minutes min left';
  }

  @override
  String get year_summary_title => 'Year Summary';

  @override
  String year_summary_card_title(String year) {
    return '$year Year Summary';
  }

  @override
  String get year_summary_card_subtitle =>
      'Genres, median pages, language, format & pace';

  @override
  String get year_summary_median_pages => 'Median Pages';

  @override
  String year_summary_avg_pages(String avg) {
    return 'Avg $avg';
  }

  @override
  String year_summary_avg_total_pages(String avg, String total) {
    return 'Avg $avg · $total total';
  }

  @override
  String year_summary_five_star_count(int count) {
    return '$count five-star';
  }

  @override
  String get year_summary_reading_time => 'Reading Time';

  @override
  String year_summary_days_streak(int days, int streak) {
    return '${days}d read · ${streak}d streak';
  }

  @override
  String year_summary_days_read(int days) {
    return '$days days read';
  }

  @override
  String get year_summary_challenge_title => 'Year Challenge';

  @override
  String get year_summary_taste_section => 'Taste & Breakdown';

  @override
  String get year_summary_top_genres => 'Top Genres';

  @override
  String get year_summary_top_tropes => 'Top Tropes';

  @override
  String get year_summary_top_authors => 'Most Read Authors';

  @override
  String get year_summary_languages => 'Languages';

  @override
  String get year_summary_formats => 'Formats';

  @override
  String get year_summary_format_language => 'Format × Language';

  @override
  String get year_summary_editorials => 'Top Editorials';

  @override
  String get year_summary_places => 'Where Books Came From';

  @override
  String get year_summary_series_vs_standalone => 'Series vs. Standalone';

  @override
  String get year_summary_sagas_completed => 'Sagas Completed';

  @override
  String get year_summary_pace_section => 'Pace & Habits';

  @override
  String get year_summary_books_per_month => 'Books per Month';

  @override
  String year_summary_best_month(String month, int count) {
    return 'Best: $month ($count)';
  }

  @override
  String year_summary_quietest_month(String month, int count) {
    return 'Quietest: $month ($count)';
  }

  @override
  String year_summary_median_days(String median, String avg) {
    return 'Median ${median}d · Avg ${avg}d per book';
  }

  @override
  String get year_summary_fastest => 'Fastest';

  @override
  String get year_summary_slowest => 'Slowest';

  @override
  String get year_summary_longest_streak => 'Longest Streak';

  @override
  String get year_summary_peak_time => 'Peak Reading Time';

  @override
  String get year_summary_rereads => 'Rereads';

  @override
  String get year_summary_dnfs => 'DNFs';

  @override
  String get year_summary_tandem => 'Tandem';

  @override
  String get year_summary_club_reads => 'Club Reads';

  @override
  String get year_summary_highlights_section => 'Book Highlights';

  @override
  String get year_summary_shortest => 'Shortest';

  @override
  String get year_summary_longest => 'Longest';

  @override
  String get year_summary_highest_rated => 'Highest Rated';

  @override
  String get year_summary_rating_criteria => 'Rating Criteria Averages';

  @override
  String get year_summary_publication_years => 'Publication Years';

  @override
  String get year_summary_oldest => 'Oldest';

  @override
  String get year_summary_newest => 'Newest';

  @override
  String year_summary_new_releases_vs_backlist(
    int newReleases,
    String year,
    int backlist,
  ) {
    return '$newReleases new releases ($year) · $backlist backlist';
  }

  @override
  String get year_summary_share => 'Share Year Summary';

  @override
  String get year_summary_share_image => 'Share image';

  @override
  String get year_summary_share_preparing => 'Preparing image…';

  @override
  String year_summary_share_header(String year) {
    return '$year Reading Summary';
  }

  @override
  String year_summary_med_pages_chip(String pages) {
    return '$pages med. pages';
  }

  @override
  String get year_summary_slot_late_night => 'Late night (0–6h)';

  @override
  String get year_summary_slot_morning => 'Morning (6–12h)';

  @override
  String get year_summary_slot_afternoon => 'Afternoon (12–18h)';

  @override
  String get year_summary_slot_night => 'Night (18–24h)';

  @override
  String year_summary_days_short(int days) {
    return '${days}d';
  }

  @override
  String year_summary_pages_short(int pages) {
    return '${pages}p';
  }

  @override
  String year_summary_no_data(String year) {
    return 'No books finished in $year yet.';
  }

  @override
  String get year_summary_books_read => 'Books Read';

  @override
  String year_summary_books_chip(int count) {
    return '$count books';
  }

  @override
  String get onboarding_skip => 'Skip';

  @override
  String get onboarding_back => 'Back';

  @override
  String get onboarding_slide1_title => 'Your library, organized in seconds';

  @override
  String get onboarding_slide1_desc =>
      'Scan barcodes, search by ISBN, or add books manually — including sagas, bundles, and editions.';

  @override
  String get onboarding_slide1_badge => 'Auto-fill via ISBN';

  @override
  String get onboarding_slide1_scan_sub =>
      'Cover, author, pages & saga fetched';

  @override
  String get onboarding_slide2_title => 'Track progress & time your reads';

  @override
  String get onboarding_slide2_desc =>
      'Update by page or percentage, use the built-in chronometer, and sync chapters with Tandem Reading.';

  @override
  String get onboarding_slide2_timer_label => 'Reading Chronometer';

  @override
  String get onboarding_slide2_logged => 'Logged today · 1h 12m';

  @override
  String get onboarding_slide2_streak => '12-day streak';

  @override
  String get onboarding_slide3_title => 'Curate, discover & recap';

  @override
  String get onboarding_slide3_desc =>
      'Manage custom lists, reading clubs, and TBR limits — then explore your stats and yearly recap.';

  @override
  String get onboarding_slide3_tbr_title => 'TBR Queue';

  @override
  String get onboarding_slide3_tbr_sub => 'Cap your next reads';

  @override
  String get onboarding_slide3_lists_title => 'Custom Lists';

  @override
  String get onboarding_slide3_lists_sub => 'Share cover grids as PNG';

  @override
  String get onboarding_slide3_random_title => 'Random Picker';

  @override
  String get onboarding_slide3_random_sub => 'Pick by books or filters';

  @override
  String get onboarding_slide3_summary_title => 'Year Summary';

  @override
  String get onboarding_slide3_summary_sub => 'Charts & shareable recap';

  @override
  String get onboarding_slide4_theme_label => 'Theme';

  @override
  String get onboarding_slide4_begin_label => 'How would you like to begin?';

  @override
  String get onboarding_action_add_title => 'Add your first book';

  @override
  String get onboarding_action_add_sub => 'Scan barcode, ISBN, or manual entry';

  @override
  String get onboarding_action_import_title => 'Import from Goodreads / CSV';

  @override
  String get onboarding_action_import_sub => 'Bring your existing library';

  @override
  String get onboarding_action_backup_title => 'Restore Cloud Backup';

  @override
  String get onboarding_action_backup_sub => 'Sign in with Google to sync';

  @override
  String get onboarding_go_to_library => 'Or go straight to my library';

  @override
  String get tutorial_search_hint =>
      'Search topics (Goodreads, TBR, backup...)';

  @override
  String tutorial_matching_topics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matching topics',
      one: '1 matching topic',
    );
    return '$_temp0';
  }

  @override
  String tutorial_no_matches(String query) {
    return 'No tutorial topics match \"$query\"';
  }

  @override
  String get tutorial_replay_title => 'Replay Welcome Guide';

  @override
  String get tutorial_replay_subtitle => 'View the 4-step intro again';

  @override
  String get tutorial_go_home => 'Open Home';

  @override
  String get tutorial_go_add_book => 'Add a book';

  @override
  String get tutorial_go_my_books => 'Open My Books';

  @override
  String get tutorial_go_statistics => 'Open Statistics';

  @override
  String get tutorial_go_random => 'Open Random';

  @override
  String get tutorial_go_cloud_sync => 'Open Cloud Sync';

  @override
  String get tutorial_go_import_export => 'Open Import / Export';

  @override
  String get tutorial_go_library_tools => 'Open Library Tools';

  @override
  String get hint_badge => 'Quick Tip';

  @override
  String get hint_got_it => 'Got it';

  @override
  String get hint_home_title => 'Start building your library';

  @override
  String get hint_home_body =>
      'Tap + to scan a barcode, auto-fill by ISBN, or add a book manually. You can also import a Goodreads CSV from Settings.';

  @override
  String get hint_home_action => 'Add first book';

  @override
  String get hint_lists_title => 'Organize with custom lists';

  @override
  String get hint_lists_body =>
      'Each list holds one type (Books, Authors, Sagas, Genres, or Tropes) with its own icon. Sort manually and share any list as a cover-grid PNG.';

  @override
  String get hint_lists_action => 'Create first list';

  @override
  String get hint_tbr_title => 'How TBR works';

  @override
  String get hint_tbr_body =>
      'Flag unread books as TBR from any book\'s detail screen to line up your next reads. Set a TBR limit in Settings → Library Display.';

  @override
  String get hint_clubs_title => 'Track reading clubs';

  @override
  String get hint_clubs_body =>
      'Add a book to a Reading Club from its detail screen with a target finish date to see your daily page goal here.';
}
