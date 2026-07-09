/// Represents a book returned by the Open Library search API.
class Book {
  final String key;
  final String title;
  final List<String> authorNames;
  final int? firstPublishYear;
  final int? coverId;
  final List<String> publishers;
  final List<String> languages;

  const Book({
    required this.key,
    required this.title,
    this.authorNames = const [],
    this.firstPublishYear,
    this.coverId,
    this.publishers = const [],
    this.languages = const [],
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      key: json['key'] as String? ?? '',
      title: json['title'] as String? ?? 'Título desconhecido',
      authorNames:
          (json['author_name'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
      firstPublishYear: json['first_publish_year'] as int?,
      coverId: json['cover_i'] as int?,
      publishers:
          (json['publisher'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
      languages:
          (json['language'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
    );
  }

  /// Mirrors the field names expected by [Book.fromJson] so it can be reused
  /// when reading persisted favorites back from storage.
  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'title': title,
      'author_name': authorNames,
      'first_publish_year': firstPublishYear,
      'cover_i': coverId,
      'publisher': publishers,
      'language': languages,
    };
  }

  String get authorsLabel =>
      authorNames.isEmpty ? 'Autor desconhecido' : authorNames.join(', ');

  String? get coverUrlMedium =>
      coverId == null ? null : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';

  String? get coverUrlLarge =>
      coverId == null ? null : 'https://covers.openlibrary.org/b/id/$coverId-L.jpg';
}
