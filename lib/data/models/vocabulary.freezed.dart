// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vocabulary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Vocabulary _$VocabularyFromJson(Map<String, dynamic> json) {
  return _Vocabulary.fromJson(json);
}

/// @nodoc
mixin _$Vocabulary {
  int get id => throw _privateConstructorUsedError;
  String get japanese => throw _privateConstructorUsedError;
  String get english => throw _privateConstructorUsedError;
  String get nepali => throw _privateConstructorUsedError;
  String? get romaji => throw _privateConstructorUsedError;
  String? get jlpt => throw _privateConstructorUsedError;
  String? get partsOfSpeech => throw _privateConstructorUsedError;
  String? get writings => throw _privateConstructorUsedError;
  String? get readings => throw _privateConstructorUsedError;
  String? get tags => throw _privateConstructorUsedError;
  bool get isCommon => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Vocabulary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Vocabulary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VocabularyCopyWith<Vocabulary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VocabularyCopyWith<$Res> {
  factory $VocabularyCopyWith(
    Vocabulary value,
    $Res Function(Vocabulary) then,
  ) = _$VocabularyCopyWithImpl<$Res, Vocabulary>;
  @useResult
  $Res call({
    int id,
    String japanese,
    String english,
    String nepali,
    String? romaji,
    String? jlpt,
    String? partsOfSpeech,
    String? writings,
    String? readings,
    String? tags,
    bool isCommon,
    DateTime createdAt,
  });
}

/// @nodoc
class _$VocabularyCopyWithImpl<$Res, $Val extends Vocabulary>
    implements $VocabularyCopyWith<$Res> {
  _$VocabularyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Vocabulary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? japanese = null,
    Object? english = null,
    Object? nepali = null,
    Object? romaji = freezed,
    Object? jlpt = freezed,
    Object? partsOfSpeech = freezed,
    Object? writings = freezed,
    Object? readings = freezed,
    Object? tags = freezed,
    Object? isCommon = null,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            japanese: null == japanese
                ? _value.japanese
                : japanese // ignore: cast_nullable_to_non_nullable
                      as String,
            english: null == english
                ? _value.english
                : english // ignore: cast_nullable_to_non_nullable
                      as String,
            nepali: null == nepali
                ? _value.nepali
                : nepali // ignore: cast_nullable_to_non_nullable
                      as String,
            romaji: freezed == romaji
                ? _value.romaji
                : romaji // ignore: cast_nullable_to_non_nullable
                      as String?,
            jlpt: freezed == jlpt
                ? _value.jlpt
                : jlpt // ignore: cast_nullable_to_non_nullable
                      as String?,
            partsOfSpeech: freezed == partsOfSpeech
                ? _value.partsOfSpeech
                : partsOfSpeech // ignore: cast_nullable_to_non_nullable
                      as String?,
            writings: freezed == writings
                ? _value.writings
                : writings // ignore: cast_nullable_to_non_nullable
                      as String?,
            readings: freezed == readings
                ? _value.readings
                : readings // ignore: cast_nullable_to_non_nullable
                      as String?,
            tags: freezed == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as String?,
            isCommon: null == isCommon
                ? _value.isCommon
                : isCommon // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VocabularyImplCopyWith<$Res>
    implements $VocabularyCopyWith<$Res> {
  factory _$$VocabularyImplCopyWith(
    _$VocabularyImpl value,
    $Res Function(_$VocabularyImpl) then,
  ) = __$$VocabularyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String japanese,
    String english,
    String nepali,
    String? romaji,
    String? jlpt,
    String? partsOfSpeech,
    String? writings,
    String? readings,
    String? tags,
    bool isCommon,
    DateTime createdAt,
  });
}

