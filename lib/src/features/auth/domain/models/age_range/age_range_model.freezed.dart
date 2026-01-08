// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'age_range_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AgeRangeModel {
  String get id;
  String get group;
  bool get status;

  /// Create a copy of AgeRangeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AgeRangeModelCopyWith<AgeRangeModel> get copyWith =>
      _$AgeRangeModelCopyWithImpl<AgeRangeModel>(
          this as AgeRangeModel, _$identity);

  /// Serializes this AgeRangeModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AgeRangeModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, group, status);

  @override
  String toString() {
    return 'AgeRangeModel(id: $id, group: $group, status: $status)';
  }
}

/// @nodoc
abstract mixin class $AgeRangeModelCopyWith<$Res> {
  factory $AgeRangeModelCopyWith(
          AgeRangeModel value, $Res Function(AgeRangeModel) _then) =
      _$AgeRangeModelCopyWithImpl;
  @useResult
  $Res call({String id, String group, bool status});
}

/// @nodoc
class _$AgeRangeModelCopyWithImpl<$Res>
    implements $AgeRangeModelCopyWith<$Res> {
  _$AgeRangeModelCopyWithImpl(this._self, this._then);

  final AgeRangeModel _self;
  final $Res Function(AgeRangeModel) _then;

  /// Create a copy of AgeRangeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? group = null,
    Object? status = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      group: null == group
          ? _self.group
          : group // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [AgeRangeModel].
extension AgeRangeModelPatterns on AgeRangeModel {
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
    TResult Function(_AgeRangeModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel() when $default != null:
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
    TResult Function(_AgeRangeModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel():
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
    TResult? Function(_AgeRangeModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel() when $default != null:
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
    TResult Function(String id, String group, bool status)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel() when $default != null:
        return $default(_that.id, _that.group, _that.status);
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
    TResult Function(String id, String group, bool status) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel():
        return $default(_that.id, _that.group, _that.status);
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
    TResult? Function(String id, String group, bool status)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AgeRangeModel() when $default != null:
        return $default(_that.id, _that.group, _that.status);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AgeRangeModel implements AgeRangeModel {
  const _AgeRangeModel(
      {required this.id, required this.group, this.status = false});
  factory _AgeRangeModel.fromJson(Map<String, dynamic> json) =>
      _$AgeRangeModelFromJson(json);

  @override
  final String id;
  @override
  final String group;
  @override
  @JsonKey()
  final bool status;

  /// Create a copy of AgeRangeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AgeRangeModelCopyWith<_AgeRangeModel> get copyWith =>
      __$AgeRangeModelCopyWithImpl<_AgeRangeModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AgeRangeModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AgeRangeModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.group, group) || other.group == group) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, group, status);

  @override
  String toString() {
    return 'AgeRangeModel(id: $id, group: $group, status: $status)';
  }
}

/// @nodoc
abstract mixin class _$AgeRangeModelCopyWith<$Res>
    implements $AgeRangeModelCopyWith<$Res> {
  factory _$AgeRangeModelCopyWith(
          _AgeRangeModel value, $Res Function(_AgeRangeModel) _then) =
      __$AgeRangeModelCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String group, bool status});
}

/// @nodoc
class __$AgeRangeModelCopyWithImpl<$Res>
    implements _$AgeRangeModelCopyWith<$Res> {
  __$AgeRangeModelCopyWithImpl(this._self, this._then);

  final _AgeRangeModel _self;
  final $Res Function(_AgeRangeModel) _then;

  /// Create a copy of AgeRangeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? group = null,
    Object? status = null,
  }) {
    return _then(_AgeRangeModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      group: null == group
          ? _self.group
          : group // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
