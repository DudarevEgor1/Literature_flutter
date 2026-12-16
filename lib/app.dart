import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'common/navigation/app_router.dart';
import 'common/settings/settings_cubit.dart';
import 'common/theme/app_theme.dart';
import 'l10n/generated/app_localizations.dart';
import 'features/publication/data/publication_repository.dart';
import 'features/publication/domain/i_publication_repository.dart';
import 'features/publication/presentation/bloc/list/publication_list_cubit.dart';

class LiteratureApp extends StatefulWidget {
  const LiteratureApp({super.key});
  @override
  State<LiteratureApp> createState() => _LiteratureAppState();
}

class _LiteratureAppState extends State<LiteratureApp> {
  final router = createRouter();
  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RepositoryProvider<IPublicationRepository>(
        create: (_) => PublicationRepository(),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => SettingsCubit()),
            BlocProvider(
              create: (context) =>
                  PublicationListCubit(context.read<IPublicationRepository>())
                    ..load(),
            ),
          ],
          child: BlocBuilder<SettingsCubit, Settings>(
            builder: (context, settings) => MaterialApp.router(
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => AppLocalizations.of(context)!.title,
              routerConfig: router,
              theme: AppTheme.build(Brightness.light),
              darkTheme: AppTheme.build(Brightness.dark),
              themeMode: settings.theme,
              locale: settings.locale,
              supportedLocales: AppLocalizations.supportedLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
            ),
          ),
        ),
      );
}
