import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:biomedical_literature/common/widgets/catalog_scaffold.dart';
import 'package:biomedical_literature/common/theme/image_sources.dart';
import 'package:biomedical_literature/l10n/generated/app_localizations.dart';

import '../../domain/i_publication_repository.dart';
import '../bloc/detail/publication_detail_cubit.dart';

class PublicationDetailScreen extends StatelessWidget {
  const PublicationDetailScreen({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final isRussian = l.localeName == 'ru';
    final theme = Theme.of(context);
    return BlocProvider(
      key: ValueKey(id),
      create: (context) =>
          PublicationDetailCubit(context.read<IPublicationRepository>())
            ..load(id),
      child: CatalogScaffold(
        title: l.detail,
        child: BlocBuilder<PublicationDetailCubit, PublicationDetailState>(
          builder: (context, state) => switch (state) {
            DetailLoading() => const Center(child: CircularProgressIndicator()),
            DetailMissing() => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.missing),
                  TextButton(
                    onPressed: () => context.go('/'),
                    child: Text(l.back),
                  ),
                ],
              ),
            ),
            DetailFailure() => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l.error),
                  TextButton(
                    onPressed: () =>
                        context.read<PublicationDetailCubit>().load(id),
                    child: Text(l.retry),
                  ),
                ],
              ),
            ),
            DetailReady(:final item, :final related) => ListView(
              padding: const EdgeInsets.symmetric(vertical: 20),
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: CircleAvatar(
                    radius: 28,
                    child: Icon(ImageSources.publication),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  isRussian ? item.titleRu : item.title,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                for (final (label, value) in [
                  (l.authors, isRussian ? item.authorsRu : item.authors),
                  (l.journal, isRussian ? item.journalRu : item.journal),
                  (l.year, item.year.toString()),
                  if (item.doi != null) (l.doi, item.doi!),
                  if ((isRussian ? item.abstractTextRu : item.abstractText)
                      case final abstractText?)
                    (l.abstractText, abstractText),
                ])
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        SelectableText(value, style: theme.textTheme.bodyLarge),
                      ],
                    ),
                  ),
                if (related != null)
                  Card.outlined(
                    child: ListTile(
                      title: Text(isRussian ? related.titleRu : related.title),
                      subtitle: Text(l.reference),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.push('/publication/${related.id}'),
                    ),
                  ),
              ],
            ),
          },
        ),
      ),
    );
  }
}
