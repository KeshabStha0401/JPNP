import 'package:freezed_annotation/freezed_annotation.dart';

part 'vocabulary.freezed.dart';
part 'vocabulary.g.dart';

@freezed
class Vocabulary with _$Vocabulary {
  const factory Vocabulary({
    required int id,
    required String japanese,
    required String english,
    required String nepali,
    String? romaji,
    String? jlpt,
    String? partsOfSpeech,
    String? writings,
    String? readings,
    String? tags,
    @Default(false) bool isCommon,
    required DateTime createdAt,
  }) = _Vocabulary;

  factory Vocabulary.fromJson(Map<String, dynamic> json) =>
      _$VocabularyFromJson(json);
}

/// Extension methods for Vocabulary SQLite operations
extension VocabularySqlite on Vocabulary {
  /// Convert Vocabulary instance to a map suitable for SQLite storage
  Map<String, dynamic> toSqliteMap() => {
        'id': id,
        'japanese': japanese,
        'english': english,
        'nepali': nepali,
        'romaji': romaji,
        'jlpt': jlpt,
        'partsOfSpeech': partsOfSpeech,
        'writings': writings,
        'readings': readings,
        'tags': tags,
        'isCommon': isCommon ? 1 : 0,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Extension factory methods for Vocabulary
extension VocabularySqliteFactory on Vocabulary {
  /// Create Vocabulary instance from SQLite map
  static Vocabulary fromSqliteMap(Map<String, dynamic> json) {
    return Vocabulary(
      id: json['id'] as int,
      japanese: json['japanese'] as String,
      english: json['english'] as String,
      nepali: json['nepali'] as String,
      romaji: json['romaji'] as String?,
      jlpt: json['jlpt'] as String?,
      partsOfSpeech: json['partsOfSpeech'] as String?,
      writings: json['writings'] as String?,
      readings: json['readings'] as String?,
      tags: json['tags'] as String?,
      isCommon: (json['isCommon'] as int?) == 1,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
