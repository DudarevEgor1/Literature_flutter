class PublicationModel {
  const PublicationModel({
    required this.id,
    required this.title,
    required this.titleRu,
    required this.authors,
    required this.authorsRu,
    required this.journal,
    required this.journalRu,
    required this.year,
    this.doi,
    this.abstractText,
    this.abstractTextRu,
    this.relatedId,
  });

  final String id;
  final String title, titleRu;
  final String authors, authorsRu;
  final String journal, journalRu;
  final int year;
  final String? doi, abstractText, abstractTextRu, relatedId;
}