/// @nodoc
class __$$VocabularyImplCopyWithImpl<$Res>
    extends _$VocabularyCopyWithImpl<$Res, _$VocabularyImpl>
    implements _$$VocabularyImplCopyWith<$Res> {
  __$$VocabularyImplCopyWithImpl(
    _$VocabularyImpl _value,
    $Res Function(_$VocabularyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Vocabulary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? japanese = null,
    Object? english = null,
    Object? nepali = null,
    Object? romaji = freezed,
    Object? jlpt = freezed,
    Object? partsOfSpeech = freezed,
    Object? writings = freezed,
    Object? readings = freezed,
    Object? tags = freezed,
    Object? isCommon = null,
    Object? createdAt = null,
  }) {
    return _then(
      _$VocabularyImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        japanese: null == japanese
            ? _value.japanese
            : japanese // ignore: cast_nullable_to_non_nullable
                  as String,
        english: null == english
            ? _value.english
            : english // ignore: cast_nullable_to_non_nullable
                  as String,
        nepali: null == nepali
            ? _value.nepali
            : nepali // ignore: cast_nullable_to_non_nullable
                  as String,
        romaji: freezed == romaji
            ? _value.romaji
            : romaji // ignore: cast_nullable_to_non_nullable
                  as String?,
        jlpt: freezed == jlpt
            ? _value.jlpt
            : jlpt // ignore: cast_nullable_to_non_nullable
                  as String?,
        partsOfSpeech: freezed == partsOfSpeech
            ? _value.partsOfSpeech
            : partsOfSpeech // ignore: cast_nullable_to_non_nullable
                  as String?,
        writings: freezed == writings
            ? _value.writings
            : writings // ignore: cast_nullable_to_non_nullable
                  as String?,
        readings: freezed == readings
            ? _value.readings
            : readings // ignore: cast_nullable_to_non_nullable
                  as String?,
        tags: freezed == tags
            ? _value.tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as String?,
        isCommon: null == isCommon
            ? _value.isCommon
            : isCommon // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VocabularyImpl implements _Vocabulary {
  const _$VocabularyImpl({
    required this.id,
    required this.japanese,
    required this.english,
    required this.nepali,
    this.romaji,
    this.jlpt,
    this.partsOfSpeech,
    this.writings,
    this.readings,
    this.tags,
    this.isCommon = false,
    required this.createdAt,
  });

  factory _$VocabularyImpl.fromJson(Map<String, dynamic> json) =>
      _$$VocabularyImplFromJson(json);

  @override
  final int id;
  @override
  final String japanese;
  @override
  final String english;
  @override
  final String nepali;
  @override
  final String? romaji;
  @override
  final String? jlpt;
  @override
  final String? partsOfSpeech;
  @override
  final String? writings;
  @override
  final String? readings;
  @override
  final String? tags;
  @override
  @JsonKey()
  final bool isCommon;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'Vocabulary(id: $id, japanese: $japanese, english: $english, nepali: $nepali, romaji: $romaji, jlpt: $jlpt, partsOfSpeech: $partsOfSpeech, writings: $writings, readings: $readings, tags: $tags, isCommon: $isCommon, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VocabularyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.japanese, japanese) ||
                other.japanese == japanese) &&
            (identical(other.english, english) || other.english == english) &&
            (identical(other.nepali, nepali) || other.nepali == nepali) &&
            (identical(other.romaji, romaji) || other.romaji == romaji) &&
            (identical(other.jlpt, jlpt) || other.jlpt == jlpt) &&
            (identical(other.partsOfSpeech, partsOfSpeech) ||
                other.partsOfSpeech == partsOfSpeech) &&
            (identical(other.writings, writings) ||
                other.writings == writings) &&
            (identical(other.readings, readings) ||
                other.readings == readings) &&
            (identical(other.tags, tags) || other.tags == tags) &&
            (identical(other.isCommon, isCommon) ||
                other.isCommon == isCommon) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    japanese,
    english,
    nepali,
    romaji,
    jlpt,
    partsOfSpeech,
    writings,
    readings,
    tags,
    isCommon,
    createdAt,
  );

  /// Create a copy of Vocabulary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VocabularyImplCopyWith<_$VocabularyImpl> get copyWith =>
      __$$VocabularyImplCopyWithImpl<_$VocabularyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VocabularyImplToJson(this);
  }
}

abstract class _Vocabulary implements Vocabulary {
  const factory _Vocabulary({
    required final int id,
    required final String japanese,
    required final String english,
    required final String nepali,
    final String? romaji,
    final String? jlpt,
    final String? partsOfSpeech,
    final String? writings,
    final String? readings,
    final String? tags,
    final bool isCommon,
    required final DateTime createdAt,
  }) = _$VocabularyImpl;

  factory _Vocabulary.fromJson(Map<String, dynamic> json) =
      _$VocabularyImpl.fromJson;

  @override
  int get id;
  @override
  String get japanese;
  @override
  String get english;
  @override
  String get nepali;
  @override
  String? get romaji;
  @override
  String? get jlpt;
  @override
  String? get partsOfSpeech;
  @override
  String? get writings;
  @override
  String? get readings;
  @override
  String? get tags;
  @override
  bool get isCommon;
  @override
  DateTime get createdAt;

  /// Create a copy of Vocabulary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VocabularyImplCopyWith<_$VocabularyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
