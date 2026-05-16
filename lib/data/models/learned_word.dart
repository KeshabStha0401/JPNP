import 'package:freezed_annotation/freezed_annotation.dart';

part 'learned_word.freezed.dart';
part 'learned_word.g.dart';

@freezed
class LearnedWord with _$LearnedWord {
  const factory LearnedWord({
    required int id,
    String? userId,
    required int vocabularyId,
    required DateTime learnedDate,
    @Default(0) int reviewCount,
    DateTime? lastReviewed,
    DateTime? nextReview,
    @Default('medium') String difficulty,
    String? notes,
    @Default(false) bool isBookmarked,
    required DateTime syncedAt,
  }) = _LearnedWord;

  factory LearnedWord.fromJson(Map<String, dynamic> json) =>
      _$LearnedWordFromJson(json);
}

/// Extension methods for LearnedWord SQLite operations
extension LearnedWordSqlite on LearnedWord {
  /// Convert LearnedWord instance to a map suitable for SQLite storage
  Map<String, dynamic> toSqliteMap() => {
        'id': id,
        'userId': userId,
        'vocabularyId': vocabularyId,
        'learnedDate': learnedDate.toIso8601String(),
        'reviewCount': reviewCount,
        'lastReviewed': lastReviewed?.toIso8601String(),
        'nextReview': nextReview?.toIso8601String(),
        'difficulty': difficulty,
        'notes': notes,
        'isBookmarked': isBookmarked ? 1 : 0,
        'syncedAt': syncedAt.toIso8601String(),
      };
}

/// Extension factory methods for LearnedWord
extension LearnedWordSqliteFactory on LearnedWord {
  /// Create LearnedWord instance from SQLite map
  static LearnedWord fromSqliteMap(Map<String, dynamic> json) {
    return LearnedWord(
      id: json['id'] as int,
      userId: json['userId'] as String?,
      vocabularyId: json['vocabularyId'] as int,
      learnedDate: DateTime.parse(json['learnedDate'] as String),
      reviewCount: json['reviewCount'] as int? ?? 0,
      lastReviewed: json['lastReviewed'] != null
          ? DateTime.parse(json['lastReviewed'] as String)
          : null,
      nextReview: json['nextReview'] != null
          ? DateTime.parse(json['nextReview'] as String)
          : null,
      difficulty: json['difficulty'] as String? ?? 'medium',
      notes: json['notes'] as String?,
      isBookmarked: (json['isBookmarked'] as int?) == 1,
      syncedAt: DateTime.parse(json['syncedAt'] as String),
    );
  }
}
