import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/i_publication_repository.dart';
import '../../../domain/publication_model.dart';

sealed class PublicationDetailState {
  const PublicationDetailState();
}

class DetailLoading extends PublicationDetailState {}

class DetailMissing extends PublicationDetailState {}

class DetailFailure extends PublicationDetailState {}

class DetailReady extends PublicationDetailState {
  const DetailReady(this.item, this.related);
  final PublicationModel item;
  final PublicationModel? related;
}

class PublicationDetailCubit extends Cubit<PublicationDetailState> {
  PublicationDetailCubit(this.repository) : super(DetailLoading());
  final IPublicationRepository repository;
  Future<void> load(String id) async {
    emit(DetailLoading());
    try {
      final item = await repository.getById(id);
      if (isClosed) return;
      if (item == null) {
        emit(DetailMissing());
        return;
      }
      final related = item.relatedId == null
          ? null
          : await repository.getById(item.relatedId!);
      if (!isClosed) emit(DetailReady(item, related));
    } catch (_) {
      if (!isClosed) emit(DetailFailure());
    }
  }
}
