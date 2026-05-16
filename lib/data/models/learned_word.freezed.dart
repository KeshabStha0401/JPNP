// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learned_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LearnedWord _$LearnedWordFromJson(Map<String, dynamic> json) {
  return _LearnedWord.fromJson(json);
}

/// @nodoc
mixin _$LearnedWord {
  int get id => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  int get vocabularyId => throw _privateConstructorUsedError;
  DateTime get learnedDate => throw _privateConstructorUsedError;
  int get reviewCount => throw _privateConstructorUsedError;
  DateTime? get lastReviewed => throw _privateConstructorUsedError;
  DateTime? get nextReview => throw _privateConstructorUsedError;
  String get difficulty => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool get isBookmarked => throw _privateConstructorUsedError;
  DateTime get syncedAt => throw _privateConstructorUsedError;

  /// Serializes this LearnedWord to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LearnedWord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LearnedWordCopyWith<LearnedWord> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LearnedWordCopyWith<$Res> {
  factory $LearnedWordCopyWith(
    LearnedWord value,
    $Res Function(LearnedWord) then,
  ) = _$LearnedWordCopyWithImpl<$Res, LearnedWord>;
  @useResult
  $Res call({
    int id,
    String? userId,
    int vocabularyId,
    DateTime learnedDate,
    int reviewCount,
    DateTime? lastReviewed,
    DateTime? nextReview,
    String difficulty,
    String? notes,
    bool isBookmarked,
    DateTime syncedAt,
  });
}

/// @nodoc
class _$LearnedWordCopyWithImpl<$Res, $Val extends LearnedWord>
    implements $LearnedWordCopyWith<$Res> {
  _$LearnedWordCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LearnedWord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? vocabularyId = null,
    Object? learnedDate = null,
    Object? reviewCount = null,
    Object? lastReviewed = freezed,
    Object? nextReview = freezed,
    Object? difficulty = null,
    Object? notes = freezed,
    Object? isBookmarked = null,
    Object? syncedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            vocabularyId: null == vocabularyId
                ? _value.vocabularyId
                : vocabularyId // ignore: cast_nullable_to_non_nullable
                      as int,
            learnedDate: null == learnedDate
                ? _value.learnedDate
                : learnedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            reviewCount: null == reviewCount
                ? _value.reviewCount
                : reviewCount // ignore: cast_nullable_to_non_nullable
                      as int,
            lastReviewed: freezed == lastReviewed
                ? _value.lastReviewed
                : lastReviewed // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            nextReview: freezed == nextReview
                ? _value.nextReview
                : nextReview // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            difficulty: null == difficulty
                ? _value.difficulty
                : difficulty // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            isBookmarked: null == isBookmarked
                ? _value.isBookmarked
                : isBookmarked // ignore: cast_nullable_to_non_nullable
                      as bool,
            syncedAt: null == syncedAt
                ? _value.syncedAt
                : syncedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LearnedWordImplCopyWith<$Res>
    implements $LearnedWordCopyWith<$Res> {
  factory _$$LearnedWordImplCopyWith(
    _$LearnedWordImpl value,
    $Res Function(_$LearnedWordImpl) then,
  ) = __$$LearnedWordImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String? userId,
    int vocabularyId,
    DateTime learnedDate,
    int reviewCount,
    DateTime? lastReviewed,
    DateTime? nextReview,
    String difficulty,
    String? notes,
    bool isBookmarked,
    DateTime syncedAt,
  });
}

