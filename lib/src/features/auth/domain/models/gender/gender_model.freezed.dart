// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gender_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GenderModel {
  String get id;
  String get gender;
  bool get status;

  /// Create a copy of GenderModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GenderModelCopyWith<GenderModel> get copyWith =>
      _$GenderModelCopyWithImpl<GenderModel>(this as GenderModel, _$identity);

  /// Serializes this GenderModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GenderModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, gender, status);

  @override
  String toString() {
    return 'GenderModel(id: $id, gender: $gender, status: $status)';
  }
}

/// @nodoc
abstract mixin class $GenderModelCopyWith<$Res> {
  factory $GenderModelCopyWith(
          GenderModel value, $Res Function(GenderModel) _then) =
      _$GenderModelCopyWithImpl;
  @useResult
  $Res call({String id, String gender, bool status});
}

/// @nodoc
class _$GenderModelCopyWithImpl<$Res> implements $GenderModelCopyWith<$Res> {
  _$GenderModelCopyWithImpl(this._self, this._then);

  final GenderModel _self;
  final $Res Function(GenderModel) _then;

  /// Create a copy of GenderModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? gender = null,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [GenderModel].
extension GenderModelPatterns on GenderModel {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_GenderModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GenderModel() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_GenderModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GenderModel():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_GenderModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GenderModel() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(String id, String gender, bool status)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GenderModel() when $default != null:
        return $default(_that.id, _that.gender, _that.status);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(String id, String gender, bool status) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GenderModel():
        return $default(_that.id, _that.gender, _that.status);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(String id, String gender, bool status)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GenderModel() when $default != null:
        return $default(_that.id, _that.gender, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GenderModel implements GenderModel {
  const _GenderModel(
      {required this.id, required this.gender, this.status = false});
  factory _GenderModel.fromJson(Map<String, dynamic> json) =>
      _$GenderModelFromJson(json);

  @override
  final String id;
  @override
  final String gender;
  @override
  @JsonKey()
  final bool status;

  /// Create a copy of GenderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GenderModelCopyWith<_GenderModel> get copyWith =>
      __$GenderModelCopyWithImpl<_GenderModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GenderModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GenderModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, gender, status);

  @override
  String toString() {
    return 'GenderModel(id: $id, gender: $gender, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$GenderModelCopyWith<$Res>
    implements $GenderModelCopyWith<$Res> {
  factory _$GenderModelCopyWith(
          _GenderModel value, $Res Function(_GenderModel) _then) =
      __$GenderModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String gender, bool status});
}

/// @nodoc
class __$GenderModelCopyWithImpl<$Res> implements _$GenderModelCopyWith<$Res> {
  __$GenderModelCopyWithImpl(this._self, this._then);

  final _GenderModel _self;
  final $Res Function(_GenderModel) _then;

  /// Create a copy of GenderModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? gender = null,
    Object? status = null,
  }) {
    return _then(_GenderModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
