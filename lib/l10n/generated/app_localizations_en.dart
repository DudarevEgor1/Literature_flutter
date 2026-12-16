// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'Biomedical literature';

  @override
  String get catalog => 'Catalogue';

  @override
  String get detail => 'Publication';

  @override
  String get search => 'Search by title';

  @override
  String get clear => 'Clear search';

  @override
  String get empty => 'No publications found';

  @override
  String get missing => 'Publication not found';

  @override
  String get error => 'Could not load publications';

  @override
  String get retry => 'Retry';

  @override
  String get language => 'Switch to Russian';

  @override
  String get theme => 'Switch theme';

  @override
  String get authors => 'Authors';

  @override
  String get journal => 'Journal';

  @override
  String get year => 'Year';

  @override
  String get abstractText => 'Abstract';

  @override
  String get reference => 'Related publication';

  @override
  String get doi => 'DOI';

  @override
  String get back => 'Back to catalogue';

  @override
  String count(int total) {
    return 'Publications: $total';
  }
}
