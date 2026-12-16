import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

typedef Settings = ({ThemeMode theme, Locale locale});

class SettingsCubit extends Cubit<Settings> {
  SettingsCubit() : super((theme: ThemeMode.light, locale: const Locale('ru')));
  void toggleTheme() => emit((
    theme: state.theme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    locale: state.locale,
  ));
  void toggleLanguage() => emit((
    locale: Locale(state.locale.languageCode == 'ru' ? 'en' : 'ru'),
    theme: state.theme,
  ));
}
