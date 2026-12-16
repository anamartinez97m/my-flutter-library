// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get app_title => 'My Book Vault';

  @override
  String get home => 'Inicio';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get random => 'Aleatorio';

  @override
  String get settings => 'Ajustes';

  @override
  String get search_by_title => 'Título';

  @override
  String get search_by_isbn => 'ISBN';

  @override
  String get search_by_author => 'Autor';

  @override
  String get search_by_genre => 'Género';

  @override
  String get search_by_editorial => 'Editorial';

  @override
  String get search_label => 'Buscar';

  @override
  String get search_hint => 'Buscar libros...';

  @override
  String get add_book => 'Añadir Libro';

  @override
  String get edit_book => 'Editar Libro';

  @override
  String get delete_book => 'Eliminar Libro';

  @override
  String get unknown_title => 'Título Desconocido';

  @override
  String get book_name => 'Nombre';

  @override
  String get isbn => 'ISBN';

  @override
  String isbn_with_colon(Object isbn) {
    return 'ISBN: $isbn';
  }

  @override
  String get author => 'Autor';

  @override
  String author_with_colon(Object author) {
    return 'Autor: $author';
  }

  @override
  String get saga => 'Saga';

  @override
  String get saga_universe => 'Universo de la Saga';

  @override
  String saga_with_colon(Object saga) {
    return 'Saga: $saga';
  }

  @override
  String get saga_number => 'Número de Saga';

  @override
  String get pages => 'Páginas';

  @override
  String get publication_year => 'Año de Publicación';

  @override
  String get editorial => 'Editorial';

  @override
  String get genre => 'Género';

  @override
  String genre_with_colon(Object genre) {
    return 'Género: $genre';
  }

  @override
  String get place => 'Lugar';

  @override
  String get format => 'Formato';

  @override
  String format_with_colon(Object format) {
    return 'Formato: $format';
  }

  @override
  String get format_saga => 'Formato Saga';

  @override
  String get status => 'Estado de Lectura';

  @override
  String get loaned => 'Prestado';

  @override
  String get date_created => 'Fecha de Creación';

  @override
  String language_with_colon(Object language) {
    return 'Idioma: $language';
  }

  @override
  String get my_rating => 'Mi Valoración';

  @override
  String get times_read => 'Veces Leído';

  @override
  String get date_started_reading => 'Fecha de Inicio de Lectura';

  @override
  String get date_finished_reading => 'Fecha de Finalización de Lectura';

  @override
  String get my_review => 'Mi Reseña';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get clear => 'Limpiar';

  @override
  String get apply => 'Aplicar';

  @override
  String get delete => 'Eliminar';

  @override
  String get add => 'Agregar';

  @override
  String get duration_label => 'Duración';

  @override
  String get enter_valid_number =>
      'Por favor ingresa un número válido (1 o mayor)';

  @override
  String get import_csv => 'Importar desde CSV';

  @override
  String get export_csv => 'Exportar a CSV';

  @override
  String get download_csv_import_template =>
      'Descargar plantilla CSV de importación';

  @override
  String csv_template_saved(Object path) {
    return 'Plantilla CSV guardada en $path';
  }

  @override
  String error_downloading_csv_template(Object error) {
    return 'Error al descargar la plantilla CSV: $error';
  }

  @override
  String get create_backup => 'Crear Copia de Seguridad';

  @override
  String get backup_canceled => 'Copia de Seguridad Cancelada';

  @override
  String backup_created_successfully(Object backup_path) {
    return 'Copia de Seguridad Creada Exitosamente!\n $backup_path';
  }

  @override
  String get replace_database => 'Reemplazar Base de Datos';

  @override
  String get database_restored_successfully =>
      'Base de Datos Restaurada Exitosamente!';

  @override
  String import_backup_error(Object error) {
    return 'Error importando copia de seguridad: $error';
  }

  @override
  String error_importing_backup(Object error) {
    return 'Error importando copia de seguridad: $error';
  }

  @override
  String get import_backup => 'Importar Copia de Seguridad';

  @override
  String get import_database_backup => 'Importar Base de Datos';

  @override
  String get import_backup_confirmation =>
      'Esta acción reemplazará tu base de datos actual con la copia de seguridad. Todos los datos actuales se perderán. ¿Estás seguro?';

  @override
  String get select_backup_file => 'Seleccionar archivo de copia de seguridad';

  @override
  String get delete_all_data => 'Eliminar Todos los Datos';

  @override
  String get creating_backup => 'Creando Copia de Seguridad...';

  @override
  String get importing_books => 'Importando Libros...';

  @override
  String get importing_backup => 'Importando Copia de Seguridad...';

  @override
  String get deleting_all_data => 'Eliminando Todos los Datos...';

  @override
  String get delete_all_data_confirmation =>
      'Esta acción eliminará permanentemente todos los libros de tu biblioteca. Esta acción no se puede deshacer!\n\n¿Estás seguro de que quieres continuar?';

  @override
  String deleted_books(Object count) {
    return 'Eliminados $count libros exitosamente';
  }

  @override
  String error_creating_backup(Object error) {
    return 'Error al crear la copia de seguridad: $error';
  }

  @override
  String error_importing_csv(Object error) {
    return 'Error al importar CSV: $error';
  }

  @override
  String error_deleting_data(Object error) {
    return 'Error al eliminar los datos: $error';
  }

  @override
  String import_completed(Object importedCount, Object skippedCount) {
    return 'Importación completada!\nImportados: $importedCount libros\nSaltados: $skippedCount filas';
  }

  @override
  String get import_completed_with_duplicates =>
      'Importación completada con duplicados!';

  @override
  String imported_books(Object importedCount) {
    return 'Importados: $importedCount libros';
  }

  @override
  String skipped_rows(Object skippedCount) {
    return 'Saltados: $skippedCount filas';
  }

  @override
  String duplicates_found(Object duplicateCount) {
    return 'Duplicados encontrados: $duplicateCount libros';
  }

  @override
  String get duplicate_books_not_imported =>
      'Libros duplicados (no importados):';

  @override
  String get books_already_exist =>
      'Estos libros ya existen en tu biblioteca. Puedes añadirlos manualmente si lo deseas.';

  @override
  String more_books(Object count) {
    return '... y $count más';
  }

  @override
  String get ok => 'OK';

  @override
  String get permanently_delete_all_books_from_the_database =>
      'Eliminar permanentemente todos los libros de la base de datos';

  @override
  String get light_theme_colors => 'Colores de Tema Claro';

  @override
  String get dark_theme_colors => 'Colores de Tema Oscuro';

  @override
  String get theme_mode => 'Modo de Tema';

  @override
  String get create_database_backup => 'Crear Copia de Seguridad';

  @override
  String get save_a_copy_of_your_library_database =>
      'Guardar una copia de tu base de datos de biblioteca';

  @override
  String get manage_dropdown_values => 'Gestionar valores de desplegable';

  @override
  String get manage_dropdown_values_hint =>
      'Gestionar valores de desplegable para estado, idioma, lugar, formato y formato saga.';

  @override
  String get import_from_csv_hint =>
      'Columnas CSV personalizado: Title, Author, ISBN, ASIN, Saga, N_Saga, Saga Universe, Format Saga, Status, Editorial, Language, Place, Format, Genre, Pages, Original Publication Year, Loaned, Date Read Initial, Date Read Final, Read Count, My Rating, My Review, Notes, Price, Release Date, Is Bundle, Bundle Count, TBR, Is Tandem, Cover URL, Description, Created At, Acquired Date';

  @override
  String get import_from_csv_tbreleased =>
      'Para libros no publicados use estado TBReleased';

  @override
  String get import_from_csv => 'Importar libro desde CSV';

  @override
  String get import_from_csv_file => 'Importar libros desde un archivo CSV';

  @override
  String get restore_a_copy_of_your_library_database =>
      'Restaurar una copia de tu base de datos de biblioteca';

  @override
  String get theme => 'Tema';

  @override
  String get theme_light => 'Claro';

  @override
  String get theme_dark => 'Oscuro';

  @override
  String get theme_system => 'Según el sistema';

  @override
  String get language => 'Idioma';

  @override
  String get english => 'Inglés';

  @override
  String get spanish => 'Español';

  @override
  String get total_books => 'Total de Libros';

  @override
  String get latest_book_added => 'Último Libro Añadido';

  @override
  String get books_by_status => 'Libros por Estado';

  @override
  String get books_by_language => 'Libros por Idioma';

  @override
  String get books_by_format => 'Libros por Formato';

  @override
  String get no_books_in_database => 'No hay libros en la base de datos';

  @override
  String get top_10_editorials => 'Top 10 Editoriales';

  @override
  String get top_10_authors => 'Top 10 Autores';

  @override
  String get get_random_book => 'Obtener Libro Aleatorio';

  @override
  String get filters => 'Filtros';

  @override
  String get any => 'Cualquiera';

  @override
  String get confirm_delete =>
      '¿Estás seguro de que quieres eliminar este libro?';

  @override
  String get confirm_delete_all =>
      'Esto eliminará permanentemente TODOS los libros de tu biblioteca. ¡Esta acción no se puede deshacer!\\n\\n¿Estás seguro de que quieres continuar?';

  @override
  String get book_added_successfully => '¡Libro añadido con éxito!';

  @override
  String get book_updated_successfully => '¡Libro actualizado con éxito!';

  @override
  String get book_deleted_successfully => '¡Libro eliminado con éxito!';

  @override
  String get no_books_found => 'No se encontraron libros';

  @override
  String get no_data => 'Sin datos';

  @override
  String get reading_information => 'Información de Lectura (Opcional)';

  @override
  String get add_read => 'Añadir Lectura';

  @override
  String get tap_hearts_to_rate =>
      'Toca los corazones para valorar (toca de nuevo para medio corazón)';

  @override
  String get top_5_genres => 'Top 5 Géneros';

  @override
  String get about_box_children =>
      'Aplicación desarrollada con Flutter/Dart.\n Permite gestionar tu biblioteca personal y recibir recomendaciones de lectura personalizadas.';

  @override
  String get sort_and_filter => 'Ordenar y Filtrar';

  @override
  String get empty => 'Vacío';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get isbn_asin => 'ISBN/ASIN';

  @override
  String get bundle => 'Paquete';

  @override
  String get part_of_bundle => 'Parte del paquete';

  @override
  String get tandem => 'Tándem';

  @override
  String get saga_format_without_saga => 'Formato de Saga Sin Saga';

  @override
  String get saga_format_without_n_saga => 'Formato de Saga Sin N_Saga';

  @override
  String get saga_without_format_saga => 'Saga Sin Formato de Saga';

  @override
  String get publication_year_empty => 'Año de Publicación';

  @override
  String get rating_filter => 'Valoración';

  @override
  String pages_with_colon(Object pages) {
    return 'Páginas: $pages';
  }

  @override
  String get max_tbr_books_description =>
      'Número máximo de libros que puedes marcar como \'Por Leer\' a la vez:';

  @override
  String max_tbr_books_subtitle(Object tbrLimit) {
    return 'Libros máximos en \'Por Leer\': $tbrLimit';
  }

  @override
  String get set_tbr_limit => 'Establecer Límite TBR';

  @override
  String get tbr_limit => 'Límite TBR';

  @override
  String get books => 'libros';

  @override
  String get please_enter_valid_number =>
      'Por favor ingresa un número válido mayor a 0';

  @override
  String get maximum_limit_200_books => 'Límite máximo es de 200 libros';

  @override
  String get range_1_200_books => 'Rango: 1-200 libros';

  @override
  String get this_is_a_bundle => 'Esto es un paquete';

  @override
  String get check_if_this_book_contains_multiple_books =>
      'Marca si este libro contiene múltiples libros en un volumen';

  @override
  String get number_of_books_in_bundle => 'Número de libros en el paquete';

  @override
  String get bundle_count_input_hint =>
      'Usa los botones o toca el número para introducir una cantidad personalizada.';

  @override
  String get view_all_bundle_books => 'Ver todos los libros';

  @override
  String show_more_bundle_volumes(int count) {
    return 'Mostrar más volúmenes ($count restantes)';
  }

  @override
  String get saga_numbers_optional => 'Números de saga (opcional)';

  @override
  String get saga_number_n_saga => 'Número de saga (N_Saga)';

  @override
  String get book_title => 'Título del libro';

  @override
  String get authors => 'Autor(es)';

  @override
  String get original_publication_year => 'Año de publicación original';

  @override
  String get started => 'Iniciado';

  @override
  String get finished => 'Terminado';

  @override
  String get search_books_by_title => 'Buscar libros por título';

  @override
  String get stop_timer => 'Detener temporizador';

  @override
  String get do_you_want_to_stop_the_reading_timer =>
      '¿Quieres detener el temporizador de lectura?';

  @override
  String get stop => 'Detener';

  @override
  String get timer_is_running => 'El temporizador está en ejecución';

  @override
  String get exit => 'Salir';

  @override
  String get start => 'Iniciar';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get stop_save => 'Detener y guardar';

  @override
  String get quick_add => 'Agregar rápido';

  @override
  String add_book_s(Object count) {
    return 'Agregar $count libro(s)';
  }

  @override
  String get bundle_book_details => 'Detalles del libro del paquete';

  @override
  String select_label(Object label) {
    return 'Seleccionar $label';
  }

  @override
  String get full_date => 'Fecha completa';

  @override
  String get year_only => 'Solo año';

  @override
  String get add_session => 'Agregar sesión';

  @override
  String get enter_year => 'Ingresar año';

  @override
  String get please_enter_valid_year => 'Por favor ingresa un año válido';

  @override
  String get edit => 'Editar';

  @override
  String get close => 'Cerrar';

  @override
  String get proceed => 'Continuar';

  @override
  String get create => 'Crear';

  @override
  String get confirm => 'Confirmar';

  @override
  String get error => 'Error';

  @override
  String get success => 'Éxito';

  @override
  String get warning => 'Advertencia';

  @override
  String get info => 'Información';

  @override
  String get loading => 'Cargando';

  @override
  String get search => 'Buscar';

  @override
  String get filter => 'Filtrar';

  @override
  String get sort => 'Ordenar';

  @override
  String get reset => 'Restablecer';

  @override
  String get back => 'Atrás';

  @override
  String get next => 'Siguiente';

  @override
  String get previous => 'Anterior';

  @override
  String get stop_timer_question => '¿Detener temporizador?';

  @override
  String get confirm_restore => 'Confirmar Restauración';

  @override
  String get confirm_restore_message =>
      'Esto reemplazará tu base de datos actual. ¡Asegúrate de tener una copia de seguridad!';

  @override
  String get restore => 'Restaurar';

  @override
  String get add_another => 'Añadir otro';

  @override
  String get go_to_home => 'Ir al inicio';

  @override
  String get missing_information => 'Información faltante';

  @override
  String get enable_release_notification =>
      'Habilitar notificación de lanzamiento';

  @override
  String get add_to_tbr => 'Añadir a TBR (Para Leer)';

  @override
  String get tbr_limit_reached => 'Límite TBR alcanzado';

  @override
  String get mark_as_tandem_book => 'Marcar como libro Tándem';

  @override
  String get scan_isbn => 'Escanear ISBN';

  @override
  String get customize_home_filters => 'Personalizar filtros de inicio';

  @override
  String get normal_filters => 'Filtros normales';

  @override
  String get advanced_filters => 'Filtros avanzados';

  @override
  String get select_all => 'Seleccionar todo';

  @override
  String get clear_all => 'Limpiar todo';

  @override
  String books_removed_from_tbr(Object bookName) {
    return '$bookName eliminado de TBR';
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
  String get no_books_from_decade => 'No hay libros leídos de esta década';

  @override
  String decade_book_count(Object decade, Object totalCount) {
    return '$decade ($totalCount libros)';
  }

  @override
  String get import_from_goodreads => 'Importar desde Goodreads';

  @override
  String get import_all_books => 'Importar todos los libros';

  @override
  String get import_books_from_tag =>
      'Importar libros de una etiqueta específica';

  @override
  String add_dropdown_value(Object valueType) {
    return 'Añadir $valueType';
  }

  @override
  String edit_dropdown_value(Object valueType) {
    return 'Editar $valueType';
  }

  @override
  String get cannot_delete => 'No se puede eliminar';

  @override
  String get delete_value => 'Eliminar valor';

  @override
  String get replace_with_existing_value => 'Reemplazar con valor existente';

  @override
  String get create_new_value => 'Crear nuevo valor';

  @override
  String get delete_completely => 'Eliminar completamente (puede fallar)';

  @override
  String get new_year_challenge => 'Nuevo reto anual';

  @override
  String edit_year_challenge(Object year) {
    return 'Editar reto $year';
  }

  @override
  String get delete_challenge => 'Eliminar reto';

  @override
  String get year_challenges => 'Retos anuales';

  @override
  String best_book_of_year(Object year) {
    return 'Mejor libro de $year';
  }

  @override
  String get best_book_competition => 'Competencia del Mejor Libro';

  @override
  String get winner => 'Ganador';

  @override
  String get nominees => 'Nominados';

  @override
  String get tournament_tree => 'Árbol del Torneo';

  @override
  String get quarterly_winners => 'Ganadores Trimestrales';

  @override
  String get semifinals => 'Semifinales';

  @override
  String get last => 'Final';

  @override
  String get monthly_winners => 'Ganadores Mensuales';

  @override
  String no_books_read_year(Object year) {
    return 'No hay libros leídos en $year';
  }

  @override
  String get no_competition_data => 'No hay datos de competencia disponibles';

  @override
  String error_loading_competition(Object error) {
    return 'Error al cargar datos de competencia: $error';
  }

  @override
  String get update_available_title => 'Actualización Disponible';

  @override
  String get update_available_message =>
      'Una nueva versión de My Book Vault está disponible. Actualiza ahora para obtener las últimas funciones y mejoras.';

  @override
  String get update_now => 'Actualizar';

  @override
  String get update_later => 'Más tarde';

  @override
  String get admin_mode => 'Modo Administrador';

  @override
  String get admin_mode_subtitle =>
      'Habilitar funciones avanzadas como importación CSV de administrador';

  @override
  String get admin_csv_import => 'Importación CSV Admin';

  @override
  String get admin_csv_import_subtitle =>
      'Revisar y editar cada libro antes de importar';

  @override
  String get admin_bundle_csv_import => 'Importación CSV de Paquetes Admin';

  @override
  String get admin_bundle_csv_import_subtitle =>
      'Importar y revisar libros individuales dentro de paquetes';

  @override
  String get default_values => 'Valores Predeterminados';

  @override
  String get default_values_subtitle =>
      'Límite TBR, Orden, Filtros de Inicio, Campos de Tarjeta';

  @override
  String get import_export => 'Importar/Exportar';

  @override
  String get import_export_subtitle => 'CSV y Copia de Seguridad';

  @override
  String get customize_home_filters_subtitle =>
      'Seleccionar qué filtros mostrar en la pantalla de inicio';

  @override
  String get customize_card_fields => 'Personalizar Campos de Tarjeta';

  @override
  String get customize_card_fields_subtitle =>
      'Seleccionar qué datos mostrar en las tarjetas de libros';

  @override
  String fields_selected(Object count) {
    return '$count campos seleccionados';
  }

  @override
  String get default_sort_order => 'Orden Predeterminado';

  @override
  String get default_sort_order_subtitle =>
      'Establecer el orden predeterminado para tu lista de libros';

  @override
  String get sort_by => 'Ordenar Por';

  @override
  String get date_added => 'Fecha de Adición';

  @override
  String get ascending => 'Ascendente';

  @override
  String get descending => 'Descendente';

  @override
  String get export_to_csv => 'Exportar a CSV';

  @override
  String get export_to_excel => 'Exportar a Excel';

  @override
  String get preparing_csv_export => 'Preparando exportación CSV...';

  @override
  String get no_books_to_export => 'No hay libros para exportar';

  @override
  String get export_canceled => 'Exportación cancelada';

  @override
  String exported_books(Object count, Object path) {
    return 'Exportados $count libros a:\n$path';
  }

  @override
  String error_exporting_csv(Object error) {
    return 'Error al exportar a CSV: $error';
  }

  @override
  String get permission_required => 'Permiso Requerido';

  @override
  String get storage_permission_backup =>
      'Se necesita permiso de almacenamiento para crear copias de seguridad. ¿Desea conceder el permiso?';

  @override
  String get storage_permission_export =>
      'Se necesita permiso de almacenamiento para exportar archivos CSV. ¿Desea conceder el permiso?';

  @override
  String get grant_permission => 'Conceder Permiso';

  @override
  String get select_folder_save_backup =>
      'Seleccionar carpeta para guardar copia de seguridad';

  @override
  String get select_csv_file => 'Seleccionar archivo CSV';

  @override
  String get select_folder_save_csv => 'Seleccionar carpeta para guardar CSV';

  @override
  String get select_folder_save_excel_csv =>
      'Seleccionar carpeta para guardar CSV de Excel';

  @override
  String get please_select_csv_file => 'Por favor seleccione un archivo CSV';

  @override
  String get importing_books_from_csv => 'Importando libros desde CSV...';

  @override
  String get import_completed_title => 'Importación Completada';

  @override
  String import_result_message(
    Object imported,
    Object updated,
    Object skipped,
  ) {
    return 'Importados: $imported libros\nActualizados: $updated libros\nOmitidos: $skipped filas';
  }

  @override
  String get select_tag => 'Seleccionar etiqueta';

  @override
  String get deleting_all_books => 'Eliminando todos los libros...';

  @override
  String get goodreads_csv_hint =>
      'Columnas CSV de Goodreads: Title, Author, ISBN13, ASIN, My Rating, Publisher, Binding, Number of Pages, Original Publication Year, Date Read, Date Added, Bookshelves, Exclusive Shelf, My Review, Read Count. Los libros deben tener \"owned\" o \"read-loaned\" en estanterías para ser importados';

  @override
  String get manage_rating_field_names =>
      'Gestionar Nombres de Campos de Valoración';

  @override
  String get manage_rating_field_names_subtitle =>
      'Añadir, editar o eliminar nombres de criterios de valoración';

  @override
  String get manage_club_names => 'Gestionar Nombres de Clubes';

  @override
  String get manage_club_names_subtitle =>
      'Renombrar o eliminar clubes de lectura';

  @override
  String get theme_main => 'Principal';

  @override
  String get theme_ocean => 'Océano';

  @override
  String get theme_royal => 'Real';

  @override
  String get warm_earth => 'Tierra Cálida';

  @override
  String get vibrant_sunset => 'Atardecer Vibrante';

  @override
  String get soft_pastel => 'Pastel Suave';

  @override
  String get deep_ocean => 'Océano Profundo';

  @override
  String get custom => 'Personalizado';

  @override
  String get mystic_purple => 'Púrpura Místico';

  @override
  String get deep_sea => 'Mar Profundo';

  @override
  String get warm_autumn => 'Otoño Cálido';

  @override
  String get edit_custom_light_palette => 'Editar Paleta Clara Personalizada';

  @override
  String get edit_custom_dark_palette => 'Editar Paleta Oscura Personalizada';

  @override
  String get primary => 'Primario';

  @override
  String get secondary => 'Secundario';

  @override
  String get tertiary => 'Terciario';

  @override
  String get pick_a_color => 'Elegir un Color';

  @override
  String get pick_a_custom_color => 'Elegir un Color Personalizado';

  @override
  String get hue => 'Tono';

  @override
  String get application_name => 'My Book Vault';

  @override
  String get application_legalese =>
      '© 2025 Ana Martínez Montañez. Todos los derechos reservados.';

  @override
  String get books_by_decade => 'Libros por Década';

  @override
  String get decade_label => 'Década: ';

  @override
  String get re_read_books => 'Libros Releídos';

  @override
  String get authors_title => 'Autores';

  @override
  String get saga_completion => 'Completitud de Sagas';

  @override
  String get books_by_saga => 'Libros por Saga';

  @override
  String get books_by_year => 'Libros por Año';

  @override
  String get reading_status_required => 'Estado de Lectura *';

  @override
  String get status_is_required => 'El estado es obligatorio';

  @override
  String get add_rating_criterion => 'Añadir Criterio de Valoración';

  @override
  String get no_books_match_filters =>
      'Ningún libro coincide con los filtros seleccionados';

  @override
  String get specific_number_of_books => 'Número específico de libros';

  @override
  String get unknown_show_as_question => 'Desconocido (mostrar como \"?\")';

  @override
  String get for_sagas_unknown_length =>
      'Para sagas con longitud desconocida o variable';

  @override
  String get continue_label => 'Continuar';

  @override
  String confirm_delete_value(Object value) {
    return '¿Estás seguro de que quieres eliminar \"$value\"?';
  }

  @override
  String get this_will_fail_constraint =>
      'Esto fallará si las restricciones de la base de datos lo impiden';

  @override
  String get field_name => 'Nombre del Campo';

  @override
  String get add_rating_field_name => 'Añadir Nombre de Campo de Valoración';

  @override
  String get edit_rating_field_name => 'Editar Nombre de Campo de Valoración';

  @override
  String get delete_rating_field_name =>
      'Eliminar Nombre de Campo de Valoración';

  @override
  String field_name_already_exists(Object name) {
    return 'El nombre de campo \"$name\" ya existe';
  }

  @override
  String added_value(Object value) {
    return 'Añadido \"$value\"';
  }

  @override
  String error_adding_field_name(Object error) {
    return 'Error al añadir nombre de campo: $error';
  }

  @override
  String updated_value(Object oldValue, Object newValue) {
    return 'Actualizado \"$oldValue\" a \"$newValue\"';
  }

  @override
  String error_updating_field_name(Object error) {
    return 'Error al actualizar nombre de campo: $error';
  }

  @override
  String confirm_delete_field(Object name) {
    return '¿Estás seguro de que quieres eliminar \"$name\"?';
  }

  @override
  String field_used_in_ratings(Object count) {
    return 'Este campo se usa en $count valoración(es). Se eliminarán.';
  }

  @override
  String deleted_value(Object value) {
    return 'Eliminado \"$value\"';
  }

  @override
  String error_deleting_field_name(Object error) {
    return 'Error al eliminar nombre de campo: $error';
  }

  @override
  String get about_rating_fields => 'Acerca de los Campos de Valoración';

  @override
  String get about_rating_fields_description =>
      'Estos son los nombres de criterios disponibles al valorar libros. Puedes añadir nombres personalizados, editarlos y asignar un porcentaje de peso a cada campo. Cuando los pesos están configurados y suman 100%, la valoración general se calculará como media ponderada.';

  @override
  String get no_rating_field_names =>
      'Aún no hay nombres de campos de valoración';

  @override
  String get default_suggestion => 'Sugerencia predeterminada';

  @override
  String get add_field_name => 'Añadir Nombre de Campo';

  @override
  String get edit_weight => 'Editar Peso';

  @override
  String get rating_field_weight => 'Peso';

  @override
  String get weight_range_hint => 'Introduce un valor de 0 a 100';

  @override
  String get weight_saved => 'Peso guardado';

  @override
  String total_weight(int weight) {
    return 'Total: $weight%';
  }

  @override
  String get weight_must_sum_to_100 =>
      'Debe sumar 100% para activar la valoración ponderada';

  @override
  String get weights_not_configured =>
      'Sin pesos configurados — usando media simple';

  @override
  String get rename_club => 'Renombrar Club';

  @override
  String get club_name => 'Nombre del Club';

  @override
  String get rename => 'Renombrar';

  @override
  String get delete_club => 'Eliminar Club';

  @override
  String delete_club_message(Object clubName, Object count, Object bookWord) {
    return '¿Eliminar \"$clubName\"?\n\nEsto eliminará $count $bookWord de este club.';
  }

  @override
  String club_already_exists(Object name) {
    return 'El club \"$name\" ya existe';
  }

  @override
  String renamed_club(Object oldName, Object newName) {
    return 'Renombrado \"$oldName\" a \"$newName\"';
  }

  @override
  String error_renaming_club(Object error) {
    return 'Error al renombrar club: $error';
  }

  @override
  String error_deleting_club(Object error) {
    return 'Error al eliminar club: $error';
  }

  @override
  String get no_clubs_yet => 'Aún no hay clubes';

  @override
  String get add_books_to_clubs_hint =>
      'Añade libros a clubes desde los detalles del libro';

  @override
  String get book_word => 'libro';

  @override
  String get books_word => 'libros';

  @override
  String get target_books_required => 'Libros Objetivo *';

  @override
  String get target_pages_optional => 'Páginas Objetivo (opcional)';

  @override
  String get notes_optional => 'Notas (opcional)';

  @override
  String get notes_hint => 'Cualquier nota sobre este reto';

  @override
  String get custom_challenges => 'Retos Personalizados';

  @override
  String get custom_challenges_hint =>
      'Añadir objetivos de lectura personalizados (ej., \"Leer 5 clásicos\", \"Terminar 3 series\")';

  @override
  String get goal_name => 'Nombre del objetivo';

  @override
  String get goal_name_hint => 'ej., Leer 5 clásicos';

  @override
  String get target => 'Objetivo';

  @override
  String get unit => 'Unidad';

  @override
  String get unit_hint => 'ej., libros, capítulos, páginas';

  @override
  String get enter_valid_target_books =>
      'Por favor ingrese un número válido de libros objetivo';

  @override
  String get enter_valid_target_or_custom =>
      'Por favor ingrese libros objetivo válidos o añada retos personalizados';

  @override
  String get challenge_created => '¡Reto creado exitosamente!';

  @override
  String error_creating_challenge(Object error) {
    return 'Error al crear reto: $error';
  }

  @override
  String get challenge_updated => '¡Reto actualizado exitosamente!';

  @override
  String error_updating_challenge(Object error) {
    return 'Error al actualizar reto: $error';
  }

  @override
  String confirm_delete_challenge(Object year) {
    return '¿Estás seguro de que quieres eliminar el reto de $year?';
  }

  @override
  String get challenge_deleted => 'Reto eliminado';

  @override
  String error_deleting_challenge(Object error) {
    return 'Error al eliminar reto: $error';
  }

  @override
  String get current_progress => 'Progreso Actual';

  @override
  String get update => 'Actualizar';

  @override
  String get challenge_progress_updated => '¡Progreso del reto actualizado!';

  @override
  String get current_label => 'Actual';

  @override
  String get books_label => 'Libros:';

  @override
  String get pages_label => 'Páginas:';

  @override
  String get new_challenge => 'Nuevo Reto';

  @override
  String get bundle_reading_sessions => 'Sesiones de Lectura del Paquete';

  @override
  String book_n(Object n) {
    return 'Libro $n';
  }

  @override
  String session_n(Object n) {
    return 'Sesión $n';
  }

  @override
  String get no_reading_sessions => 'Sin sesiones de lectura';

  @override
  String get not_set => 'No establecido';

  @override
  String get start_date => 'Fecha de Inicio';

  @override
  String get end_date => 'Fecha de Fin';

  @override
  String get started_reading => '¡Lectura iniciada!';

  @override
  String get marked_as_finished => '¡Marcado como terminado!';

  @override
  String get marked_as_read => '¡Marcado como leído!';

  @override
  String error_refetching_metadata(Object error) {
    return 'Error al obtener metadatos: $error';
  }

  @override
  String get reading_history => 'Historial de Lectura';

  @override
  String get reading_sessions => 'Sesiones de Lectura';

  @override
  String get no_reading_history => 'Sin historial de lectura';

  @override
  String get no_sessions_recorded => 'Sin sesiones registradas';

  @override
  String get description => 'Descripción';

  @override
  String get show_more => 'Mostrar más';

  @override
  String get show_less => 'Mostrar menos';

  @override
  String get no_description_available => 'Sin descripción disponible';

  @override
  String get books_in_bundle => 'Libros en el Paquete';

  @override
  String get notes => 'Notas';

  @override
  String get price_label => 'Precio';

  @override
  String get acquired_date => 'Fecha de Adquisición';

  @override
  String get select_acquired_date => 'Seleccionar fecha de adquisición';

  @override
  String get original_book => 'Libro Original';

  @override
  String get view_original => 'Ver Original';

  @override
  String get start_reading => 'Iniciar Lectura';

  @override
  String get mark_as_finished => 'Marcar como Terminado';

  @override
  String get mark_as_read => 'Marcar como leído';

  @override
  String get confirm_finish_title => 'Terminar Lectura';

  @override
  String get confirm_mark_read_title => 'Marcar como Leído';

  @override
  String get reading_clubs => 'Clubes de Lectura';

  @override
  String get add_to_club => 'Añadir a Club';

  @override
  String get new_club => 'Nuevo Club';

  @override
  String get enter_club_name => 'Ingrese nombre del club';

  @override
  String get remove_from_club => '¿Eliminar del club?';

  @override
  String removed_from_club(Object club) {
    return 'Eliminado de $club';
  }

  @override
  String added_to_club(Object club) {
    return 'Añadido a $club';
  }

  @override
  String total_bundles(Object count) {
    return 'Total de paquetes: $count';
  }

  @override
  String individual_books_created(Object count) {
    return '📚 Libros individuales creados: $count';
  }

  @override
  String migration_failed(Object error) {
    return 'Migración fallida: $error';
  }

  @override
  String get pages_empty => 'Páginas Vacías';

  @override
  String get is_bundle => 'Es Paquete';

  @override
  String get all_except_individual_bundle_books => 'Ocultar libros de paquetes';

  @override
  String get is_tandem => 'Es Tándem';

  @override
  String get publication_year_empty_filter => 'Año de Publicación Vacío';

  @override
  String get publication_date => 'Fecha de Publicación';

  @override
  String get read_count => 'Veces Leído';

  @override
  String get reading_progress => 'Progreso de Lectura';

  @override
  String get enter_book_title => 'Ingrese título del libro';

  @override
  String get enter_author_names =>
      'Ingrese nombre(s) del autor, separar con comas';

  @override
  String get select_month => 'Seleccionar Mes';

  @override
  String get no_books_this_month => 'No hay libros leídos este mes';

  @override
  String get select_winner => 'Seleccionar Ganador';

  @override
  String get confirm_selection => 'Confirmar Selección';

  @override
  String get past_years_winners => 'Ganadores de Años Anteriores';

  @override
  String get no_past_winners => 'Aún no hay ganadores anteriores';

  @override
  String get import_from_tag => 'Importar desde Etiqueta';

  @override
  String import_options(Object format) {
    return 'Opciones de Importación ($format)';
  }

  @override
  String get update_reading_progress => 'Actualizar Progreso de Lectura';

  @override
  String get percentage => 'Porcentaje';

  @override
  String get pages_label_short => 'Páginas';

  @override
  String get progress_percentage => 'Progreso (%)';

  @override
  String get current_page => 'Página Actual';

  @override
  String total_pages(Object count) {
    return 'Páginas totales: $count';
  }

  @override
  String get percentage_cannot_exceed_100 =>
      'El porcentaje no puede superar 100';

  @override
  String page_cannot_exceed(Object count) {
    return 'El número de página no puede superar $count';
  }

  @override
  String get progress_updated => '¡Progreso actualizado!';

  @override
  String get did_you_read_today => 'He leído hoy';

  @override
  String get did_you_read_this_book_today => '¿Leíste este libro hoy?';

  @override
  String get yes_label => 'SÍ';

  @override
  String get no_label => 'NO';

  @override
  String get marked_read_today => '¡Marcado como leído hoy!';

  @override
  String get marked_not_read_today => 'Marcado como no leído hoy.';

  @override
  String get edit_reading_sessions => 'Editar Sesiones de Lectura';

  @override
  String session_label(Object index) {
    return 'Sesión $index';
  }

  @override
  String get date_label => 'Fecha';

  @override
  String get time_hhmmss => 'Tiempo (HH:MM)';

  @override
  String get duration_hint =>
      'Ingresa duración como: 1h 30m 5s, 90m, o solo segundos';

  @override
  String get sessions_updated => '¡Sesiones actualizadas!';

  @override
  String get add_reading_session => 'Agregar Sesión de Lectura';

  @override
  String get session_added => '¡Sesión agregada!';

  @override
  String get reading_time => 'Tiempo de Lectura';

  @override
  String get reading_time_details => 'Detalles del Tiempo de Lectura';

  @override
  String book_took_days(Object days, Object dayWord) {
    return 'Este libro tomó $days $dayWord en leer.';
  }

  @override
  String calculation_method(Object method) {
    return 'Método de Cálculo: $method';
  }

  @override
  String days_with_time_tracking(Object count) {
    return 'Días con seguimiento de tiempo: $count';
  }

  @override
  String days_with_reading_flag(Object count) {
    return 'Días solo con marca de lectura: $count';
  }

  @override
  String days_marked_as_read(Object count) {
    return 'Días marcados como leídos: $count';
  }

  @override
  String start_date_label(Object date) {
    return 'Fecha de inicio: $date';
  }

  @override
  String end_date_label(Object date) {
    return 'Fecha de fin: $date';
  }

  @override
  String bundle_books_calculated(Object count) {
    return 'Paquete: $count libros calculados';
  }

  @override
  String get confirm_delete_title => 'Confirmar Eliminación';

  @override
  String get book_details => 'Detalles del Libro';

  @override
  String get fetching_cover => 'Obteniendo portada...';

  @override
  String get no_cover_image => 'Sin imagen de portada';

  @override
  String get failed_to_load_image => 'Error al cargar imagen';

  @override
  String get added_to_tbr => 'Añadido a TBR';

  @override
  String get removed_from_tbr => 'Eliminado de TBR';

  @override
  String get remove_from_tbr => 'Quitar de TBR';

  @override
  String get add_to_tbr_short => 'Añadir a TBR';

  @override
  String get tap_to_update_progress => 'Toca para actualizar progreso';

  @override
  String get day_word => 'día';

  @override
  String get days_word => 'días';

  @override
  String get original_publication_year_label => 'Año de Publicación Original';

  @override
  String get original_publication_date_label => 'Fecha de Publicación Original';

  @override
  String get confirm_finish_message => '¿Marcar este libro como terminado?';

  @override
  String get confirm_mark_read_message => '¿Marcar este libro como leído?';

  @override
  String error_deleting_book(Object error) {
    return 'Error al eliminar libro: $error';
  }

  @override
  String get refresh_metadata => 'Actualizar metadatos';

  @override
  String get tbr_list_subtitle => 'Este libro está en tu lista TBR';

  @override
  String get open_library => 'Open Library';

  @override
  String get google_books => 'Google Books';

  @override
  String get error_loading_bundle_books => 'Error al cargar libros del paquete';

  @override
  String get no_books_in_bundle => 'No hay libros en el paquete';

  @override
  String get no_status => 'Sin estado';

  @override
  String get created_label => 'Creado';

  @override
  String get bundle_timed_reading_sessions =>
      'Sesiones Cronometradas del Paquete';

  @override
  String get tbr_label => 'Por Leer';

  @override
  String get release_notification => 'Notificación de Lanzamiento';

  @override
  String scheduled_for(Object date) {
    return 'Programado para $date';
  }

  @override
  String get my_rating_label => 'Mi Calificación';

  @override
  String get fetching_description => 'Obteniendo descripción...';

  @override
  String total_reading_time(Object hours) {
    return 'Tiempo total de lectura: $hours horas';
  }

  @override
  String get finish_book => 'Terminar Libro';

  @override
  String get rating_breakdown => 'Desglose de Calificación';

  @override
  String get manual_rating => 'Calificación manual';

  @override
  String get auto_calculated => 'Auto-calculada';

  @override
  String get read_today_check => 'Leído hoy ✓';

  @override
  String copied_to_clipboard(Object value) {
    return 'Copiado: $value';
  }

  @override
  String get tandem_books => 'Libros en Tándem';

  @override
  String get read_together_with => 'Leer junto con estos libros';

  @override
  String get no_tandem_books => 'No hay otros libros en tándem en esta saga';

  @override
  String get rate_reading_experience => 'Califica tu experiencia de lectura:';

  @override
  String get no_rating_fields =>
      'No hay campos de calificación disponibles. Puedes añadirlos en Ajustes.';

  @override
  String get write_review_optional => 'Escribe una reseña (opcional):';

  @override
  String get share_your_thoughts => 'Comparte tus pensamientos...';

  @override
  String get saga_completion_setup => 'Configuración de Saga';

  @override
  String you_are_adding(Object name) {
    return 'Estás añadiendo: \"$name\"';
  }

  @override
  String get how_many_books_saga =>
      '¿Cuántos libros debería mostrar esta saga en las estadísticas?';

  @override
  String get saga_completion_explanation =>
      'La tarjeta de completado de saga mostrará \"X / Y\" donde Y es el número que especifiques.';

  @override
  String get number_of_books => 'Número de libros';

  @override
  String get examples => 'Ejemplos:';

  @override
  String get value_label => 'Valor';

  @override
  String get subtitle_label => 'Subtítulo';

  @override
  String get value_added_successfully => 'Valor añadido correctamente';

  @override
  String get value_updated_successfully => 'Valor actualizado correctamente';

  @override
  String get value_deleted_successfully => 'Valor eliminado correctamente';

  @override
  String get core_status_warning =>
      'Estado principal: Solo cambiará la etiqueta, no el valor de la base de datos ni la lógica.';

  @override
  String get core_format_saga_warning =>
      'Formato saga principal: Solo se puede cambiar la etiqueta, este valor no se puede eliminar.';

  @override
  String get core_status_cannot_delete =>
      'Este es un valor de estado principal y no se puede eliminar. La lógica de la app depende de estos valores: Yes, No, Started, TBReleased, Abandoned, Repeated y Standby.';

  @override
  String get core_format_saga_cannot_delete =>
      'Este es un valor de formato saga principal y no se puede eliminar. La lógica de la app depende de estos valores: Standalone, Bilogy, Trilogy, Tetralogy, Pentalogy, Hexalogy, 6+ y Saga.';

  @override
  String get core_value_cannot_delete =>
      'El valor principal no se puede eliminar';

  @override
  String get select_category => 'Seleccionar Categoría';

  @override
  String value_in_use(Object value, Object count) {
    return 'El valor \"$value\" es usado por $count libro(s).';
  }

  @override
  String dropdown_usage_subtitle(Object count) {
    return 'Usado por $count libro(s)';
  }

  @override
  String get what_would_you_like_to_do => '¿Qué te gustaría hacer?';

  @override
  String get replace_with_existing => 'Reemplazar con valor existente';

  @override
  String get select_replacement => 'Seleccionar reemplazo';

  @override
  String get new_value => 'Nuevo valor';

  @override
  String get delete_may_fail =>
      'Esto fallará si las restricciones de la base de datos lo impiden';

  @override
  String get please_select_replacement =>
      'Por favor selecciona un valor de reemplazo';

  @override
  String get please_enter_new_value => 'Por favor ingresa un nuevo valor';

  @override
  String get year_label => 'Año';

  @override
  String get target_books => 'Libros Objetivo';

  @override
  String get target_pages => 'Páginas Objetivo';

  @override
  String get optional => 'opcional';

  @override
  String get any_notes_about_challenge => 'Cualquier nota sobre este reto';

  @override
  String get add_custom_reading_goals =>
      'Añade metas de lectura personalizadas (ej., \"Leer 5 clásicos\", \"Terminar 3 series\")';

  @override
  String get no_challenges_yet => 'Aún no hay retos';

  @override
  String get create_first_challenge => '¡Crea tu primer reto de lectura!';

  @override
  String get field_name_hint => 'ej., Romance, Acción, Suspenso';

  @override
  String updated_field_name(Object oldName, Object newName) {
    return 'Actualizado \"$oldName\" a \"$newName\"';
  }

  @override
  String confirm_delete_club(Object clubName, Object count) {
    return '¿Eliminar \"$clubName\"?\n\nEsto eliminará $count libro(s) de este club.';
  }

  @override
  String book_count_label(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'libros',
      one: 'libro',
    );
    return '$count $_temp0';
  }

  @override
  String get what_would_you_like_next => '¿Qué te gustaría hacer ahora?';

  @override
  String get reading_status => 'Estado de Lectura';

  @override
  String get original_book_required =>
      'Libro Original (requerido para estado Repetido)';

  @override
  String get missing_required_fields => 'Campos Obligatorios Faltantes';

  @override
  String get please_fill_required_fields =>
      'Por favor completa los siguientes campos obligatorios:';

  @override
  String get tandem_requires_saga =>
      'Los libros en tándem deben tener una Saga o Universo de Saga.\n\nPor favor completa al menos uno de estos campos para marcar este libro como Tándem.';

  @override
  String get search_original_book => 'Buscar el libro original...';

  @override
  String get original_book_is_required => 'El libro original es obligatorio';

  @override
  String get asin => 'ASIN';

  @override
  String get search_or_add_author => 'Escribe para buscar o añadir autor';

  @override
  String get select_publisher => 'Seleccionar editorial';

  @override
  String get genres => 'Género(s)';

  @override
  String get search_or_add_genre => 'Escribe para buscar o añadir género';

  @override
  String genres_added_from_series(String genres) {
    return 'Géneros añadidos de la saga/universo: $genres';
  }

  @override
  String get release_date => 'Fecha de Lanzamiento';

  @override
  String get select_release_date => 'Seleccionar fecha de lanzamiento';

  @override
  String get get_notified_when_released =>
      'Recibe una notificación cuando se publique este libro';

  @override
  String get notification_date_time => 'Fecha y Hora de Notificación';

  @override
  String get publication_month => 'Mes';

  @override
  String get publication_day => 'Día';

  @override
  String get notify_on_release_day => 'Día del lanzamiento';

  @override
  String get notify_one_day_before => '1 día antes';

  @override
  String get notify_one_week_before => '1 semana antes';

  @override
  String get notification_after_release_warning =>
      'La notificación es posterior a la fecha de lanzamiento';

  @override
  String get select_notification_date =>
      'Seleccionar fecha y hora de notificación';

  @override
  String get book_lists => 'Listas de Libros';

  @override
  String get mark_for_reading_list =>
      'Marcar este libro para tu lista de lectura';

  @override
  String tbr_limit_message(Object limit) {
    return 'Has alcanzado tu límite de TBR de $limit libros.\n\nPor favor desmarca algunos libros en la pantalla Mis Libros para añadir más.';
  }

  @override
  String get mark_as_tandem => 'Marcar como Libro Tándem';

  @override
  String get tandem_description => 'Leer junto con otros libros de esta saga';

  @override
  String get reading_information_optional =>
      'Información de Lectura (Opcional)';

  @override
  String get rating => 'Valoración';

  @override
  String get no_ratings_yet => 'Sin valoraciones aún';

  @override
  String get average => 'Promedio';

  @override
  String get criterion => 'Criterio';

  @override
  String get general_rating => 'Valoración General';

  @override
  String get manual => 'manual';

  @override
  String get override_auto_calculation => 'Anular cálculo automático';

  @override
  String get manually_set_rating =>
      'Establecer la valoración general manualmente';

  @override
  String get write_your_thoughts => 'Escribe tus opiniones sobre este libro...';

  @override
  String get price => 'Precio';

  @override
  String get enter_book_price => 'Ingresa el precio del libro';

  @override
  String get acquired_date_hint => 'Año o fecha completa de adquisición';

  @override
  String get add_notes_hint =>
      'Añade cualquier nota adicional sobre este libro...';

  @override
  String get point_camera_at_barcode => 'Apunta la cámara al código de barras';

  @override
  String get timed_reading_sessions => 'Sesiones de Lectura Cronometradas';

  @override
  String get update_book => 'Actualizar Libro';

  @override
  String get reading_session_saved => 'Sesión de lectura guardada';

  @override
  String get reading_sessions_title => 'Sesiones de Lectura';

  @override
  String reading_sessions_subtitle(Object count, Object total) {
    return '$count registradas • Total: $total';
  }

  @override
  String get avg_session => 'Media sesión';

  @override
  String get longest_session => 'Más larga';

  @override
  String get this_week => 'Esta semana';

  @override
  String get recent_sessions => 'Sesiones recientes';

  @override
  String get editing_session => 'EDITANDO SESIÓN';

  @override
  String session_number(Object number) {
    return 'Sesión #$number';
  }

  @override
  String get start_time => 'Hora de inicio';

  @override
  String get revert => 'Revertir';

  @override
  String get done_editing => 'Terminar edición';

  @override
  String get hhmmss_hint => 'HH:MM:SS';

  @override
  String get confirm_delete_session =>
      '¿Estás seguro de que quieres eliminar esta sesión de lectura?';

  @override
  String get view_more => 'Ver más';

  @override
  String get view_less => 'Ver menos';

  @override
  String get stop_timer_confirm =>
      '¿Quieres detener el temporizador de lectura?';

  @override
  String get reading_timer => 'Temporizador de Lectura';

  @override
  String get timer_exit_confirm =>
      'Si sales ahora, este tiempo de lectura no se guardará y el temporizador se reiniciará.';

  @override
  String get timer_discard_title => '¿Descartar la sesión de lectura?';

  @override
  String get exit_label => 'Salir';

  @override
  String get stop_and_save => 'Detener y Guardar';

  @override
  String get reading_log => 'REGISTRO DE LECTURA';

  @override
  String get log_reading_session => 'Registrar Sesión de Lectura';

  @override
  String get reading_duration => 'DURACIÓN DE LECTURA';

  @override
  String get discard => 'Descartar';

  @override
  String get log_session => 'Registrar Sesión';

  @override
  String get select_date => 'Seleccionar fecha';

  @override
  String get select_time => 'Seleccionar hora';

  @override
  String get enter_duration => 'Introduce la duración en minutos';

  @override
  String get duration_must_be_positive => 'La duración debe ser mayor que 0';

  @override
  String get today => 'Hoy';

  @override
  String get minutes_short => 'min';

  @override
  String get backup_created => 'Copia de seguridad creada correctamente';

  @override
  String get restore_canceled => 'Restauración cancelada';

  @override
  String get restore_warning =>
      'Esto reemplazará tu base de datos actual. ¡Asegúrate de tener una copia de seguridad!';

  @override
  String get restore_database => 'Restaurar Base de Datos';

  @override
  String get restore_from_backup => 'Restaurar desde una copia anterior';

  @override
  String get backup_restored_successfully =>
      'Copia de seguridad restaurada correctamente';

  @override
  String get select => 'Seleccionar';

  @override
  String get session => 'Sesión';

  @override
  String book_already_in_club(Object clubName) {
    return 'El libro ya está en \"$clubName\"';
  }

  @override
  String get club_membership_updated => 'Membresía del club actualizada';

  @override
  String remove_book_from_club(Object clubName) {
    return '¿Eliminar este libro de \"$clubName\"?';
  }

  @override
  String get remove => 'Eliminar';

  @override
  String get not_in_any_clubs => 'No está en ningún club aún';

  @override
  String get bundle_description =>
      'Marca si este libro contiene varios libros en un volumen';

  @override
  String get eg_3 => 'ej., 3';

  @override
  String get eg_1_or_1_5 => 'ej., 1 o 1.5';

  @override
  String get eg_2020 => 'ej., 2020';

  @override
  String get map_status_values => 'Mapear Valores de Estado';

  @override
  String get match_csv_status_values =>
      'Asocia los valores de estado de tu CSV con los estados de la app:';

  @override
  String get leave_empty_if_not_used => 'Deja vacío si no se usa en tu CSV';

  @override
  String get continue_import => 'Continuar Importación';

  @override
  String get edit_club_membership => 'Editar Membresía del Club';

  @override
  String get add_to_reading_club => 'Añadir a Club de Lectura';

  @override
  String get enter_or_select_club_name =>
      'Ingresa o selecciona nombre del club';

  @override
  String get please_enter_club_name => 'Por favor ingresa un nombre de club';

  @override
  String get target_date_optional => 'Fecha Objetivo (Opcional)';

  @override
  String get reading_progress_percent => 'Progreso de Lectura (%)';

  @override
  String get please_enter_progress => 'Por favor ingresa el progreso';

  @override
  String get progress_must_be_0_100 => 'El progreso debe estar entre 0 y 100';

  @override
  String get track_reading_progress =>
      'Registra tu progreso de lectura para este club';

  @override
  String get how_import_books => '¿Cómo te gustaría importar tus libros?';

  @override
  String get select_or_enter_tag => 'Selecciona o ingresa una etiqueta:';

  @override
  String get available_tags => 'Etiquetas disponibles';

  @override
  String get or_enter_custom_tag => 'O ingresa una etiqueta personalizada';

  @override
  String get eg_owned_wishlist => 'ej., propio, lista de deseos';

  @override
  String get please_select_or_enter_tag =>
      'Por favor selecciona o ingresa una etiqueta';

  @override
  String get import_label => 'Importar';

  @override
  String get add_books_to => 'Añadir Libros a';

  @override
  String books_selected(Object count) {
    return '$count libro(s) seleccionado(s)';
  }

  @override
  String get search_for_books_to_add => 'Buscar libros para añadir';

  @override
  String get unknown => 'Desconocido';

  @override
  String add_n_books(Object count) {
    return 'Añadir $count Libro(s)';
  }

  @override
  String get book => 'Libro';

  @override
  String tbr_limit_set_to(Object limit) {
    return 'Límite TBR establecido en $limit libros';
  }

  @override
  String get all_label => 'Todos';

  @override
  String get read_label => 'Leídos';

  @override
  String get based_on_publication_year =>
      'Basado en el año de publicación original';

  @override
  String get create_challenge => 'Crear Desafío';

  @override
  String get seasonal_reading_patterns => 'Patrones de Lectura Estacional';

  @override
  String avg_books_per_season(Object count) {
    return 'Promedio: $count libros por temporada';
  }

  @override
  String get most => 'Más';

  @override
  String get least => 'Menos';

  @override
  String get per_year => 'por año';

  @override
  String get seasonal_reading_preferences =>
      'Preferencias de Lectura Estacional';

  @override
  String get you_read_most_in => 'Lees más en';

  @override
  String get no_reading_data_available => 'No hay datos de lectura disponibles';

  @override
  String get reading_goals_progress => 'Progreso de Metas de Lectura';

  @override
  String get available_now => 'Disponible Ahora';

  @override
  String get set_and_track_reading_goals =>
      'Establece y sigue metas de lectura';

  @override
  String get annual_book_page_challenges =>
      'Desafíos anuales de libros y páginas';

  @override
  String get tap_to_manage_challenges => 'Toca para gestionar desafíos';

  @override
  String get reading_efficiency_score => 'Puntuación de Eficiencia de Lectura';

  @override
  String get books_faster_than_average =>
      'de libros leídos más rápido que tu ritmo promedio';

  @override
  String get what_does_this_mean => '¿Qué significa esto?';

  @override
  String get efficiency_explanation =>
      'Esto compara la velocidad de lectura de cada libro con tu promedio general. Porcentajes más altos significan que lees consistentemente a tu ritmo típico o por encima.';

  @override
  String based_on_n_books(Object count) {
    return 'Basado en $count libros con datos completos';
  }

  @override
  String get average_rating => 'Calificación Promedio';

  @override
  String based_on_rated_books(Object count) {
    return 'Basado en $count libros calificados';
  }

  @override
  String get monthly_reading_heatmap => 'Mapa de Calor de Lectura Mensual';

  @override
  String get books_finished_per_month => 'Libros terminados por mes';

  @override
  String get less => 'Menos';

  @override
  String get more => 'Más';

  @override
  String get reading_insights => 'Perspectivas de Lectura';

  @override
  String get reading_streaks => 'Rachas de Lectura';

  @override
  String get days => 'días';

  @override
  String get best => 'Mejor';

  @override
  String get re_reads => 'Relecturas';

  @override
  String get series_vs_standalone => 'Series vs Independientes';

  @override
  String get series => 'series';

  @override
  String get standalone => 'independientes';

  @override
  String get personal_bests => 'Récords Personales';

  @override
  String get most_in_month => 'Más en un mes';

  @override
  String get fastest => 'Más rápido';

  @override
  String get next_milestone_owned => 'Próximo Hito (Libros Propios)';

  @override
  String get to_go => 'restantes';

  @override
  String get next_milestone_read => 'Próximo Hito (Libros Leídos)';

  @override
  String get binge_reading_series => 'Lectura Maratón (Series)';

  @override
  String get binge_reading_description =>
      'de libros terminados en 14 días del anterior';

  @override
  String get best_past_books => 'Mejores Libros Pasados';

  @override
  String get best_past_books_2 => 'Mejores Libros Pasados 2';

  @override
  String get reading_goals_progress_title => 'Progreso de Metas de Lectura';

  @override
  String no_challenge_set_for_year(Object year) {
    return 'Sin desafío establecido para $year';
  }

  @override
  String get reading_goals => 'Metas de Lectura';

  @override
  String get dnf_rate => 'Tasa de Abandono';

  @override
  String get books_by_rating_distribution =>
      'Libros por Distribución de Calificación';

  @override
  String get page_count_distribution => 'Distribución por Número de Páginas';

  @override
  String get book_extremes => 'Extremos de Libros';

  @override
  String get oldest => 'Más Antiguo';

  @override
  String get newest => 'Más Reciente';

  @override
  String get shortest => 'Más Corto';

  @override
  String get longest => 'Más Largo';

  @override
  String no_books_read_in_year(Object year) {
    return 'Sin libros leídos en $year';
  }

  @override
  String and_n_more(Object count) {
    return 'y $count más';
  }

  @override
  String get reading_time_of_day => 'Hora de Lectura del Día';

  @override
  String get coming_soon => 'Próximamente';

  @override
  String get track_when_you_read_most => 'Registra cuándo lees más';

  @override
  String get morning_afternoon_night_owl => '¿Mañana, tarde o noctámbulo?';

  @override
  String get requires_chronometer => 'Requiere función de cronómetro';

  @override
  String get saga_completion_rate => 'Tasa de Completado de Sagas';

  @override
  String get completion_rate => 'Tasa de Completado';

  @override
  String get status_breakdown => 'Desglose por Estado';

  @override
  String n_series_completed(Object count) {
    return '$count Series Completadas';
  }

  @override
  String get completed => 'Completadas';

  @override
  String get in_progress => 'En Progreso';

  @override
  String get not_started => 'Sin Empezar';

  @override
  String get my_books => 'Mis Libros';

  @override
  String get no_re_read_books_yet => 'Aún no hay libros releídos';

  @override
  String read_n_times(Object count) {
    return 'Leído $count veces';
  }

  @override
  String get decade => 'Década';

  @override
  String get past_years_competitions => 'Competiciones de Años Anteriores';

  @override
  String get no_past_competitions_found =>
      'No se encontraron competiciones anteriores';

  @override
  String get no_winner_set => 'Sin ganador establecido';

  @override
  String get no_books_for_author => 'No se encontraron libros de este autor';

  @override
  String get no_books_for_genre => 'No se encontraron libros de este género';

  @override
  String get no_books_for_editorial =>
      'No se encontraron libros de esta editorial';

  @override
  String get books_by_genre => 'Género';

  @override
  String get books_by_editorial => 'Editorial';

  @override
  String added_books_to_saga(Object count, Object type) {
    return 'Añadidos $count libro(s) a $type';
  }

  @override
  String no_books_in_saga(Object type) {
    return 'No se encontraron libros en esta $type';
  }

  @override
  String get no_completed_sagas => 'Aún no hay sagas completadas';

  @override
  String get no_sagas_in_progress => 'No hay sagas en progreso';

  @override
  String get no_unstarted_sagas => 'No hay sagas sin empezar';

  @override
  String get complete_label => 'completado';

  @override
  String get year => 'Año';

  @override
  String get no_books_in_year => 'Sin libros leídos este año';

  @override
  String get year_winner => 'Ganador del Año';

  @override
  String get final_round => 'Final';

  @override
  String get please_select_book => 'Por favor selecciona un libro';

  @override
  String select_winner_title(Object period) {
    return 'Seleccionar Ganador de $period';
  }

  @override
  String selected_as_winner(Object name) {
    return '¡$name seleccionado como ganador!';
  }

  @override
  String get no_monthly_winners_quarter =>
      'Sin ganadores mensuales para este trimestre';

  @override
  String get no_quarterly_winners => 'Sin ganadores trimestrales disponibles';

  @override
  String get no_semifinal_winners => 'Sin ganadores de semifinal disponibles';

  @override
  String select_yearly_winner(Object year) {
    return 'Seleccionar Ganador Anual de $year';
  }

  @override
  String get semifinal => 'Semifinal';

  @override
  String get no_books_currently_reading => 'No hay libros leyendo actualmente';

  @override
  String get no_books_on_standby => 'No hay libros en espera';

  @override
  String get reading_label => 'Leyendo';

  @override
  String get standby_label => 'En espera';

  @override
  String get tbr_title => 'Por Leer (TBR)';

  @override
  String get no_books_in_tbr => 'No hay libros en TBR';

  @override
  String get add_books_to_clubs =>
      'Añade libros a clubs desde los detalles del libro';

  @override
  String get clubs => 'Clubs';

  @override
  String get random_book_picker => 'Selector de Libro Aleatorio';

  @override
  String get random_book_description =>
      'Aplica filtros y obtén una sugerencia aleatoria';

  @override
  String get and_all_genres => 'Y: debe tener todos los géneros seleccionados';

  @override
  String get or_any_genre => 'O: coincide con cualquier género seleccionado';

  @override
  String get and_not_practical => 'Y: no práctico (un libro tiene un estado)';

  @override
  String get or_any_status => 'O: coincide con cualquier estado seleccionado';

  @override
  String get tbr_filter_label => 'TBR (Por Leer)';

  @override
  String get yes_in_tbr => 'Sí - En TBR';

  @override
  String get no_not_in_tbr => 'No - No en TBR';

  @override
  String get publication_year_decade => 'Año de Publicación (por década)';

  @override
  String get or_select_specific_books => 'O selecciona libros específicos';

  @override
  String get search_select_books_description =>
      'Busca y selecciona libros por título para elegir aleatoriamente de tu lista personalizada';

  @override
  String get select_books => 'Seleccionar Libros';

  @override
  String get type_to_search_books => 'Escribe para buscar libros por título';

  @override
  String random_from_selected(Object count) {
    return 'Aleatorio de Seleccionados ($count)';
  }

  @override
  String get try_another => 'Probar Otro';

  @override
  String get tap_to_view_details => 'Toca la tarjeta para ver detalles';

  @override
  String get discover_next_read => 'Descubre Tu Próxima Lectura';

  @override
  String get set_preferences_description =>
      'Configura tus preferencias y deja que la biblioteca decida.';

  @override
  String get avoid_from_recommendation => 'Evitar en la recomendación';

  @override
  String get avoid_recommendation_description =>
      'Se excluirán los libros que coincidan con cualquier opción seleccionada.';

  @override
  String get select_books_card_subtitle =>
      'Elige estanterías o colecciones específicas';

  @override
  String get surprise_me => 'Sorpréndeme';

  @override
  String see_all_count(Object count) {
    return 'Ver todos ($count)';
  }

  @override
  String get select_genres => 'Seleccionar Géneros';

  @override
  String get search_genres => 'Buscar géneros...';

  @override
  String get popular_genres => 'Géneros Populares';

  @override
  String get all_genres => 'Todos los Géneros';

  @override
  String select_field_options(Object field) {
    return 'Seleccionar $field';
  }

  @override
  String search_field_options(Object field) {
    return 'Buscar $field...';
  }

  @override
  String get most_used_label => 'Más Usados';

  @override
  String all_field_options(Object field) {
    return 'Todos: $field';
  }

  @override
  String get clear_filters => 'Borrar Filtros';

  @override
  String get anywhere_label => 'Cualquier lugar';

  @override
  String get resume_import => '¿Reanudar Importación?';

  @override
  String get start_fresh => 'Empezar de Nuevo';

  @override
  String get import_all => 'Importar Todo';

  @override
  String get no_csv_file_selected => 'Ningún archivo CSV seleccionado';

  @override
  String get clear_reviewed_books => '¿Limpiar Libros Revisados?';

  @override
  String get clear_reviewed_books_description =>
      'Esto limpiará todos los libros revisados de todas las sesiones de importación. Usa esto si el conteo parece incorrecto.';

  @override
  String get cleared_reviewed_books =>
      'Se limpiaron todos los libros revisados';

  @override
  String get clear_reviewed_books_cache => 'Limpiar Caché de Libros Revisados';

  @override
  String book_x_of_y(Object current, Object total) {
    return 'Libro $current de $total';
  }

  @override
  String n_to_import(Object count) {
    return '$count por importar';
  }

  @override
  String get import_up_to_here => 'Importar Hasta Aquí';

  @override
  String get ignore => 'Ignorar';

  @override
  String get next_label => 'Siguiente';

  @override
  String get import_this_book => 'Importar este libro';

  @override
  String get storage_permission_needed =>
      'Se necesita permiso de almacenamiento para crear copias de seguridad. ¿Deseas conceder el permiso?';

  @override
  String get import_error => 'Error de Importación';

  @override
  String get cloud_sync => 'Sincronización en la Nube';

  @override
  String get cloud_sync_subtitle =>
      'Copia de seguridad y restauración con Google';

  @override
  String get sign_in_with_google => 'Iniciar sesión con Google';

  @override
  String get sign_out => 'Cerrar Sesión';

  @override
  String signed_in_as(Object email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get backup_to_cloud => 'Copia de Seguridad en la Nube';

  @override
  String get restore_from_cloud => 'Restaurar desde la Nube';

  @override
  String get upload_your_library => 'Sube tu biblioteca a Google Cloud';

  @override
  String get download_your_library =>
      'Descarga tu biblioteca desde Google Cloud';

  @override
  String last_backup(Object date) {
    return 'Última copia: $date';
  }

  @override
  String get no_cloud_backup => 'No se encontró copia en la nube';

  @override
  String get cloud_backup_success => 'Copia de seguridad subida correctamente';

  @override
  String get cloud_restore_success => 'Biblioteca restaurada desde la nube';

  @override
  String get cloud_restore_warning =>
      'Esto reemplazará TODOS tus datos actuales con la copia de la nube. No se puede deshacer.';

  @override
  String get cloud_backup_in_progress => 'Subiendo copia de seguridad...';

  @override
  String get cloud_restore_in_progress => 'Descargando copia de seguridad...';

  @override
  String get sign_in_required => 'Inicia sesión para usar la copia en la nube';

  @override
  String get sign_in_failed => 'Error al iniciar sesión';

  @override
  String get no_internet => 'Sin conexión a internet';

  @override
  String cloud_backup_books(Object count) {
    return '$count libros';
  }

  @override
  String get auto_backup => 'Copia de Seguridad Automática';

  @override
  String get auto_backup_subtitle =>
      'Hacer copia de seguridad local y en la nube automáticamente al abrir la app';

  @override
  String auto_backup_enabled(Object frequency) {
    return 'Copia automática activada: $frequency';
  }

  @override
  String get auto_backup_disabled => 'Copia automática desactivada';

  @override
  String get backup_frequency_off => 'Off';

  @override
  String get backup_frequency_daily => 'Diario';

  @override
  String get backup_frequency_weekly => 'Semanal';

  @override
  String get backup_frequency_monthly => 'Mensual';

  @override
  String get reading_reminders => 'Notificaciones';

  @override
  String get reading_reminders_subtitle =>
      'Recordatorios de lectura y del campeonato';

  @override
  String get enable_reading_reminders => 'Activar Recordatorios de Lectura';

  @override
  String get enable_reading_reminders_subtitle =>
      'Recibe una notificación diaria preguntando si has leído hoy';

  @override
  String get reminder_time => 'Hora del Recordatorio';

  @override
  String get reminder_time_subtitle =>
      'Hora para recibir la notificación diaria';

  @override
  String get reminder_books_option => 'Qué Libros Recordar';

  @override
  String get reminder_all_started => 'Todos los libros iniciados';

  @override
  String get reminder_last_started => 'Solo el último libro iniciado';

  @override
  String get reminder_all_started_subtitle =>
      'Una notificación por libro con estado Iniciado';

  @override
  String get reminder_last_started_subtitle =>
      'Solo el libro iniciado más recientemente';

  @override
  String get have_you_read_today => '¿Has leído hoy?';

  @override
  String have_you_read_today_book(Object bookTitle) {
    return '¿Has leído hoy?: $bookTitle';
  }

  @override
  String get tap_to_open_book => 'Toca para ver los detalles del libro';

  @override
  String get reading_reminder_enabled => 'Recordatorios de lectura activados';

  @override
  String get reading_reminder_disabled =>
      'Recordatorios de lectura desactivados';

  @override
  String get no_started_books_for_reminder =>
      'No hay libros con estado Iniciado para recordar';

  @override
  String get enable_championship_reminders =>
      'Activar recordatorios del campeonato';

  @override
  String get championship_reminders_subtitle =>
      'Recibe una notificación el día 1 de cada mes';

  @override
  String get championship_reminder_time =>
      'Hora del recordatorio del campeonato';

  @override
  String get fetch_book_info => 'Buscar información del libro';

  @override
  String get fetching_book_info => 'Buscando información del libro...';

  @override
  String get book_info_found => 'Información encontrada y campos rellenados';

  @override
  String get no_book_info_found => 'No se encontró información para este ISBN';

  @override
  String get isbn_required_for_fetch => 'Introduce un ISBN primero';

  @override
  String get review_pages_warning =>
      'Revisa el número de páginas, puede no ser correcto';

  @override
  String get section_reading_activity => 'Actividad de Lectura';

  @override
  String get section_library_breakdown => 'Desglose de Biblioteca';

  @override
  String get section_top_rankings => 'Rankings';

  @override
  String get section_ratings_pages => 'Valoraciones y Páginas';

  @override
  String get section_sagas_series => 'Sagas y Series';

  @override
  String get section_reading_patterns => 'Patrones e Insights de Lectura';

  @override
  String get section_coming_soon => 'Próximamente';

  @override
  String get section_best_book_champions => 'Mejores Libros del Año';

  @override
  String get quick_stat_total_owned => 'Total';

  @override
  String get quick_stat_total_read => 'Leídos';

  @override
  String get quick_stat_this_year => 'Este Año';

  @override
  String get quick_stat_avg_rating => 'Media';

  @override
  String get quick_stat_streak => 'Racha';

  @override
  String get quick_stat_best_streak => 'Mejor Racha';

  @override
  String get quick_stat_velocity => 'Velocidad';

  @override
  String get quick_stat_avg_days => 'Media Días';

  @override
  String get quick_stat_books_year => 'Libros/Año';

  @override
  String get quick_stat_dnf => 'DNF';

  @override
  String get quick_stat_rereads => 'Relecturas';

  @override
  String get quick_stat_series => 'Series';

  @override
  String get quick_stat_sagas_done => 'Sagas';

  @override
  String get quick_stat_milestone_owned => 'Meta Total';

  @override
  String get quick_stat_milestone_read => 'Meta Lectura';

  @override
  String get quick_stat_choose => 'Elige una estadística';

  @override
  String get quick_stat_long_press_hint => 'Mantén pulsado para cambiar';

  @override
  String get no_data_available => 'No hay datos disponibles';

  @override
  String get books_read_per_year => 'Libros Leídos por Año';

  @override
  String get pages_read_per_year => 'Páginas Leídas por Año';

  @override
  String get reading_efficiency => 'Eficiencia de Lectura';

  @override
  String get reading_efficiency_1 => 'Eficiencia de Lectura 1';

  @override
  String get reading_efficiency_2 => 'Eficiencia de Lectura 2';

  @override
  String get reading_efficiency_3 => 'Eficiencia de Lectura 3';

  @override
  String get reading_efficiency_4 => 'Eficiencia de Lectura 4';

  @override
  String get reading_efficiency_5 => 'Eficiencia de Lectura 5';

  @override
  String get reading_velocity => 'Velocidad de Lectura';

  @override
  String get avg_days_to_finish => 'Media de Días para Terminar';

  @override
  String get avg_books_per_year => 'Media de Libros por Año';

  @override
  String get books_by_place => 'Libros por Lugar';

  @override
  String get format_by_language => 'Formato por Idioma';

  @override
  String get avg_days_by_format_language =>
      'Media de Días de Lectura por Formato e Idioma';

  @override
  String get daily_reading_heatmap => 'Días leídos en un año';

  @override
  String days_read_summary(Object days, Object total, Object percent) {
    return 'Leídos $days días de $total ($percent%)';
  }

  @override
  String get quick_stat_days_read => 'Días Leídos';

  @override
  String get show_price_statistics => 'Mostrar Estadísticas de Precios';

  @override
  String get show_price_statistics_subtitle =>
      'Mostrar una sección de estadísticas de precios en tu panel de estadísticas';

  @override
  String get currency_setting => 'Símbolo de Moneda';

  @override
  String get currency_setting_subtitle =>
      'Elige qué símbolo de moneda mostrar para los precios';

  @override
  String get custom_currency_hint => 'Símbolo personalizado';

  @override
  String get no_price_data =>
      'Aún no hay libros con datos de precio. Añade precios a tus libros para ver estadísticas.';

  @override
  String get section_price_statistics => 'Estadísticas de Precios';

  @override
  String get price_by_format => 'Precio Medio por Formato';

  @override
  String get price_by_year => 'Gasto por Año';

  @override
  String get price_by_month => 'Gasto por Mes';

  @override
  String get price_extremes => 'Destacados de Precios';

  @override
  String get total_spent => 'Total Gastado';

  @override
  String get most_expensive => 'Más Caro';

  @override
  String get least_expensive => 'Más Barato';

  @override
  String get price_range_evolution => 'Evolución de Rangos de Precio';

  @override
  String get total_spent_all_time => 'Total Gastado (Desde Siempre)';

  @override
  String get free_books => 'Libros Gratis';

  @override
  String free_books_count(int count, int total) {
    return '$count de $total libros';
  }

  @override
  String get time_slot_morning => 'Mañana';

  @override
  String get time_slot_afternoon => 'Tarde';

  @override
  String get time_slot_night => 'Noche';

  @override
  String get time_slot_late_night => 'Madrugada';

  @override
  String get no_session_data =>
      'Aún no hay datos de sesiones de lectura. Usa el cronómetro para registrar tus sesiones.';

  @override
  String favorite_reading_time(Object slot) {
    return 'Favorito: $slot';
  }

  @override
  String get full_catalog => 'Catálogo Completo';

  @override
  String get my_library_view => 'Mi Biblioteca';

  @override
  String get fetching_author_books => 'Buscando libros del autor...';

  @override
  String get no_catalog_results => 'No se encontraron libros de este autor';

  @override
  String get loading_more => 'Cargando más...';

  @override
  String get standby_suggestion_title => '¿Mover a En espera?';

  @override
  String get standby_suggestion_body =>
      'Ha pasado más de una semana desde la última vez que leíste este libro. ¿Te gustaría moverlo a En espera? Esto no afectará tus estadísticas de lectura.';

  @override
  String get move_to_standby => 'Mover a En espera';

  @override
  String get keep_reading => 'Seguir leyendo';

  @override
  String get move_back_to_reading => 'Retomar Lectura';

  @override
  String get moved_back_to_reading => 'Libro movido de vuelta a Leyendo';

  @override
  String get appearance => 'Apariencia';

  @override
  String get appearance_subtitle => 'Tema e idioma';

  @override
  String get library_display => 'Visualización de Biblioteca';

  @override
  String get library_display_subtitle =>
      'Filtros de Inicio, Campos de Tarjeta, Límite TBR, Formato de Fecha, Inicio de Semana';

  @override
  String get date_format => 'Formato de Fecha';

  @override
  String get week_starts_on => 'La semana empieza el';

  @override
  String get monday => 'Lunes';

  @override
  String get sunday => 'Domingo';

  @override
  String get library_customization => 'Personalización de Biblioteca';

  @override
  String get library_customization_subtitle =>
      'Campos de valoración, clubes, desplegables, precio y moneda';

  @override
  String get library_tools => 'Herramientas de Biblioteca';

  @override
  String get library_tools_subtitle =>
      'Edición masiva, completar campos, sugerencias inteligentes';

  @override
  String get assign_books_to_value => 'Asignar Libros a un Valor';

  @override
  String get assign_books_to_value_hint =>
      'Elige un valor y selecciona libros para asignarlo';

  @override
  String get fill_empty_fields => 'Completar Campos Vacíos';

  @override
  String get fill_empty_fields_hint =>
      'Encuentra libros con datos faltantes y completa en grupos';

  @override
  String get smart_suggestions => 'Sugerencias Inteligentes';

  @override
  String get smart_suggestions_hint =>
      'Detecta patrones y sugiere correcciones masivas';

  @override
  String get select_field => 'Seleccionar Campo';

  @override
  String get select_value => 'Seleccionar Valor';

  @override
  String get no_values_available => 'No hay valores disponibles';

  @override
  String get books_available => 'libros disponibles';

  @override
  String get all_books_already_have_value =>
      '¡Todos los libros ya tienen este valor!';

  @override
  String get deselect_all => 'Deseleccionar Todo';

  @override
  String apply_to_n_books(int count) {
    return 'Aplicar a $count libros';
  }

  @override
  String bulk_updated_books(int count) {
    return '$count libro(s) actualizado(s) correctamente';
  }

  @override
  String reverse_assign_info(String value, String field) {
    return 'Mostrando libros que no tienen \"$value\" como $field';
  }

  @override
  String get select_field_to_fill => 'Selecciona un campo para completar';

  @override
  String get no_books_with_empty_field =>
      '¡Todos los libros tienen este campo completo!';

  @override
  String books_without_field(int count, String field) {
    return '$count libros sin $field';
  }

  @override
  String group_n_of_total(int current, int total) {
    return 'Grupo $current de $total';
  }

  @override
  String other_books_have(String values) {
    return 'Otros libros de este autor tienen: $values';
  }

  @override
  String get apply_to_group => 'Aplicar al Grupo';

  @override
  String get next_group => 'Siguiente Grupo';

  @override
  String get previous_group => 'Grupo Anterior';

  @override
  String get no_groups_found => 'No se encontraron grupos';

  @override
  String get ungrouped => 'Otros Libros';

  @override
  String books_in_group(int count) {
    return '$count libros';
  }

  @override
  String get select_value_to_apply => 'Selecciona un valor para aplicar';

  @override
  String get wizard_complete => '¡Todos los grupos procesados!';

  @override
  String get wizard_complete_message =>
      'Puedes volver a revisar o cerrar esta pantalla';

  @override
  String get generating_suggestions => 'Analizando tu biblioteca...';

  @override
  String get no_suggestions =>
      'No se encontraron sugerencias. ¡Los datos de tu biblioteca se ven consistentes!';

  @override
  String suggestion_confidence(int percent) {
    return '$percent% de confianza';
  }

  @override
  String get accept => 'Aceptar';

  @override
  String get reject => 'Rechazar';

  @override
  String get review => 'Revisar';

  @override
  String get accept_all => 'Aceptar Todo';

  @override
  String n_suggestions_found(int count) {
    return '$count sugerencias encontradas';
  }

  @override
  String get suggestion_applied => 'Sugerencia aplicada correctamente';

  @override
  String get suggestion_rejected => 'Sugerencia descartada';

  @override
  String apply_value_to_books(String value, String field, int count) {
    return 'Aplicar \"$value\" ($field) a $count libro(s)';
  }

  @override
  String get affected_books => 'Libros afectados:';

  @override
  String get all_suggestions_processed =>
      '¡Todas las sugerencias han sido procesadas!';

  @override
  String get library_overview => 'Vista General';

  @override
  String get books_by_author => 'Autor';

  @override
  String get filter_title => 'Título';

  @override
  String get filter_isbn_asin => 'ISBN/ASIN';

  @override
  String get filter_author => 'Autor';

  @override
  String get filter_status => 'Estado';

  @override
  String get filter_format => 'Formato';

  @override
  String get filter_genre => 'Género';

  @override
  String get filter_language => 'Idioma';

  @override
  String get filter_place => 'Lugar';

  @override
  String get filter_editorial => 'Editorial';

  @override
  String get filter_saga => 'Saga';

  @override
  String get filter_saga_universe => 'Universo de Saga';

  @override
  String get filter_format_saga => 'Formato Saga';

  @override
  String get filter_pages_empty => 'Páginas';

  @override
  String get filter_is_bundle => 'Es Paquete';

  @override
  String get filter_is_tandem => 'Es Tándem';

  @override
  String get filter_saga_format_without_saga => 'Formato de Saga Sin Saga';

  @override
  String get filter_saga_format_without_nsaga => 'Formato de Saga Sin N_Saga';

  @override
  String get filter_saga_without_format_saga => 'Saga Sin Formato de Saga';

  @override
  String get filter_publication_year_empty => 'Año de Publicación Vacío';

  @override
  String get filter_rating => 'Valoración';

  @override
  String get filter_price => 'Precio';

  @override
  String get pages_range_under_100 => '< 100 páginas';

  @override
  String get pages_range_100_300 => '100–300 páginas';

  @override
  String get pages_range_300_500 => '300–500 páginas';

  @override
  String get pages_range_500_700 => '500–700 páginas';

  @override
  String get pages_range_700_plus => '700+ páginas';

  @override
  String get price_no_price => 'Sin precio';

  @override
  String get price_free => 'Gratis (0)';

  @override
  String get price_range_under_5 => '< 5';

  @override
  String get price_range_5_15 => '5–15';

  @override
  String get price_range_15_30 => '15–30';

  @override
  String get price_range_30_plus => '30+';

  @override
  String get card_field_title => 'Título';

  @override
  String get card_field_author => 'Autor';

  @override
  String get card_field_saga => 'Saga';

  @override
  String get card_field_format => 'Formato';

  @override
  String get card_field_language => 'Idioma';

  @override
  String get card_field_isbn => 'ISBN/ASIN';

  @override
  String get card_field_pages => 'Páginas';

  @override
  String get card_field_genre => 'Género';

  @override
  String get card_field_editorial => 'Editorial';

  @override
  String get card_field_publication_year => 'Año de Publicación';

  @override
  String get card_field_publication_date => 'Fecha de Publicación';

  @override
  String get card_field_rating => 'Valoración';

  @override
  String get card_field_read_count => 'Veces Leído';

  @override
  String get card_field_status => 'Estado';

  @override
  String get card_field_progress => 'Progreso de Lectura';

  @override
  String get dropdown_status => 'Estado';

  @override
  String get dropdown_format_saga => 'Formato Saga';

  @override
  String get dropdown_language => 'Idioma';

  @override
  String get dropdown_place => 'Lugar';

  @override
  String get dropdown_format => 'Formato';

  @override
  String get dropdown_authors => 'Autores';

  @override
  String get dropdown_genres => 'Géneros';

  @override
  String get dropdown_editorials => 'Editoriales';

  @override
  String get dropdown_saga => 'Saga';

  @override
  String get dropdown_saga_universe => 'Universo de Saga';

  @override
  String isbn_asin_label(Object value) {
    return 'ISBN/ASIN: $value';
  }

  @override
  String pages_field_label(Object value) {
    return 'Páginas: $value';
  }

  @override
  String genre_field_label(Object value) {
    return 'Género: $value';
  }

  @override
  String editorial_field_label(Object value) {
    return 'Editorial: $value';
  }

  @override
  String published_field_label(Object value) {
    return 'Publicado: $value';
  }

  @override
  String publication_date_field_label(Object value) {
    return 'Fecha de Publicación: $value';
  }

  @override
  String publication_days_remaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días restantes',
      one: 'día restante',
    );
    return '$count $_temp0';
  }

  @override
  String get release_countdown => 'Tiempo hasta la publicación';

  @override
  String get release_countdown_days => 'Días';

  @override
  String get release_countdown_hours => 'Horas';

  @override
  String get release_countdown_minutes => 'Minutos';

  @override
  String get release_countdown_seconds => 'Segundos';

  @override
  String release_countdown_card_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$count $_temp0';
  }

  @override
  String get release_countdown_card_until => 'hasta la publicación';

  @override
  String release_countdown_card_hours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'horas',
      one: 'hora',
    );
    return '$count $_temp0';
  }

  @override
  String release_countdown_card_minutes(int count) {
    return '$count min';
  }

  @override
  String get release_countdown_card_out_today => '¡Sale hoy!';

  @override
  String get release_countdown_card_released => 'Publicado';

  @override
  String get release_countdown_card_update_status => '¿actualizar estado?';

  @override
  String read_count_field_label(Object value) {
    return 'Veces leído: $value';
  }

  @override
  String status_field_label(Object value) {
    return 'Estado: $value';
  }

  @override
  String get press_enter_to_add => 'Pulsa Enter para añadir una nueva entrada';

  @override
  String get pages_per_hour => 'páginas/hora';

  @override
  String get pages_per_day => 'páginas/día';

  @override
  String get hours_per_book => 'horas/libro';

  @override
  String get books_per_year => 'libros/año';

  @override
  String based_on_books_with_data(Object count) {
    return 'Basado en $count libros con datos de lectura';
  }

  @override
  String get avg_time_to_finish => 'Tiempo promedio para terminar un libro';

  @override
  String based_on_years_of_data(Object count) {
    return 'Basado en $count años de datos de lectura';
  }

  @override
  String n_books_faster_than_average(Object count) {
    return '$count libros más rápido que tu ritmo promedio';
  }

  @override
  String n_books_slower_than_average(Object count) {
    return '$count libros más lento que tu ritmo promedio';
  }

  @override
  String pace_profile_summary(Object faster, Object slower, Object total) {
    return '$faster más rápido · $slower más lento · $total total';
  }

  @override
  String projected_books_this_year(Object count) {
    return 'En ritmo para unos $count libros este año';
  }

  @override
  String finish_book_every_n_days(Object days) {
    return 'Terminas un libro cada $days días de media';
  }

  @override
  String get season_winter => 'Invierno';

  @override
  String get season_spring => 'Primavera';

  @override
  String get season_summer => 'Verano';

  @override
  String get season_fall => 'Otoño';

  @override
  String n_books_percentage(Object count, Object percentage) {
    return '$count ($percentage%)';
  }

  @override
  String n_books_label(Object count, Object percentage) {
    return '$count libros ($percentage%)';
  }

  @override
  String get status_label_yes => 'Leído';

  @override
  String get status_label_no => 'No Leído';

  @override
  String get status_label_started => 'Iniciado';

  @override
  String get status_label_tbreleased => 'Por Publicarse';

  @override
  String get status_label_repeated => 'Repetido';

  @override
  String get status_label_abandoned => 'Abandonado / DNF';

  @override
  String get status_label_standby => 'En Espera';

  @override
  String get format_saga_label_standalone => 'Independiente';

  @override
  String get format_saga_label_bilogy => 'Bilogía';

  @override
  String get format_saga_label_trilogy => 'Trilogía';

  @override
  String get format_saga_label_tetralogy => 'Tetralogía';

  @override
  String get format_saga_label_pentalogy => 'Pentalogía';

  @override
  String get format_saga_label_hexalogy => 'Hexalogía';

  @override
  String get format_saga_label_saga => 'Saga';

  @override
  String pages_count(Object count) {
    return '$count páginas';
  }

  @override
  String get get_started => 'Comenzar';

  @override
  String get tutorial_title => 'Tutorial';

  @override
  String get tutorial_subtitle => 'Aprende a usar la aplicación';

  @override
  String get tutorial_section_navigation => 'Navegación e Inicio';

  @override
  String get tutorial_section_adding_books => 'Añadir y Editar Libros';

  @override
  String get tutorial_section_book_detail => 'Detalle, Cronómetro y Tándem';

  @override
  String get tutorial_section_my_books => 'Mis Libros: TBR, Listas y Clubs';

  @override
  String get tutorial_section_statistics => 'Estadísticas y Resumen Anual';

  @override
  String get tutorial_section_book_competition => 'Competición de Libros';

  @override
  String get tutorial_section_random => 'Selector Aleatorio';

  @override
  String get tutorial_section_settings => 'Ajustes y Nube';

  @override
  String get tutorial_section_import_export => 'Importar y Exportar (CSV)';

  @override
  String get tutorial_section_library_tools => 'Herramientas de Biblioteca';

  @override
  String get tutorial_section_dialogs => 'Diálogos y Flujos Clave';

  @override
  String get tutorial_desc_navigation =>
      'Pestañas inferiores: muévete entre Inicio, Estadísticas, Mis Libros, Aleatorio y Ajustes.\nBúsqueda y filtros: busca por título, autor o ISBN, y filtra u ordena por estado, formato, género, saga, idioma y más.\nAñadir rápido: pulsa el botón + en Inicio para añadir un libro con código de barras, ISBN o a mano.';

  @override
  String get tutorial_desc_adding_books =>
      'Autocompletar con ISBN: introduce un ISBN o escanea el código de barras para obtener portada, título, autor, editorial, páginas, idioma y sinopsis.\nSagas y géneros: al elegir una saga o universo existente se rellena el formato y se añaden sus géneros.\nBundles y fecha de publicación: activa Bundle para vincular libros en un pack y elige fecha completa o parcial (Año / Mes / Día).';

  @override
  String get tutorial_desc_book_detail =>
      'Progreso de lectura: pulsa la barra de progreso en libros Iniciados o En Espera para actualizar por página o porcentaje.\nCronómetro: cronometra tus sesiones de lectura; al minimizar sigue contando y con X puedes descartar la sesión.\nTándem y Universo: sincroniza capítulos en Lectura en Tándem o consulta y ordena un Universo de Sagas.\nValoraciones ponderadas: puntúa según tus criterios configurables en Ajustes y actualiza portadas o sinopsis cuando quieras.';

  @override
  String get tutorial_desc_my_books =>
      'Leyendo y En Espera: alterna entre lecturas activas y pausadas con barras de progreso.\nLista TBR: organiza tus próximas lecturas y fija un límite en Ajustes → Visualización.\nListas personalizadas: agrupa Libros, Autores, Sagas, Géneros o Tropos con iconos propios y comparte cualquier lista como mosaico PNG.\nClubs de lectura: controla fechas objetivo y metas diarias de páginas.';

  @override
  String get tutorial_desc_statistics =>
      'Estadísticas rápidas: mantén pulsada cualquiera de las cuatro fichas del panel para cambiar el dato que muestra.\nResumen anual: repasa tus destacados del año, mejores libros y desglose de lectura, y comparte una imagen PNG.\nSecciones de gráficos: explora Actividad Lectora, Desglose de Biblioteca, Top Rankings, Valoraciones y Páginas, Sagas y Series, Patrones de Lectura y Estadísticas de Precios.';

  @override
  String get tutorial_desc_book_competition =>
      'Rondas mensuales: vota tu libro favorito entre los candidatos de cada mes.\nCuadro del torneo: los ganadores avanzan por rondas mensuales, trimestrales, semifinales y anuales.\nAños anteriores: accede desde Estadísticas para revisar los campeones de años pasados.';

  @override
  String get tutorial_desc_random =>
      'Seleccionar libros: elige varios libros concretos de tu biblioteca y deja que la app escoja uno al azar.\nFiltros: acota por estado, género, idioma, páginas o TBR y pide una recomendación.\nDescubrimiento por ambiente: cuando está disponible, describe el tipo de lectura que te apetece.';

  @override
  String get tutorial_desc_settings =>
      'Apariencia y fechas: elige entre 4 paletas (Claro, Oscuro o Sistema) y configura el formato de fecha y el inicio de semana.\nVisualización y personalización: fija límites de TBR, filtros y campos en Inicio, orden predeterminado, criterios de valoración y desplegables.\nSincronización en la nube: inicia sesión con Google para hacer copias o restaurar tu biblioteca y programar copias automáticas.\nRecordatorios y widgets: activa notificaciones diarias de lectura y mantén actualizado el widget de inicio.';

  @override
  String get tutorial_desc_import_export =>
      'Importación Goodreads y CSV: trae tu biblioteca actual con mapeo de columnas y traducción de estados.\nExportación CSV: exporta toda tu biblioteca en cualquier momento como copia local en CSV.';

  @override
  String get tutorial_desc_library_tools =>
      'Asignar libros a un valor: elige campo y valor para etiquetar varios libros a la vez.\nAsistente de campos vacíos: completa campos faltantes agrupados por autor con sugerencias de otros libros.\nSugerencias inteligentes y edición CSV: corrige inconsistencias de saga/formato una a una o actualiza precios y géneros por ID.';

  @override
  String get tutorial_desc_dialogs =>
      'Sesiones de lectura: registra tu lectura diaria o abre el cronómetro desde la ficha del libro.\nClubs de lectura: asocia un club y fecha objetivo a cualquier libro para seguir tu progreso diario.\nEliminar todos los datos: borra permanentemente tu biblioteca local desde Ajustes tras confirmación.';

  @override
  String get new_session => 'Nueva Sesión';

  @override
  String get export_log => 'Exportar Registro';

  @override
  String get personal_best => 'RÉCORD PERSONAL';

  @override
  String get done => 'Listo';

  @override
  String get view_universe_reading_order => 'Ver orden de lectura del universo';

  @override
  String get universe_reading_order => 'Orden de Lectura del Universo';

  @override
  String get edit_reading_order => 'Editar orden de lectura';

  @override
  String get finish_editing => 'Terminar edición';

  @override
  String get reorder_books => 'Reordenar libros';

  @override
  String get add_relation => 'Añadir relación';

  @override
  String get delete_relation => 'Eliminar relación';

  @override
  String get select_first_book => 'Selecciona el primer libro';

  @override
  String get select_second_book => 'Selecciona un segundo libro';

  @override
  String get relation_type => 'Tipo de relación';

  @override
  String get relation_next => 'Siguiente';

  @override
  String get relation_related => 'Relacionada';

  @override
  String get relation_optional => 'Opcional';

  @override
  String get reading_order_saved => 'Orden de lectura guardado';

  @override
  String get relation_added => 'Relación añadida';

  @override
  String get relation_deleted => 'Relación eliminada';

  @override
  String get confirm_delete_relation => '¿Eliminar esta relación?';

  @override
  String get unordered => 'Sin ordenar';

  @override
  String get standalone_books => 'Libros independientes';

  @override
  String get no_books_in_universe =>
      'No se encontraron libros en este universo';

  @override
  String get error_loading_reading_order =>
      'No se pudo cargar el orden de lectura';

  @override
  String get drag_to_reorder =>
      'Arrastra los libros para establecer su orden de lectura';

  @override
  String get retry => 'Reintentar';

  @override
  String get universe_reading_position =>
      'Posición de lectura del universo (opcional)';

  @override
  String get universe_reading_position_hint =>
      'Posición en el orden de lectura del universo';

  @override
  String get tandem_reading => 'Lectura en Tándem';

  @override
  String get tandem_readings => 'Lecturas en Tándem';

  @override
  String get create_tandem => 'Crear Tándem';

  @override
  String get edit_tandem => 'Editar Tándem';

  @override
  String get delete_tandem => 'Eliminar Tándem';

  @override
  String get delete_tandem_confirm =>
      '¿Seguro que quieres eliminar esta lectura en tándem?';

  @override
  String get select_book_a => 'Seleccionar Libro A';

  @override
  String get select_book_b => 'Seleccionar Libro B';

  @override
  String get tandem_title_optional => 'Título del tándem (opcional)';

  @override
  String get add_step => 'Añadir Paso';

  @override
  String get edit_step => 'Editar Paso';

  @override
  String get delete_step => 'Eliminar Paso';

  @override
  String get delete_step_confirm => '¿Seguro que quieres eliminar este paso?';

  @override
  String get start_chapter => 'Capítulo Inicial';

  @override
  String get end_chapter => 'Capítulo Final';

  @override
  String get end_chapter_hint =>
      'Para un solo capítulo, deja Capítulo Final en blanco.';

  @override
  String chapter_singular(Object number) {
    return 'Capítulo $number';
  }

  @override
  String chapter_range(Object start, Object end) {
    return 'Capítulos $start-$end';
  }

  @override
  String tandem_progress(Object completed, Object total) {
    return '$completed / $total pasos completados';
  }

  @override
  String tandem_progress_percent(Object percent) {
    return '$percent%';
  }

  @override
  String get no_tandem_readings => 'No hay lecturas en tándem';

  @override
  String get same_book_error => 'Los dos libros no pueden ser el mismo';

  @override
  String get select_both_books_error => 'Selecciona ambos libros';

  @override
  String get invalid_chapter_range =>
      'El capítulo final debe ser igual o mayor que el inicial';

  @override
  String get chapter_must_be_positive =>
      'El número de capítulo debe ser al menos 1';

  @override
  String get mark_as_unread => 'Marcar como no leído';

  @override
  String get tandem_deleted => 'Lectura en tándem eliminada';

  @override
  String get step_deleted => 'Paso eliminado';

  @override
  String get tandem_created => 'Lectura en tándem creada';

  @override
  String get no_steps_yet =>
      'Aún no hay pasos. Pulsa + para añadir el primero.';

  @override
  String tandem_with(Object bookName) {
    return 'Tándem con $bookName';
  }

  @override
  String get universe_placeholders => 'Marcadores de universo';

  @override
  String get universe_placeholders_subtitle =>
      'Gestiona libros que faltan en los órdenes de lectura';

  @override
  String get add_placeholder => 'Añadir marcador';

  @override
  String get placeholder_book => 'Libro marcador';

  @override
  String get not_in_library => 'No está en la biblioteca';

  @override
  String get in_library => 'En la biblioteca';

  @override
  String get promote_to_library => 'Añadir a la biblioteca';

  @override
  String get delete_placeholder => 'Eliminar marcador';

  @override
  String get edit_placeholder => 'Editar marcador';

  @override
  String get placeholder_title_required => 'El título es obligatorio';

  @override
  String get required_field => 'Campo obligatorio';

  @override
  String get reading_order_position => 'Posición en el orden de lectura';

  @override
  String get cover_url => 'URL de portada';

  @override
  String missing_earlier_entries(Object sagas) {
    return 'Faltan entradas anteriores en: $sagas';
  }

  @override
  String get theme_discovery_title => '¿Qué te apetece leer?';

  @override
  String get theme_discovery_subtitle =>
      'Encuentra libros de tu biblioteca por tema, ambiente o temática';

  @override
  String get theme_discovery_hint => 'Halloween, brujas, otoño acogedor…';

  @override
  String get theme_discovery_helper =>
      'Escribe un tema, ambiente o temática para buscar en tu biblioteca.';

  @override
  String get theme_discovery_suggestions => 'Prueba con alguno de estos:';

  @override
  String theme_discovery_no_results(Object query) {
    return 'Ningún libro de tu biblioteca coincide con \"$query\"';
  }

  @override
  String get theme_discovery_show_more => 'Mostrar más';

  @override
  String theme_discovery_loosely_related(int count) {
    return 'Relacionados de lejos ($count)';
  }

  @override
  String theme_discovery_match_percent(int percent) {
    return '$percent% de coincidencia';
  }

  @override
  String theme_discovery_results_count(int count) {
    return '$count libros coinciden';
  }

  @override
  String theme_discovery_reason_in_field(Object term, Object field) {
    return '\"$term\" en $field';
  }

  @override
  String get discovery_field_title => 'título';

  @override
  String get discovery_field_genre => 'género';

  @override
  String get discovery_field_saga => 'saga';

  @override
  String get discovery_field_description => 'descripción';

  @override
  String get discovery_field_author => 'autor';

  @override
  String get discovery_field_notes => 'tus notas';

  @override
  String get random_mood => 'Estado de ánimo';

  @override
  String get random_books_card_subtitle =>
      'Obtén un libro al azar de una lista que tú eliges';

  @override
  String get random_filters_card_subtitle =>
      'Filtra tu biblioteca por formato, género, páginas y más';

  @override
  String get unsaved_changes_title => 'Cambios sin guardar';

  @override
  String get unsaved_changes_message =>
      'Tienes cambios sin guardar, ¿seguro que quieres volver atrás?';

  @override
  String get keep_editing => 'Seguir editando';

  @override
  String get contact_me => 'Contáctame';

  @override
  String get contact_me_subtitle =>
      'Envía comentarios, ideas o reporta un error';

  @override
  String get contact_me_intro =>
      '¿Has encontrado un error, tienes una idea o simplemente quieres dar tu opinión? Rellena el formulario y me llegará por correo electrónico.';

  @override
  String get contact_me_summary => 'Resumen breve';

  @override
  String get contact_me_description => 'Descripción';

  @override
  String get contact_me_required => 'Este campo es obligatorio';

  @override
  String get contact_me_sent => '¡Gracias! Tu mensaje se ha enviado.';

  @override
  String get contact_me_send => 'Enviar';

  @override
  String contact_me_no_email_app(Object email) {
    return 'No se encontró ninguna app de correo. Puedes escribirme directamente a $email.';
  }

  @override
  String get export_prices_genres => 'Exportar precios y géneros';

  @override
  String get import_prices_genres => 'Importar precios y géneros';

  @override
  String get prices_genres_import_title => '¿Actualizar libros?';

  @override
  String prices_genres_import_summary(
    Object changed,
    Object unchanged,
    Object unknown,
  ) {
    return 'Se actualizarán $changed libros.\n$unchanged sin cambios, $unknown IDs de libro no encontrados.';
  }

  @override
  String prices_genres_new_genres(Object genres) {
    return 'Géneros nuevos que se crearán: $genres';
  }

  @override
  String prices_genres_skipped_rows(Object count) {
    return '$count filas omitidas:';
  }

  @override
  String get prices_genres_import_note =>
      'Solo se actualizan el género, el precio y la fecha de adquisición. Las celdas vacías se dejan como están. No se borra nada.';

  @override
  String get prices_genres_apply => 'Actualizar';

  @override
  String prices_genres_updated(Object count) {
    return '$count libros actualizados';
  }

  @override
  String get prices_genres_no_changes =>
      'No se encontraron cambios en el archivo';

  @override
  String prices_genres_import_error(Object error) {
    return 'Error al importar el CSV: $error';
  }

  @override
  String get lists => 'Listas';

  @override
  String get no_lists_yet => 'Aún no hay listas';

  @override
  String get lists_hint => 'Agrupa libros, autores, sagas o géneros';

  @override
  String get new_list => 'Nueva lista';

  @override
  String get edit_list => 'Editar lista';

  @override
  String get list_name => 'Nombre';

  @override
  String get list_name_required => 'Escribe un nombre';

  @override
  String get list_type => 'Tipo';

  @override
  String get list_icon => 'Icono';

  @override
  String get list_type_locked =>
      'El tipo no se puede cambiar después de crear la lista';

  @override
  String get list_type_books => 'Libros';

  @override
  String get list_type_authors => 'Autores';

  @override
  String get list_type_sagas => 'Sagas';

  @override
  String get list_type_genres => 'Géneros';

  @override
  String get see_all_lists => 'Ver todas';

  @override
  String get delete_list => 'Eliminar lista';

  @override
  String delete_list_confirm(String name) {
    return '¿Eliminar \"$name\"? Los libros, autores, sagas y géneros se quedan en tu biblioteca.';
  }

  @override
  String get remove_from_list => 'Quitar de la lista';

  @override
  String remove_from_list_confirm(String name) {
    return '¿Quitar \"$name\" de esta lista?';
  }

  @override
  String get list_empty => 'Esta lista está vacía';

  @override
  String get list_empty_hint => 'Pulsa + para añadir elementos';

  @override
  String get add_to_list => 'Añadir a la lista';

  @override
  String add_selected(int count) {
    return 'Añadir ($count)';
  }

  @override
  String get already_in_list => 'Ya está en esta lista';

  @override
  String get nothing_to_add => 'No hay nada que añadir';

  @override
  String items_added(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos añadidos',
      one: '1 elemento añadido',
    );
    return '$_temp0';
  }

  @override
  String list_item_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
      zero: 'Vacía',
    );
    return '$_temp0';
  }

  @override
  String list_books_read(int read, int total) {
    return '$read de $total leídos';
  }

  @override
  String get list_sort_manual => 'Manual (arrastra para ordenar)';

  @override
  String get list_sort_name_asc => 'Nombre A–Z';

  @override
  String get list_sort_name_desc => 'Nombre Z–A';

  @override
  String get list_sort_newest => 'Añadidos recientemente primero';

  @override
  String get list_sort_oldest => 'Añadidos hace más tiempo primero';

  @override
  String get list_saved => 'Lista guardada';

  @override
  String get list_deleted => 'Lista eliminada';

  @override
  String get share_list => 'Compartir lista';

  @override
  String get share_list_image => 'Compartir imagen';

  @override
  String get share_list_preparing => 'Preparando imagen…';

  @override
  String get trope => 'Trope';

  @override
  String get tropes => 'Trope(s)';

  @override
  String get search_or_add_trope => 'Escribe para buscar o añadir trope';

  @override
  String get dropdown_tropes => 'Tropes';

  @override
  String get trope_no_commas => 'Los tropes no pueden contener comas';

  @override
  String get discovery_field_trope => 'trope';

  @override
  String get list_type_tropes => 'Tropes';

  @override
  String get breakdown_tropes => 'Tropes';

  @override
  String get select_tropes => 'Seleccionar tropes';

  @override
  String get search_tropes => 'Buscar tropes...';

  @override
  String get popular_tropes => 'Tropes populares';

  @override
  String get all_tropes => 'Todos los tropes';

  @override
  String get and_all_tropes => 'Y: debe tener todos los tropes seleccionados';

  @override
  String get or_any_trope => 'O: coincide con cualquier trope seleccionado';

  @override
  String get top_tropes_by_rating => 'Mejores tropes por valoración';

  @override
  String get top_tropes_by_rating_hint =>
      'Solo libros leídos, al menos 3 libros valorados por trope';

  @override
  String get reading_club => 'Club de lectura';

  @override
  String get book_list_field => 'Lista';

  @override
  String get type_or_pick_value => 'Escribe un valor nuevo o elige uno';

  @override
  String get acquired_date_format_hint => 'AAAA o AAAA-MM-DD';

  @override
  String get invalid_value => 'Valor no válido';

  @override
  String tbr_bulk_over_limit(int total, int limit) {
    return 'Esto dejaría $total libros en tu TBR, por encima de tu límite de $limit. Selecciona menos libros o sube el límite.';
  }

  @override
  String other_books_in_saga_have(String values) {
    return 'Otros libros de esta saga tienen: $values';
  }

  @override
  String get fill_per_book_section => 'Escribir un valor por libro';

  @override
  String get fill_per_book_hint =>
      'Para campos que son distintos en cada libro. Verás los libros con el campo vacío y podrás escribir cada valor.';

  @override
  String save_n_books(int count) {
    return 'Guardar $count libro(s)';
  }

  @override
  String merge_variants_title(String variants, String value, String field) {
    return 'Unir $variants en \"$value\" ($field)';
  }

  @override
  String suggestion_merge_desc(int count) {
    return 'Estos valores solo cambian en tildes, mayúsculas o signos. $count libro(s) pasarán a usar el valor unificado.';
  }

  @override
  String saga_duplicate_number_title(String saga, String number, int count) {
    return 'Saga \"$saga\": $count libros tienen el número $number';
  }

  @override
  String saga_missing_number_title(String saga, int count) {
    return 'Saga \"$saga\": $count libro(s) sin número';
  }

  @override
  String get suggestion_saga_numbering_desc =>
      'El resto de libros de la saga tienen número. Toca un libro para abrirlo y corregir su número.';

  @override
  String suggestion_author_peers_desc(
    int count,
    int total,
    String author,
    String value,
    String field,
  ) {
    return '$count/$total libros de $author tienen \"$value\" como $field';
  }

  @override
  String suggestion_saga_peers_desc(
    int count,
    int total,
    String saga,
    String value,
    String field,
  ) {
    return '$count/$total libros de la saga \"$saga\" tienen \"$value\" como $field';
  }

  @override
  String get suggestion_saga_duplicate_desc =>
      'Dos libros de una saga no deberían tener el mismo número. Toca un libro para abrirlo y corregir su número.';

  @override
  String get spelling_variants => 'Variantes de escritura';

  @override
  String get needs_review => 'Revisar';

  @override
  String get dismiss => 'Descartar';

  @override
  String get review_books => 'Revisar libros';

  @override
  String club_daily_pages_percent(int pages, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: '$pages páginas',
      one: '1 página',
    );
    return '$_temp0 ($percent%) al día';
  }

  @override
  String club_daily_percent(String percent) {
    return '$percent% al día';
  }

  @override
  String club_days_left(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count días',
      one: 'Último día',
    );
    return '$_temp0';
  }

  @override
  String get club_target_passed => 'La fecha objetivo ya ha pasado';

  @override
  String get club_book_finished => 'Libro terminado';

  @override
  String get club_add_target_hint =>
      'Añade una fecha objetivo para ver tu meta diaria';

  @override
  String get book_details_section_reading => 'Lectura';

  @override
  String get book_details_section_author_genre => 'Autor y género';

  @override
  String get book_details_section_series => 'Serie';

  @override
  String get book_details_section_edition => 'Edición';

  @override
  String get book_details_section_my_copy => 'Mi ejemplar';

  @override
  String get release_date_precision_year => 'Año';

  @override
  String get release_date_select_month => 'Seleccionar mes';

  @override
  String release_date_hint_year(String example) {
    return 'Se muestra como \"$example\". Escribe el año.';
  }

  @override
  String release_date_hint_month(String example) {
    return 'Se muestra como \"$example\". Elige el mes y el año.';
  }

  @override
  String release_date_hint_day(String example) {
    return 'Se muestra como \"$example\". Elige el día exacto.';
  }

  @override
  String get cover_and_description => 'Portada y descripción';

  @override
  String get cover_image_url => 'URL de la imagen de portada';

  @override
  String get cover_image_url_hint => 'Pega el enlace de la imagen de portada';

  @override
  String get book_description => 'Descripción';

  @override
  String get manual_metadata_hint =>
      'Si los cambias, al actualizar el libro no se sustituirán. Vacía ambos para volver a buscarlos.';

  @override
  String get metadata_set_manually =>
      'La portada y la descripción se pusieron a mano. Vacíalas en Editar libro para volver a buscarlas.';

  @override
  String get catalog_owned => 'Tengo';

  @override
  String get catalog_missing => 'Me faltan';

  @override
  String get catalog_search_hint => 'Buscar libros de este autor';

  @override
  String get catalog_filter_all => 'Todos';

  @override
  String get catalog_filter_unread => 'Sin leer';

  @override
  String catalog_language(String language) {
    return 'Idioma: $language';
  }

  @override
  String get catalog_any_language => 'Cualquier idioma';

  @override
  String get catalog_sort_oldest => 'Más antiguos primero';

  @override
  String get catalog_sort_newest => 'Más recientes primero';

  @override
  String get catalog_sort_title => 'Título A–Z';

  @override
  String catalog_sources(String sources) {
    return 'Fuentes: $sources';
  }

  @override
  String catalog_source_unavailable(String source) {
    return '$source no disponible';
  }

  @override
  String get catalog_other_books => 'Otros libros';

  @override
  String get catalog_all_books => 'Todos los libros';

  @override
  String get catalog_year_unknown => 'Año desconocido';

  @override
  String catalog_saga_owned(int count) {
    return '$count en tu biblioteca';
  }

  @override
  String get catalog_owned_tag => 'En biblioteca';

  @override
  String get catalog_library_only_tag => 'Solo en tu biblioteca';

  @override
  String get catalog_add_to_library => 'Añadir a mi biblioteca';

  @override
  String get catalog_add_tbreleased => 'Añadir como TBReleased';

  @override
  String get catalog_link_existing => 'Es un libro que ya tengo…';

  @override
  String get catalog_pick_book => '¿Cuál de tus libros es?';

  @override
  String get catalog_not_my_copy => 'No es mi ejemplar';

  @override
  String get catalog_hide => 'Ocultar de esta lista';

  @override
  String get catalog_unhide => 'Volver a mostrar en la lista';

  @override
  String catalog_show_hidden(int count) {
    return 'Mostrar ocultos ($count)';
  }

  @override
  String get catalog_dont_show_hidden => 'No mostrar ocultos';

  @override
  String get catalog_open_book => 'Abrir libro';

  @override
  String get catalog_no_matches => 'Ningún libro coincide';

  @override
  String get catalog_load_failed =>
      'No se pudo conectar con Open Library ni Google Books. Desliza hacia abajo para reintentar.';

  @override
  String get widget_header => 'LEYENDO AHORA';

  @override
  String get widget_start_timer => 'Iniciar cronómetro';

  @override
  String get widget_no_books => 'No hay libros en curso';

  @override
  String get widget_open_app => 'Toca para abrir My Book Vault';

  @override
  String get widget_pick_title => 'Elige un libro';

  @override
  String get widget_pick_empty =>
      'Marca un libro como Empezado en My Book Vault para verlo aquí.';

  @override
  String widget_timer_running(String title) {
    return 'Ya hay un cronómetro en marcha para $title';
  }

  @override
  String widget_session_saved(String duration) {
    return 'Sesión de lectura guardada: $duration';
  }

  @override
  String get widget_paused => 'En pausa';

  @override
  String get widget_previous_book => 'Libro anterior';

  @override
  String get widget_next_book => 'Libro siguiente';

  @override
  String get widget_timer_channel => 'Cronómetro de lectura';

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
    return '~$minutes min restantes';
  }

  @override
  String widget_time_left_hours(int hours) {
    return '~$hours h restantes';
  }

  @override
  String widget_time_left_hours_minutes(int hours, int minutes) {
    return '~$hours h $minutes min restantes';
  }

  @override
  String get year_summary_title => 'Resumen del año';

  @override
  String year_summary_card_title(String year) {
    return 'Resumen de $year';
  }

  @override
  String get year_summary_card_subtitle =>
      'Géneros, mediana de páginas, idioma, formato y ritmo';

  @override
  String get year_summary_median_pages => 'Mediana de páginas';

  @override
  String year_summary_avg_pages(String avg) {
    return 'Media $avg';
  }

  @override
  String year_summary_avg_total_pages(String avg, String total) {
    return 'Media $avg · $total total';
  }

  @override
  String year_summary_five_star_count(int count) {
    return '$count de 5 estrellas';
  }

  @override
  String get year_summary_reading_time => 'Tiempo leyendo';

  @override
  String year_summary_days_streak(int days, int streak) {
    return '${days}d leídos · racha ${streak}d';
  }

  @override
  String year_summary_days_read(int days) {
    return '$days días leídos';
  }

  @override
  String get year_summary_challenge_title => 'Reto del año';

  @override
  String get year_summary_taste_section => 'Gustos y desglose';

  @override
  String get year_summary_top_genres => 'Géneros más leídos';

  @override
  String get year_summary_top_tropes => 'Tropos más leídos';

  @override
  String get year_summary_top_authors => 'Autores más leídos';

  @override
  String get year_summary_languages => 'Idiomas';

  @override
  String get year_summary_formats => 'Formatos';

  @override
  String get year_summary_format_language => 'Formato × Idioma';

  @override
  String get year_summary_editorials => 'Editoriales más leídas';

  @override
  String get year_summary_places => 'Origen de los libros';

  @override
  String get year_summary_series_vs_standalone => 'Sagas vs. Autoconclusivos';

  @override
  String get year_summary_sagas_completed => 'Sagas completadas';

  @override
  String get year_summary_pace_section => 'Ritmo y hábitos';

  @override
  String get year_summary_books_per_month => 'Libros por mes';

  @override
  String year_summary_best_month(String month, int count) {
    return 'Mejor: $month ($count)';
  }

  @override
  String year_summary_quietest_month(String month, int count) {
    return 'Más flojo: $month ($count)';
  }

  @override
  String year_summary_median_days(String median, String avg) {
    return 'Mediana ${median}d · Media ${avg}d por libro';
  }

  @override
  String get year_summary_fastest => 'Más rápido';

  @override
  String get year_summary_slowest => 'Más lento';

  @override
  String get year_summary_longest_streak => 'Racha más larga';

  @override
  String get year_summary_peak_time => 'Franja favorita';

  @override
  String get year_summary_rereads => 'Relecturas';

  @override
  String get year_summary_dnfs => 'Abandonados';

  @override
  String get year_summary_tandem => 'Tándem';

  @override
  String get year_summary_club_reads => 'Clubs de lectura';

  @override
  String get year_summary_highlights_section => 'Destacados del año';

  @override
  String get year_summary_shortest => 'Más corto';

  @override
  String get year_summary_longest => 'Más largo';

  @override
  String get year_summary_highest_rated => 'Mejor valorados';

  @override
  String get year_summary_rating_criteria => 'Media por criterio de valoración';

  @override
  String get year_summary_publication_years => 'Años de publicación';

  @override
  String get year_summary_oldest => 'Más antiguo';

  @override
  String get year_summary_newest => 'Más reciente';

  @override
  String year_summary_new_releases_vs_backlist(
    int newReleases,
    String year,
    int backlist,
  ) {
    return '$newReleases novedades ($year) · $backlist anteriores';
  }

  @override
  String get year_summary_share => 'Compartir resumen del año';

  @override
  String get year_summary_share_image => 'Compartir imagen';

  @override
  String get year_summary_share_preparing => 'Preparando imagen…';

  @override
  String year_summary_share_header(String year) {
    return 'Resumen de lectura $year';
  }

  @override
  String year_summary_med_pages_chip(String pages) {
    return '$pages pág. med.';
  }

  @override
  String get year_summary_slot_late_night => 'Madrugada (0–6h)';

  @override
  String get year_summary_slot_morning => 'Mañana (6–12h)';

  @override
  String get year_summary_slot_afternoon => 'Tarde (12–18h)';

  @override
  String get year_summary_slot_night => 'Noche (18–24h)';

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
    return 'Aún no hay libros terminados en $year.';
  }

  @override
  String get year_summary_books_read => 'Libros leídos';

  @override
  String year_summary_books_chip(int count) {
    return '$count libros';
  }

  @override
  String get onboarding_skip => 'Saltar';

  @override
  String get onboarding_back => 'Atrás';

  @override
  String get onboarding_slide1_title => 'Tu biblioteca, organizada al instante';

  @override
  String get onboarding_slide1_desc =>
      'Escanea códigos de barras, busca por ISBN o añade libros manualmente — incluyendo sagas, bundles y ediciones.';

  @override
  String get onboarding_slide1_badge => 'Autocompletar con ISBN';

  @override
  String get onboarding_slide1_scan_sub =>
      'Portada, autor, páginas y saga obtenidos';

  @override
  String get onboarding_slide2_title => 'Registra progreso y mide tus lecturas';

  @override
  String get onboarding_slide2_desc =>
      'Actualiza por página o porcentaje, usa el cronómetro integrado y sincroniza capítulos con Lectura en Tándem.';

  @override
  String get onboarding_slide2_timer_label => 'Cronómetro de lectura';

  @override
  String get onboarding_slide2_logged => 'Registrado hoy · 1h 12m';

  @override
  String get onboarding_slide2_streak => 'Racha de 12 días';

  @override
  String get onboarding_slide3_title => 'Organiza, descubre y resume';

  @override
  String get onboarding_slide3_desc =>
      'Gestiona listas personalizadas, clubs de lectura y tu TBR — luego explora tus estadísticas y tu resumen anual.';

  @override
  String get onboarding_slide3_tbr_title => 'Lista TBR';

  @override
  String get onboarding_slide3_tbr_sub => 'Limita tus próximas lecturas';

  @override
  String get onboarding_slide3_lists_title => 'Listas';

  @override
  String get onboarding_slide3_lists_sub => 'Comparte mosaicos en PNG';

  @override
  String get onboarding_slide3_random_title => 'Aleatorio';

  @override
  String get onboarding_slide3_random_sub => 'Elige por libros o filtros';

  @override
  String get onboarding_slide3_summary_title => 'Resumen anual';

  @override
  String get onboarding_slide3_summary_sub =>
      'Gráficos y resumen para compartir';

  @override
  String get onboarding_slide4_theme_label => 'Tema';

  @override
  String get onboarding_slide4_begin_label => '¿Cómo quieres empezar?';

  @override
  String get onboarding_action_add_title => 'Añade tu primer libro';

  @override
  String get onboarding_action_add_sub =>
      'Escanea código, busca ISBN o añade a mano';

  @override
  String get onboarding_action_import_title => 'Importar de Goodreads / CSV';

  @override
  String get onboarding_action_import_sub => 'Trae tu biblioteca actual';

  @override
  String get onboarding_action_backup_title => 'Restaurar copia en la nube';

  @override
  String get onboarding_action_backup_sub =>
      'Inicia sesión con Google para sincronizar';

  @override
  String get onboarding_go_to_library => 'O ir directamente a mi biblioteca';

  @override
  String get tutorial_search_hint => 'Buscar temas (Goodreads, TBR, copia...)';

  @override
  String tutorial_matching_topics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temas coincidentes',
      one: '1 tema coincidente',
    );
    return '$_temp0';
  }

  @override
  String tutorial_no_matches(String query) {
    return 'Ningún tema coincide con \"$query\"';
  }

  @override
  String get tutorial_replay_title => 'Ver guía de bienvenida';

  @override
  String get tutorial_replay_subtitle =>
      'Vuelve a ver la introducción de 4 pasos';

  @override
  String get tutorial_go_home => 'Ir a Inicio';

  @override
  String get tutorial_go_add_book => 'Añadir libro';

  @override
  String get tutorial_go_my_books => 'Ir a Mis Libros';

  @override
  String get tutorial_go_statistics => 'Ir a Estadísticas';

  @override
  String get tutorial_go_random => 'Ir a Aleatorio';

  @override
  String get tutorial_go_cloud_sync => 'Abrir Sincronización';

  @override
  String get tutorial_go_import_export => 'Abrir Importar / Exportar';

  @override
  String get tutorial_go_library_tools => 'Abrir Herramientas';

  @override
  String get hint_badge => 'Consejo rápido';

  @override
  String get hint_got_it => 'Entendido';

  @override
  String get hint_home_title => 'Empieza tu biblioteca';

  @override
  String get hint_home_body =>
      'Pulsa + para escanear un código de barras, rellenar por ISBN o añadir un libro a mano. También puedes importar un CSV de Goodreads desde Ajustes.';

  @override
  String get hint_home_action => 'Añadir primer libro';

  @override
  String get hint_lists_title => 'Organiza con listas personalizadas';

  @override
  String get hint_lists_body =>
      'Cada lista agrupa un tipo (Libros, Autores, Sagas, Géneros o Tropos) con su propio icono. Ordénala a mano y compártela como imagen PNG.';

  @override
  String get hint_lists_action => 'Crear primera lista';

  @override
  String get hint_tbr_title => 'Cómo funciona tu TBR';

  @override
  String get hint_tbr_body =>
      'Marca libros sin leer como TBR desde su ficha para planear tus próximas lecturas. Puedes poner un límite de TBR en Ajustes → Visualización.';

  @override
  String get hint_clubs_title => 'Sigue tus clubs de lectura';

  @override
  String get hint_clubs_body =>
      'Añade un libro a un Club de Lectura desde su ficha con fecha objetivo para ver aquí tu meta diaria de páginas.';
}
