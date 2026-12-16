import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_publication_repository.dart';
import '../../../domain/publication_model.dart';

sealed class PublicationListState {
  const PublicationListState();
}

class CatalogLoading extends PublicationListState {}

class CatalogFailure extends PublicationListState {}

class CatalogReady extends PublicationListState {
  const CatalogReady(this.query, this.items);
  final String query;
  final List<PublicationModel> items;
}

class PublicationListCubit extends Cubit<PublicationListState> {
  PublicationListCubit(this.repository) : super(CatalogLoading());
  final IPublicationRepository repository;
  List<PublicationModel> _catalog = const [];
  Future<void> load() async {
    emit(CatalogLoading());
    try {
      _catalog = List.unmodifiable(await repository.getCatalog());
      if (!isClosed) search('');
    } catch (_) {
      if (!isClosed) emit(CatalogFailure());
    }
  }

  void search(String query) {
    final term = query.trim().toLowerCase();
    emit(
      CatalogReady(
        query,
        term.isEmpty
            ? _catalog
            : List.unmodifiable(
                _catalog.where(
                  (p) =>
                      p.title.toLowerCase().contains(term) ||
                      p.titleRu.toLowerCase().contains(term),
                ),
              ),
      ),
    );
  }
}
