import '../domain/i_publication_repository.dart';
import '../domain/publication_model.dart';
import 'publication_mocks.dart';

class PublicationRepository implements IPublicationRepository {
  @override
  Future<List<PublicationModel>> getCatalog() async => publicationMocks;
  @override
  Future<PublicationModel?> getById(String id) async =>
      publicationMocks.where((item) => item.id == id).firstOrNull;
}
