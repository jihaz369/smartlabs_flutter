/// Parsed datasheet model.
class Datasheet {
  final String id;
  final String partNumber;
  final String manufacturer;
  final String? title;
  final String? revision;
  final DateTime? date;
  final int? pageCount;
  final Map<String, dynamic> extractedParameters;
  final List<String> extractedImages;
  final List<String> tables;
  final String filePath;

  Datasheet({
    required this.id,
    required this.partNumber,
    required this.manufacturer,
    this.title,
    this.revision,
    this.date,
    this.pageCount,
    this.extractedParameters = const {},
    this.extractedImages = const [],
    this.tables = const [],
    required this.filePath,
  });
}
