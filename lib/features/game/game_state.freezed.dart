// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'game_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GameState {
  MysteryCase get case_ => throw _privateConstructorUsedError;
  List<Clue> get clues => throw _privateConstructorUsedError;
  List<Suspect> get suspects => throw _privateConstructorUsedError;
  PlayerProgress get progress => throw _privateConstructorUsedError;
  GamePhase get phase => throw _privateConstructorUsedError;
  Clue? get selectedClue => throw _privateConstructorUsedError;
  Suspect? get selectedSuspect => throw _privateConstructorUsedError;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GameStateCopyWith<GameState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GameStateCopyWith<$Res> {
  factory $GameStateCopyWith(GameState value, $Res Function(GameState) then) =
      _$GameStateCopyWithImpl<$Res, GameState>;
  @useResult
  $Res call({
    MysteryCase case_,
    List<Clue> clues,
    List<Suspect> suspects,
    PlayerProgress progress,
    GamePhase phase,
    Clue? selectedClue,
    Suspect? selectedSuspect,
  });

  $MysteryCaseCopyWith<$Res> get case_;
  $PlayerProgressCopyWith<$Res> get progress;
  $ClueCopyWith<$Res>? get selectedClue;
  $SuspectCopyWith<$Res>? get selectedSuspect;
}

