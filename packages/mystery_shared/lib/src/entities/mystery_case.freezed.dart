// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mystery_case.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MysteryCase _$MysteryCaseFromJson(Map<String, dynamic> json) {
  return _MysteryCase.fromJson(json);
}

/// @nodoc
mixin _$MysteryCase {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get synopsis => throw _privateConstructorUsedError;
  CaseDifficulty get difficulty => throw _privateConstructorUsedError;
  int get estimatedMinutes => throw _privateConstructorUsedError;
  String get coverAsset => throw _privateConstructorUsedError;
  String get sceneAsset => throw _privateConstructorUsedError;
  CaseStatus get status => throw _privateConstructorUsedError;
  ReviewStatus get reviewStatus => throw _privateConstructorUsedError;
  bool get isFree => throw _privateConstructorUsedError;
  String? get prerequisiteCaseId => throw _privateConstructorUsedError;
  String? get reviewNote => throw _privateConstructorUsedError;

  /// Serializes this MysteryCase to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MysteryCase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MysteryCaseCopyWith<MysteryCase> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MysteryCaseCopyWith<$Res> {
  factory $MysteryCaseCopyWith(
          MysteryCase value, $Res Function(MysteryCase) then) =
      _$MysteryCaseCopyWithImpl<$Res, MysteryCase>;
  @useResult
  $Res call(
      {String id,
      String title,
      String synopsis,
      CaseDifficulty difficulty,
      int estimatedMinutes,
      String coverAsset,
      String sceneAsset,
      CaseStatus status,
      ReviewStatus reviewStatus,
      bool isFree,
      String? prerequisiteCaseId,
      String? reviewNote});
}

/// @nodoc
class _$MysteryCaseCopyWithImpl<$Res, $Val extends MysteryCase>
    implements $MysteryCaseCopyWith<$Res> {
  _$MysteryCaseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MysteryCase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? synopsis = null,
    Object? difficulty = null,
    Object? estimatedMinutes = null,
    Object? coverAsset = null,
    Object? sceneAsset = null,
    Object? status = null,
    Object? reviewStatus = null,
    Object? isFree = null,
    Object? prerequisiteCaseId = freezed,
    Object? reviewNote = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      synopsis: null == synopsis
          ? _value.synopsis
          : synopsis // ignore: cast_nullable_to_non_nullable
              as String,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as CaseDifficulty,
      estimatedMinutes: null == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      coverAsset: null == coverAsset
          ? _value.coverAsset
          : coverAsset // ignore: cast_nullable_to_non_nullable
              as String,
      sceneAsset: null == sceneAsset
          ? _value.sceneAsset
          : sceneAsset // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CaseStatus,
      reviewStatus: null == reviewStatus
          ? _value.reviewStatus
          : reviewStatus // ignore: cast_nullable_to_non_nullable
              as ReviewStatus,
      isFree: null == isFree
          ? _value.isFree
          : isFree // ignore: cast_nullable_to_non_nullable
              as bool,
      prerequisiteCaseId: freezed == prerequisiteCaseId
          ? _value.prerequisiteCaseId
          : prerequisiteCaseId // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewNote: freezed == reviewNote
          ? _value.reviewNote
          : reviewNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MysteryCaseImplCopyWith<$Res>
    implements $MysteryCaseCopyWith<$Res> {
  factory _$$MysteryCaseImplCopyWith(
          _$MysteryCaseImpl value, $Res Function(_$MysteryCaseImpl) then) =
      __$$MysteryCaseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String synopsis,
      CaseDifficulty difficulty,
      int estimatedMinutes,
      String coverAsset,
      String sceneAsset,
      CaseStatus status,
      ReviewStatus reviewStatus,
      bool isFree,
      String? prerequisiteCaseId,
      String? reviewNote});
}

