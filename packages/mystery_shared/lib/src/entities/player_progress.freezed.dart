// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlayerProgress _$PlayerProgressFromJson(Map<String, dynamic> json) {
  return _PlayerProgress.fromJson(json);
}

/// @nodoc
mixin _$PlayerProgress {
  String get playerId => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  CaseProgress get progress => throw _privateConstructorUsedError;
  List<String> get unlockedClueIds => throw _privateConstructorUsedError;
  List<String> get interrogatedSuspectIds => throw _privateConstructorUsedError;
  int get accusationAttempts => throw _privateConstructorUsedError;
  int get hintsUsed => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;

  /// Serializes this PlayerProgress to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlayerProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlayerProgressCopyWith<PlayerProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlayerProgressCopyWith<$Res> {
  factory $PlayerProgressCopyWith(
          PlayerProgress value, $Res Function(PlayerProgress) then) =
      _$PlayerProgressCopyWithImpl<$Res, PlayerProgress>;
  @useResult
  $Res call(
      {String playerId,
      String caseId,
      CaseProgress progress,
      List<String> unlockedClueIds,
      List<String> interrogatedSuspectIds,
      int accusationAttempts,
      int hintsUsed,
      int score,
      DateTime? startedAt,
      DateTime? completedAt});
}

/// @nodoc
class _$PlayerProgressCopyWithImpl<$Res, $Val extends PlayerProgress>
    implements $PlayerProgressCopyWith<$Res> {
  _$PlayerProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlayerProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerId = null,
    Object? caseId = null,
    Object? progress = null,
    Object? unlockedClueIds = null,
    Object? interrogatedSuspectIds = null,
    Object? accusationAttempts = null,
    Object? hintsUsed = null,
    Object? score = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_value.copyWith(
      playerId: null == playerId
          ? _value.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as String,
      caseId: null == caseId
          ? _value.caseId
          : caseId // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as CaseProgress,
      unlockedClueIds: null == unlockedClueIds
          ? _value.unlockedClueIds
          : unlockedClueIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      interrogatedSuspectIds: null == interrogatedSuspectIds
          ? _value.interrogatedSuspectIds
          : interrogatedSuspectIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      accusationAttempts: null == accusationAttempts
          ? _value.accusationAttempts
          : accusationAttempts // ignore: cast_nullable_to_non_nullable
              as int,
      hintsUsed: null == hintsUsed
          ? _value.hintsUsed
          : hintsUsed // ignore: cast_nullable_to_non_nullable
              as int,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlayerProgressImplCopyWith<$Res>
    implements $PlayerProgressCopyWith<$Res> {
  factory _$$PlayerProgressImplCopyWith(_$PlayerProgressImpl value,
          $Res Function(_$PlayerProgressImpl) then) =
      __$$PlayerProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String playerId,
      String caseId,
      CaseProgress progress,
      List<String> unlockedClueIds,
      List<String> interrogatedSuspectIds,
      int accusationAttempts,
      int hintsUsed,
      int score,
      DateTime? startedAt,
      DateTime? completedAt});
}

