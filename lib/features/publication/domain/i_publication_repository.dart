import 'publication_model.dart';

abstract interface class IPublicationRepository {
  Future<List<PublicationModel>> getCatalog();
  Future<PublicationModel?> getById(String id);
}
