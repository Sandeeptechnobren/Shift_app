// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'step_count_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StepCountModel {
  int get totalSteps;
  int get stepCount;
  DateTime get date;

  /// Create a copy of StepCountModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StepCountModelCopyWith<StepCountModel> get copyWith =>
      _$StepCountModelCopyWithImpl<StepCountModel>(
          this as StepCountModel, _$identity);

  /// Serializes this StepCountModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StepCountModel &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.stepCount, stepCount) ||
                other.stepCount == stepCount) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSteps, stepCount, date);

  @override
  String toString() {
    return 'StepCountModel(totalSteps: $totalSteps, stepCount: $stepCount, date: $date)';
  }
}

/// @nodoc
abstract mixin class $StepCountModelCopyWith<$Res> {
  factory $StepCountModelCopyWith(
          StepCountModel value, $Res Function(StepCountModel) _then) =
      _$StepCountModelCopyWithImpl;
  @useResult
  $Res call({int totalSteps, int stepCount, DateTime date});
}

/// @nodoc
class _$StepCountModelCopyWithImpl<$Res>
    implements $StepCountModelCopyWith<$Res> {
  _$StepCountModelCopyWithImpl(this._self, this._then);

  final StepCountModel _self;
  final $Res Function(StepCountModel) _then;

  /// Create a copy of StepCountModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSteps = null,
    Object? stepCount = null,
    Object? date = null,
  }) {
    return _then(_self.copyWith(
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      stepCount: null == stepCount
          ? _self.stepCount
          : stepCount // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [StepCountModel].
extension StepCountModelPatterns on StepCountModel {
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
    TResult Function(_StepCountModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StepCountModel() when $default != null:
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
    TResult Function(_StepCountModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StepCountModel():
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
    TResult? Function(_StepCountModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StepCountModel() when $default != null:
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
    TResult Function(int totalSteps, int stepCount, DateTime date)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _StepCountModel() when $default != null:
        return $default(_that.totalSteps, _that.stepCount, _that.date);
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
    TResult Function(int totalSteps, int stepCount, DateTime date) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StepCountModel():
        return $default(_that.totalSteps, _that.stepCount, _that.date);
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
    TResult? Function(int totalSteps, int stepCount, DateTime date)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _StepCountModel() when $default != null:
        return $default(_that.totalSteps, _that.stepCount, _that.date);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _StepCountModel extends StepCountModel {
  const _StepCountModel(
      {this.totalSteps = 0, this.stepCount = 0, required this.date})
      : super._();
  factory _StepCountModel.fromJson(Map<String, dynamic> json) =>
      _$StepCountModelFromJson(json);

  @override
  @JsonKey()
  final int totalSteps;
  @override
  @JsonKey()
  final int stepCount;
  @override
  final DateTime date;

  /// Create a copy of StepCountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StepCountModelCopyWith<_StepCountModel> get copyWith =>
      __$StepCountModelCopyWithImpl<_StepCountModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$StepCountModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StepCountModel &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.stepCount, stepCount) ||
                other.stepCount == stepCount) &&
            (identical(other.date, date) || other.date == date));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSteps, stepCount, date);

  @override
  String toString() {
    return 'StepCountModel(totalSteps: $totalSteps, stepCount: $stepCount, date: $date)';
  }
}

/// @nodoc
abstract mixin class _$StepCountModelCopyWith<$Res>
    implements $StepCountModelCopyWith<$Res> {
  factory _$StepCountModelCopyWith(
          _StepCountModel value, $Res Function(_StepCountModel) _then) =
      __$StepCountModelCopyWithImpl;
  @override
  @useResult
  $Res call({int totalSteps, int stepCount, DateTime date});
}

/// @nodoc
class __$StepCountModelCopyWithImpl<$Res>
    implements _$StepCountModelCopyWith<$Res> {
  __$StepCountModelCopyWithImpl(this._self, this._then);

  final _StepCountModel _self;
  final $Res Function(_StepCountModel) _then;

  /// Create a copy of StepCountModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalSteps = null,
    Object? stepCount = null,
    Object? date = null,
  }) {
    return _then(_StepCountModel(
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      stepCount: null == stepCount
          ? _self.stepCount
          : stepCount // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