/// @nodoc
class __$$LearnedWordImplCopyWithImpl<$Res>
    extends _$LearnedWordCopyWithImpl<$Res, _$LearnedWordImpl>
    implements _$$LearnedWordImplCopyWith<$Res> {
  __$$LearnedWordImplCopyWithImpl(
    _$LearnedWordImpl _value,
    $Res Function(_$LearnedWordImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LearnedWord
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? vocabularyId = null,
    Object? learnedDate = null,
    Object? reviewCount = null,
    Object? lastReviewed = freezed,
    Object? nextReview = freezed,
    Object? difficulty = null,
    Object? notes = freezed,
    Object? isBookmarked = null,
    Object? syncedAt = null,
  }) {
    return _then(
      _$LearnedWordImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        vocabularyId: null == vocabularyId
            ? _value.vocabularyId
            : vocabularyId // ignore: cast_nullable_to_non_nullable
                  as int,
        learnedDate: null == learnedDate
            ? _value.learnedDate
            : learnedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        reviewCount: null == reviewCount
            ? _value.reviewCount
            : reviewCount // ignore: cast_nullable_to_non_nullable
                  as int,
        lastReviewed: freezed == lastReviewed
            ? _value.lastReviewed
            : lastReviewed // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        nextReview: freezed == nextReview
            ? _value.nextReview
            : nextReview // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        difficulty: null == difficulty
            ? _value.difficulty
            : difficulty // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isBookmarked: null == isBookmarked
            ? _value.isBookmarked
            : isBookmarked // ignore: cast_nullable_to_non_nullable
                  as bool,
        syncedAt: null == syncedAt
            ? _value.syncedAt
            : syncedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LearnedWordImpl implements _LearnedWord {
  const _$LearnedWordImpl({
    required this.id,
    this.userId,
    required this.vocabularyId,
    required this.learnedDate,
    this.reviewCount = 0,
    this.lastReviewed,
    this.nextReview,
    this.difficulty = 'medium',
    this.notes,
    this.isBookmarked = false,
    required this.syncedAt,
  });

  factory _$LearnedWordImpl.fromJson(Map<String, dynamic> json) =>
      _$$LearnedWordImplFromJson(json);

  @override
  final int id;
  @override
  final String? userId;
  @override
  final int vocabularyId;
  @override
  final DateTime learnedDate;
  @override
  @JsonKey()
  final int reviewCount;
  @override
  final DateTime? lastReviewed;
  @override
  final DateTime? nextReview;
  @override
  @JsonKey()
  final String difficulty;
  @override
  final String? notes;
  @override
  @JsonKey()
  final bool isBookmarked;
  @override
  final DateTime syncedAt;

  @override
  String toString() {
    return 'LearnedWord(id: $id, userId: $userId, vocabularyId: $vocabularyId, learnedDate: $learnedDate, reviewCount: $reviewCount, lastReviewed: $lastReviewed, nextReview: $nextReview, difficulty: $difficulty, notes: $notes, isBookmarked: $isBookmarked, syncedAt: $syncedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LearnedWordImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.vocabularyId, vocabularyId) ||
                other.vocabularyId == vocabularyId) &&
            (identical(other.learnedDate, learnedDate) ||
                other.learnedDate == learnedDate) &&
            (identical(other.reviewCount, reviewCount) ||
                other.reviewCount == reviewCount) &&
            (identical(other.lastReviewed, lastReviewed) ||
                other.lastReviewed == lastReviewed) &&
            (identical(other.nextReview, nextReview) ||
                other.nextReview == nextReview) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isBookmarked, isBookmarked) ||
                other.isBookmarked == isBookmarked) &&
            (identical(other.syncedAt, syncedAt) ||
                other.syncedAt == syncedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    vocabularyId,
    learnedDate,
    reviewCount,
    lastReviewed,
    nextReview,
    difficulty,
    notes,
    isBookmarked,
    syncedAt,
  );

  /// Create a copy of LearnedWord
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LearnedWordImplCopyWith<_$LearnedWordImpl> get copyWith =>
      __$$LearnedWordImplCopyWithImpl<_$LearnedWordImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LearnedWordImplToJson(this);
  }
}

abstract class _LearnedWord implements LearnedWord {
  const factory _LearnedWord({
    required final int id,
    final String? userId,
    required final int vocabularyId,
    required final DateTime learnedDate,
    final int reviewCount,
    final DateTime? lastReviewed,
    final DateTime? nextReview,
    final String difficulty,
    final String? notes,
    final bool isBookmarked,
    required final DateTime syncedAt,
  }) = _$LearnedWordImpl;

  factory _LearnedWord.fromJson(Map<String, dynamic> json) =
      _$LearnedWordImpl.fromJson;

  @override
  int get id;
  @override
  String? get userId;
  @override
  int get vocabularyId;
  @override
  DateTime get learnedDate;
  @override
  int get reviewCount;
  @override
  DateTime? get lastReviewed;
  @override
  DateTime? get nextReview;
  @override
  String get difficulty;
  @override
  String? get notes;
  @override
  bool get isBookmarked;
  @override
  DateTime get syncedAt;

  /// Create a copy of LearnedWord
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LearnedWordImplCopyWith<_$LearnedWordImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
