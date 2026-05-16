// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learned_word.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LearnedWordImpl _$$LearnedWordImplFromJson(Map<String, dynamic> json) =>
    _$LearnedWordImpl(
      id: (json['id'] as num).toInt(),
      userId: json['userId'] as String?,
      vocabularyId: (json['vocabularyId'] as num).toInt(),
      learnedDate: DateTime.parse(json['learnedDate'] as String),
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      lastReviewed: json['lastReviewed'] == null
          ? null
          : DateTime.parse(json['lastReviewed'] as String),
      nextReview: json['nextReview'] == null
          ? null
          : DateTime.parse(json['nextReview'] as String),
      difficulty: json['difficulty'] as String? ?? 'medium',
      notes: json['notes'] as String?,
      isBookmarked: json['isBookmarked'] as bool? ?? false,
      syncedAt: DateTime.parse(json['syncedAt'] as String),
    );

Map<String, dynamic> _$$LearnedWordImplToJson(_$LearnedWordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'vocabularyId': instance.vocabularyId,
      'learnedDate': instance.learnedDate.toIso8601String(),
      'reviewCount': instance.reviewCount,
      'lastReviewed': instance.lastReviewed?.toIso8601String(),
      'nextReview': instance.nextReview?.toIso8601String(),
      'difficulty': instance.difficulty,
      'notes': instance.notes,
      'isBookmarked': instance.isBookmarked,
      'syncedAt': instance.syncedAt.toIso8601String(),
    };
