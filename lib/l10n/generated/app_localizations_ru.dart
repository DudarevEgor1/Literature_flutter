// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get title => 'Биомедицинская литература';

  @override
  String get catalog => 'Каталог';

  @override
  String get detail => 'Публикация';

  @override
  String get search => 'Поиск по названию';

  @override
  String get clear => 'Очистить поиск';

  @override
  String get empty => 'Ничего не найдено';

  @override
  String get missing => 'Публикация не найдена';

  @override
  String get error => 'Не удалось загрузить данные';

  @override
  String get retry => 'Повторить';

  @override
  String get language => 'Переключить на английский';

  @override
  String get theme => 'Переключить тему';

  @override
  String get authors => 'Авторы';

  @override
  String get journal => 'Журнал';

  @override
  String get year => 'Год';

  @override
  String get abstractText => 'Аннотация';

  @override
  String get reference => 'Связанная публикация';

  @override
  String get doi => 'DOI';

  @override
  String get back => 'К списку';

  @override
  String count(int total) {
    return 'Публикаций: $total';
  }
}