/// @nodoc
class __$$MysteryCaseImplCopyWithImpl<$Res>
    extends _$MysteryCaseCopyWithImpl<$Res, _$MysteryCaseImpl>
    implements _$$MysteryCaseImplCopyWith<$Res> {
  __$$MysteryCaseImplCopyWithImpl(
      _$MysteryCaseImpl _value, $Res Function(_$MysteryCaseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MysteryCase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? synopsis = null,
    Object? difficulty = null,
    Object? estimatedMinutes = null,
    Object? coverAsset = null,
    Object? sceneAsset = null,
    Object? status = null,
    Object? reviewStatus = null,
    Object? isFree = null,
    Object? prerequisiteCaseId = freezed,
    Object? reviewNote = freezed,
  }) {
    return _then(_$MysteryCaseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      synopsis: null == synopsis
          ? _value.synopsis
          : synopsis // ignore: cast_nullable_to_non_nullable
              as String,
      difficulty: null == difficulty
          ? _value.difficulty
          : difficulty // ignore: cast_nullable_to_non_nullable
              as CaseDifficulty,
      estimatedMinutes: null == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      coverAsset: null == coverAsset
          ? _value.coverAsset
          : coverAsset // ignore: cast_nullable_to_non_nullable
              as String,
      sceneAsset: null == sceneAsset
          ? _value.sceneAsset
          : sceneAsset // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as CaseStatus,
      reviewStatus: null == reviewStatus
          ? _value.reviewStatus
          : reviewStatus // ignore: cast_nullable_to_non_nullable
              as ReviewStatus,
      isFree: null == isFree
          ? _value.isFree
          : isFree // ignore: cast_nullable_to_non_nullable
              as bool,
      prerequisiteCaseId: freezed == prerequisiteCaseId
          ? _value.prerequisiteCaseId
          : prerequisiteCaseId // ignore: cast_nullable_to_non_nullable
              as String?,
      reviewNote: freezed == reviewNote
          ? _value.reviewNote
          : reviewNote // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MysteryCaseImpl implements _MysteryCase {
  const _$MysteryCaseImpl(
      {required this.id,
      required this.title,
      required this.synopsis,
      required this.difficulty,
      required this.estimatedMinutes,
      required this.coverAsset,
      required this.sceneAsset,
      this.status = CaseStatus.locked,
      this.reviewStatus = ReviewStatus.pendingReview,
      this.isFree = false,
      this.prerequisiteCaseId,
      this.reviewNote});

  factory _$MysteryCaseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MysteryCaseImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String synopsis;
  @override
  final CaseDifficulty difficulty;
  @override
  final int estimatedMinutes;
  @override
  final String coverAsset;
  @override
  final String sceneAsset;
  @override
  @JsonKey()
  final CaseStatus status;
  @override
  @JsonKey()
  final ReviewStatus reviewStatus;
  @override
  @JsonKey()
  final bool isFree;
  @override
  final String? prerequisiteCaseId;
  @override
  final String? reviewNote;

  @override
  String toString() {
    return 'MysteryCase(id: $id, title: $title, synopsis: $synopsis, difficulty: $difficulty, estimatedMinutes: $estimatedMinutes, coverAsset: $coverAsset, sceneAsset: $sceneAsset, status: $status, reviewStatus: $reviewStatus, isFree: $isFree, prerequisiteCaseId: $prerequisiteCaseId, reviewNote: $reviewNote)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MysteryCaseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.synopsis, synopsis) ||
                other.synopsis == synopsis) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.coverAsset, coverAsset) ||
                other.coverAsset == coverAsset) &&
            (identical(other.sceneAsset, sceneAsset) ||
                other.sceneAsset == sceneAsset) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reviewStatus, reviewStatus) ||
                other.reviewStatus == reviewStatus) &&
            (identical(other.isFree, isFree) || other.isFree == isFree) &&
            (identical(other.prerequisiteCaseId, prerequisiteCaseId) ||
                other.prerequisiteCaseId == prerequisiteCaseId) &&
            (identical(other.reviewNote, reviewNote) ||
                other.reviewNote == reviewNote));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      synopsis,
      difficulty,
      estimatedMinutes,
      coverAsset,
      sceneAsset,
      status,
      reviewStatus,
      isFree,
      prerequisiteCaseId,
      reviewNote);

  /// Create a copy of MysteryCase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MysteryCaseImplCopyWith<_$MysteryCaseImpl> get copyWith =>
      __$$MysteryCaseImplCopyWithImpl<_$MysteryCaseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MysteryCaseImplToJson(
      this,
    );
  }
}

abstract class _MysteryCase implements MysteryCase {
  const factory _MysteryCase(
      {required final String id,
      required final String title,
      required final String synopsis,
      required final CaseDifficulty difficulty,
      required final int estimatedMinutes,
      required final String coverAsset,
      required final String sceneAsset,
      final CaseStatus status,
      final ReviewStatus reviewStatus,
      final bool isFree,
      final String? prerequisiteCaseId,
      final String? reviewNote}) = _$MysteryCaseImpl;

  factory _MysteryCase.fromJson(Map<String, dynamic> json) =
      _$MysteryCaseImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get synopsis;
  @override
  CaseDifficulty get difficulty;
  @override
  int get estimatedMinutes;
  @override
  String get coverAsset;
  @override
  String get sceneAsset;
  @override
  CaseStatus get status;
  @override
  ReviewStatus get reviewStatus;
  @override
  bool get isFree;
  @override
  String? get prerequisiteCaseId;
  @override
  String? get reviewNote;

  /// Create a copy of MysteryCase
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MysteryCaseImplCopyWith<_$MysteryCaseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