/// @nodoc
class __$$PlayerProgressImplCopyWithImpl<$Res>
    extends _$PlayerProgressCopyWithImpl<$Res, _$PlayerProgressImpl>
    implements _$$PlayerProgressImplCopyWith<$Res> {
  __$$PlayerProgressImplCopyWithImpl(
      _$PlayerProgressImpl _value, $Res Function(_$PlayerProgressImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlayerProgress
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? playerId = null,
    Object? caseId = null,
    Object? progress = null,
    Object? unlockedClueIds = null,
    Object? interrogatedSuspectIds = null,
    Object? accusationAttempts = null,
    Object? hintsUsed = null,
    Object? score = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
  }) {
    return _then(_$PlayerProgressImpl(
      playerId: null == playerId
          ? _value.playerId
          : playerId // ignore: cast_nullable_to_non_nullable
              as String,
      caseId: null == caseId
          ? _value.caseId
          : caseId // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as CaseProgress,
      unlockedClueIds: null == unlockedClueIds
          ? _value._unlockedClueIds
          : unlockedClueIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      interrogatedSuspectIds: null == interrogatedSuspectIds
          ? _value._interrogatedSuspectIds
          : interrogatedSuspectIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      accusationAttempts: null == accusationAttempts
          ? _value.accusationAttempts
          : accusationAttempts // ignore: cast_nullable_to_non_nullable
              as int,
      hintsUsed: null == hintsUsed
          ? _value.hintsUsed
          : hintsUsed // ignore: cast_nullable_to_non_nullable
              as int,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlayerProgressImpl implements _PlayerProgress {
  const _$PlayerProgressImpl(
      {required this.playerId,
      required this.caseId,
      this.progress = CaseProgress.notStarted,
      final List<String> unlockedClueIds = const [],
      final List<String> interrogatedSuspectIds = const [],
      this.accusationAttempts = 0,
      this.hintsUsed = 0,
      this.score = 0,
      this.startedAt,
      this.completedAt})
      : _unlockedClueIds = unlockedClueIds,
        _interrogatedSuspectIds = interrogatedSuspectIds;

  factory _$PlayerProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlayerProgressImplFromJson(json);

  @override
  final String playerId;
  @override
  final String caseId;
  @override
  @JsonKey()
  final CaseProgress progress;
  final List<String> _unlockedClueIds;
  @override
  @JsonKey()
  List<String> get unlockedClueIds {
    if (_unlockedClueIds is EqualUnmodifiableListView) return _unlockedClueIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unlockedClueIds);
  }

  final List<String> _interrogatedSuspectIds;
  @override
  @JsonKey()
  List<String> get interrogatedSuspectIds {
    if (_interrogatedSuspectIds is EqualUnmodifiableListView)
      return _interrogatedSuspectIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_interrogatedSuspectIds);
  }

  @override
  @JsonKey()
  final int accusationAttempts;
  @override
  @JsonKey()
  final int hintsUsed;
  @override
  @JsonKey()
  final int score;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;

  @override
  String toString() {
    return 'PlayerProgress(playerId: $playerId, caseId: $caseId, progress: $progress, unlockedClueIds: $unlockedClueIds, interrogatedSuspectIds: $interrogatedSuspectIds, accusationAttempts: $accusationAttempts, hintsUsed: $hintsUsed, score: $score, startedAt: $startedAt, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlayerProgressImpl &&
            (identical(other.playerId, playerId) ||
                other.playerId == playerId) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            const DeepCollectionEquality()
                .equals(other._unlockedClueIds, _unlockedClueIds) &&
            const DeepCollectionEquality().equals(
                other._interrogatedSuspectIds, _interrogatedSuspectIds) &&
            (identical(other.accusationAttempts, accusationAttempts) ||
                other.accusationAttempts == accusationAttempts) &&
            (identical(other.hintsUsed, hintsUsed) ||
                other.hintsUsed == hintsUsed) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      playerId,
      caseId,
      progress,
      const DeepCollectionEquality().hash(_unlockedClueIds),
      const DeepCollectionEquality().hash(_interrogatedSuspectIds),
      accusationAttempts,
      hintsUsed,
      score,
      startedAt,
      completedAt);

  /// Create a copy of PlayerProgress
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlayerProgressImplCopyWith<_$PlayerProgressImpl> get copyWith =>
      __$$PlayerProgressImplCopyWithImpl<_$PlayerProgressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlayerProgressImplToJson(
      this,
    );
  }
}

abstract class _PlayerProgress implements PlayerProgress {
  const factory _PlayerProgress(
      {required final String playerId,
      required final String caseId,
      final CaseProgress progress,
      final List<String> unlockedClueIds,
      final List<String> interrogatedSuspectIds,
      final int accusationAttempts,
      final int hintsUsed,
      final int score,
      final DateTime? startedAt,
      final DateTime? completedAt}) = _$PlayerProgressImpl;

  factory _PlayerProgress.fromJson(Map<String, dynamic> json) =
      _$PlayerProgressImpl.fromJson;

  @override
  String get playerId;
  @override
  String get caseId;
  @override
  CaseProgress get progress;
  @override
  List<String> get unlockedClueIds;
  @override
  List<String> get interrogatedSuspectIds;
  @override
  int get accusationAttempts;
  @override
  int get hintsUsed;
  @override
  int get score;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;

  /// Create a copy of PlayerProgress
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlayerProgressImplCopyWith<_$PlayerProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
