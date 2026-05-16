// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vocabulary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VocabularyImpl _$$VocabularyImplFromJson(Map<String, dynamic> json) =>
    _$VocabularyImpl(
      id: (json['id'] as num).toInt(),
      japanese: json['japanese'] as String,
      english: json['english'] as String,
      nepali: json['nepali'] as String,
      romaji: json['romaji'] as String?,
      jlpt: json['jlpt'] as String?,
      partsOfSpeech: json['partsOfSpeech'] as String?,
      writings: json['writings'] as String?,
      readings: json['readings'] as String?,
      tags: json['tags'] as String?,
      isCommon: json['isCommon'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$VocabularyImplToJson(_$VocabularyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'japanese': instance.japanese,
      'english': instance.english,
      'nepali': instance.nepali,
      'romaji': instance.romaji,
      'jlpt': instance.jlpt,
      'partsOfSpeech': instance.partsOfSpeech,
      'writings': instance.writings,
      'readings': instance.readings,
      'tags': instance.tags,
      'isCommon': instance.isCommon,
      'createdAt': instance.createdAt.toIso8601String(),
    };
