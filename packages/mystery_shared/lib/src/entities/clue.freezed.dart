// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'clue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Clue _$ClueFromJson(Map<String, dynamic> json) {
  return _Clue.fromJson(json);
}

/// @nodoc
mixin _$Clue {
  String get id => throw _privateConstructorUsedError;
  String get caseId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  ClueType get type => throw _privateConstructorUsedError;
  int get weight =>
      throw _privateConstructorUsedError; // relevância na acusação final (1-3)
  String? get imageAsset => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;

  /// Serializes this Clue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Clue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ClueCopyWith<Clue> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ClueCopyWith<$Res> {
  factory $ClueCopyWith(Clue value, $Res Function(Clue) then) =
      _$ClueCopyWithImpl<$Res, Clue>;
  @useResult
  $Res call(
      {String id,
      String caseId,
      String title,
      String description,
      ClueType type,
      int weight,
      String? imageAsset,
      String? locationId});
}

/// @nodoc
class _$ClueCopyWithImpl<$Res, $Val extends Clue>
    implements $ClueCopyWith<$Res> {
  _$ClueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Clue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? weight = null,
    Object? imageAsset = freezed,
    Object? locationId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      caseId: null == caseId
          ? _value.caseId
          : caseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ClueType,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      imageAsset: freezed == imageAsset
          ? _value.imageAsset
          : imageAsset // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ClueImplCopyWith<$Res> implements $ClueCopyWith<$Res> {
  factory _$$ClueImplCopyWith(
          _$ClueImpl value, $Res Function(_$ClueImpl) then) =
      __$$ClueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String caseId,
      String title,
      String description,
      ClueType type,
      int weight,
      String? imageAsset,
      String? locationId});
}

/// @nodoc
class __$$ClueImplCopyWithImpl<$Res>
    extends _$ClueCopyWithImpl<$Res, _$ClueImpl>
    implements _$$ClueImplCopyWith<$Res> {
  __$$ClueImplCopyWithImpl(_$ClueImpl _value, $Res Function(_$ClueImpl) _then)
      : super(_value, _then);

  /// Create a copy of Clue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? caseId = null,
    Object? title = null,
    Object? description = null,
    Object? type = null,
    Object? weight = null,
    Object? imageAsset = freezed,
    Object? locationId = freezed,
  }) {
    return _then(_$ClueImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      caseId: null == caseId
          ? _value.caseId
          : caseId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ClueType,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      imageAsset: freezed == imageAsset
          ? _value.imageAsset
          : imageAsset // ignore: cast_nullable_to_non_nullable
              as String?,
      locationId: freezed == locationId
          ? _value.locationId
          : locationId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ClueImpl implements _Clue {
  const _$ClueImpl(
      {required this.id,
      required this.caseId,
      required this.title,
      required this.description,
      required this.type,
      required this.weight,
      this.imageAsset,
      this.locationId});

  factory _$ClueImpl.fromJson(Map<String, dynamic> json) =>
      _$$ClueImplFromJson(json);

  @override
  final String id;
  @override
  final String caseId;
  @override
  final String title;
  @override
  final String description;
  @override
  final ClueType type;
  @override
  final int weight;
// relevância na acusação final (1-3)
  @override
  final String? imageAsset;
  @override
  final String? locationId;

  @override
  String toString() {
    return 'Clue(id: $id, caseId: $caseId, title: $title, description: $description, type: $type, weight: $weight, imageAsset: $imageAsset, locationId: $locationId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ClueImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.caseId, caseId) || other.caseId == caseId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.imageAsset, imageAsset) ||
                other.imageAsset == imageAsset) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, caseId, title, description,
      type, weight, imageAsset, locationId);

  /// Create a copy of Clue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ClueImplCopyWith<_$ClueImpl> get copyWith =>
      __$$ClueImplCopyWithImpl<_$ClueImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ClueImplToJson(
      this,
    );
  }
}

abstract class _Clue implements Clue {
  const factory _Clue(
      {required final String id,
      required final String caseId,
      required final String title,
      required final String description,
      required final ClueType type,
      required final int weight,
      final String? imageAsset,
      final String? locationId}) = _$ClueImpl;

  factory _Clue.fromJson(Map<String, dynamic> json) = _$ClueImpl.fromJson;

  @override
  String get id;
  @override
  String get caseId;
  @override
  String get title;
  @override
  String get description;
  @override
  ClueType get type;
  @override
  int get weight; // relevância na acusação final (1-3)
  @override
  String? get imageAsset;
  @override
  String? get locationId;

  /// Create a copy of Clue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ClueImplCopyWith<_$ClueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
