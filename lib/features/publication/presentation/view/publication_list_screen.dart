import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:biomedical_literature/common/widgets/catalog_scaffold.dart';
import 'package:biomedical_literature/common/theme/image_sources.dart';
import 'package:biomedical_literature/l10n/generated/app_localizations.dart';

import '../bloc/list/publication_list_cubit.dart';

class PublicationListScreen extends StatefulWidget {
  const PublicationListScreen({super.key});
  @override
  State<PublicationListScreen> createState() => _PublicationListScreenState();
}

class _PublicationListScreenState extends State<PublicationListScreen> {
  late final TextEditingController field;
  final scroll = ScrollController();
  @override
  void initState() {
    super.initState();
    final state = context.read<PublicationListCubit>().state;
    field = TextEditingController(
      text: state is CatalogReady ? state.query : '',
    );
  }

  @override
  void dispose() {
    field.dispose();
    scroll.dispose();
    super.dispose();
  }

  void search(String value) {
    if (scroll.hasClients) scroll.jumpTo(0);
    context.read<PublicationListCubit>().search(value);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final isRussian = l.localeName == 'ru';
    final theme = Theme.of(context);
    return CatalogScaffold(
      title: l.catalog,
      child: BlocBuilder<PublicationListCubit, PublicationListState>(
        builder: (context, state) => switch (state) {
          CatalogLoading() => const Center(child: CircularProgressIndicator()),
          CatalogFailure() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l.error),
                TextButton(
                  onPressed: context.read<PublicationListCubit>().load,
                  child: Text(l.retry),
                ),
              ],
            ),
          ),
          CatalogReady() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(l.title, style: theme.textTheme.headlineMedium),
              ),
              TextField(
                controller: field,
                onChanged: search,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: l.search,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: state.query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: l.clear,
                          onPressed: () {
                            field.clear();
                            search('');
                          },
                          icon: const Icon(Icons.clear),
                        ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  l.count(state.items.length),
                  style: theme.textTheme.labelLarge,
                ),
              ),
              Expanded(
                child: state.items.isEmpty
                    ? Center(child: Text(l.empty))
                    : ListView.builder(
                        key: const PageStorageKey('publications'),
                        controller: scroll,
                        itemCount: state.items.length,
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          final journal = isRussian
                              ? item.journalRu
                              : item.journal;
                          return Card.outlined(
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              leading: CircleAvatar(
                                child: Icon(ImageSources.publication),
                              ),
                              title: Text(
                                isRussian ? item.titleRu : item.title,
                              ),
                              subtitle: Text('$journal · ${item.year}'),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () =>
                                  context.push('/publication/${item.id}'),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        },
      ),
    );
  }
}