/// @nodoc
class _$GameStateCopyWithImpl<$Res, $Val extends GameState>
    implements $GameStateCopyWith<$Res> {
  _$GameStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? case_ = null,
    Object? clues = null,
    Object? suspects = null,
    Object? progress = null,
    Object? phase = null,
    Object? selectedClue = freezed,
    Object? selectedSuspect = freezed,
  }) {
    return _then(
      _value.copyWith(
            case_: null == case_
                ? _value.case_
                : case_ // ignore: cast_nullable_to_non_nullable
                      as MysteryCase,
            clues: null == clues
                ? _value.clues
                : clues // ignore: cast_nullable_to_non_nullable
                      as List<Clue>,
            suspects: null == suspects
                ? _value.suspects
                : suspects // ignore: cast_nullable_to_non_nullable
                      as List<Suspect>,
            progress: null == progress
                ? _value.progress
                : progress // ignore: cast_nullable_to_non_nullable
                      as PlayerProgress,
            phase: null == phase
                ? _value.phase
                : phase // ignore: cast_nullable_to_non_nullable
                      as GamePhase,
            selectedClue: freezed == selectedClue
                ? _value.selectedClue
                : selectedClue // ignore: cast_nullable_to_non_nullable
                      as Clue?,
            selectedSuspect: freezed == selectedSuspect
                ? _value.selectedSuspect
                : selectedSuspect // ignore: cast_nullable_to_non_nullable
                      as Suspect?,
          )
          as $Val,
    );
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MysteryCaseCopyWith<$Res> get case_ {
    return $MysteryCaseCopyWith<$Res>(_value.case_, (value) {
      return _then(_value.copyWith(case_: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PlayerProgressCopyWith<$Res> get progress {
    return $PlayerProgressCopyWith<$Res>(_value.progress, (value) {
      return _then(_value.copyWith(progress: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClueCopyWith<$Res>? get selectedClue {
    if (_value.selectedClue == null) {
      return null;
    }

    return $ClueCopyWith<$Res>(_value.selectedClue!, (value) {
      return _then(_value.copyWith(selectedClue: value) as $Val);
    });
  }

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SuspectCopyWith<$Res>? get selectedSuspect {
    if (_value.selectedSuspect == null) {
      return null;
    }

    return $SuspectCopyWith<$Res>(_value.selectedSuspect!, (value) {
      return _then(_value.copyWith(selectedSuspect: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GameStateImplCopyWith<$Res>
    implements $GameStateCopyWith<$Res> {
  factory _$$GameStateImplCopyWith(
    _$GameStateImpl value,
    $Res Function(_$GameStateImpl) then,
  ) = __$$GameStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    MysteryCase case_,
    List<Clue> clues,
    List<Suspect> suspects,
    PlayerProgress progress,
    GamePhase phase,
    Clue? selectedClue,
    Suspect? selectedSuspect,
  });

  @override
  $MysteryCaseCopyWith<$Res> get case_;
  @override
  $PlayerProgressCopyWith<$Res> get progress;
  @override
  $ClueCopyWith<$Res>? get selectedClue;
  @override
  $SuspectCopyWith<$Res>? get selectedSuspect;
}

/// @nodoc
class __$$GameStateImplCopyWithImpl<$Res>
    extends _$GameStateCopyWithImpl<$Res, _$GameStateImpl>
    implements _$$GameStateImplCopyWith<$Res> {
  __$$GameStateImplCopyWithImpl(
    _$GameStateImpl _value,
    $Res Function(_$GameStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? case_ = null,
    Object? clues = null,
    Object? suspects = null,
    Object? progress = null,
    Object? phase = null,
    Object? selectedClue = freezed,
    Object? selectedSuspect = freezed,
  }) {
    return _then(
      _$GameStateImpl(
        case_: null == case_
            ? _value.case_
            : case_ // ignore: cast_nullable_to_non_nullable
                  as MysteryCase,
        clues: null == clues
            ? _value._clues
            : clues // ignore: cast_nullable_to_non_nullable
                  as List<Clue>,
        suspects: null == suspects
            ? _value._suspects
            : suspects // ignore: cast_nullable_to_non_nullable
                  as List<Suspect>,
        progress: null == progress
            ? _value.progress
            : progress // ignore: cast_nullable_to_non_nullable
                  as PlayerProgress,
        phase: null == phase
            ? _value.phase
            : phase // ignore: cast_nullable_to_non_nullable
                  as GamePhase,
        selectedClue: freezed == selectedClue
            ? _value.selectedClue
            : selectedClue // ignore: cast_nullable_to_non_nullable
                  as Clue?,
        selectedSuspect: freezed == selectedSuspect
            ? _value.selectedSuspect
            : selectedSuspect // ignore: cast_nullable_to_non_nullable
                  as Suspect?,
      ),
    );
  }
}

/// @nodoc

class _$GameStateImpl extends _GameState {
  const _$GameStateImpl({
    required this.case_,
    required final List<Clue> clues,
    required final List<Suspect> suspects,
    required this.progress,
    this.phase = GamePhase.exploration,
    this.selectedClue,
    this.selectedSuspect,
  }) : _clues = clues,
       _suspects = suspects,
       super._();

  @override
  final MysteryCase case_;
  final List<Clue> _clues;
  @override
  List<Clue> get clues {
    if (_clues is EqualUnmodifiableListView) return _clues;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_clues);
  }

  final List<Suspect> _suspects;
  @override
  List<Suspect> get suspects {
    if (_suspects is EqualUnmodifiableListView) return _suspects;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_suspects);
  }

  @override
  final PlayerProgress progress;
  @override
  @JsonKey()
  final GamePhase phase;
  @override
  final Clue? selectedClue;
  @override
  final Suspect? selectedSuspect;

  @override
  String toString() {
    return 'GameState(case_: $case_, clues: $clues, suspects: $suspects, progress: $progress, phase: $phase, selectedClue: $selectedClue, selectedSuspect: $selectedSuspect)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GameStateImpl &&
            (identical(other.case_, case_) || other.case_ == case_) &&
            const DeepCollectionEquality().equals(other._clues, _clues) &&
            const DeepCollectionEquality().equals(other._suspects, _suspects) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            (identical(other.phase, phase) || other.phase == phase) &&
            (identical(other.selectedClue, selectedClue) ||
                other.selectedClue == selectedClue) &&
            (identical(other.selectedSuspect, selectedSuspect) ||
                other.selectedSuspect == selectedSuspect));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    case_,
    const DeepCollectionEquality().hash(_clues),
    const DeepCollectionEquality().hash(_suspects),
    progress,
    phase,
    selectedClue,
    selectedSuspect,
  );

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      __$$GameStateImplCopyWithImpl<_$GameStateImpl>(this, _$identity);
}

abstract class _GameState extends GameState {
  const factory _GameState({
    required final MysteryCase case_,
    required final List<Clue> clues,
    required final List<Suspect> suspects,
    required final PlayerProgress progress,
    final GamePhase phase,
    final Clue? selectedClue,
    final Suspect? selectedSuspect,
  }) = _$GameStateImpl;
  const _GameState._() : super._();

  @override
  MysteryCase get case_;
  @override
  List<Clue> get clues;
  @override
  List<Suspect> get suspects;
  @override
  PlayerProgress get progress;
  @override
  GamePhase get phase;
  @override
  Clue? get selectedClue;
  @override
  Suspect? get selectedSuspect;

  /// Create a copy of GameState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GameStateImplCopyWith<_$GameStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
