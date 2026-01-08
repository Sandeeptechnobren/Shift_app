// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'general_analytics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GeneralAnalyticsModel {
  int get dailyGoal;
  int get bestDaySteps;
  int get bestWeekSteps;

  /// Create a copy of GeneralAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GeneralAnalyticsModelCopyWith<GeneralAnalyticsModel> get copyWith =>
      _$GeneralAnalyticsModelCopyWithImpl<GeneralAnalyticsModel>(
          this as GeneralAnalyticsModel, _$identity);

  /// Serializes this GeneralAnalyticsModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GeneralAnalyticsModel &&
            (identical(other.dailyGoal, dailyGoal) ||
                other.dailyGoal == dailyGoal) &&
            (identical(other.bestDaySteps, bestDaySteps) ||
                other.bestDaySteps == bestDaySteps) &&
            (identical(other.bestWeekSteps, bestWeekSteps) ||
                other.bestWeekSteps == bestWeekSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, dailyGoal, bestDaySteps, bestWeekSteps);

  @override
  String toString() {
    return 'GeneralAnalyticsModel(dailyGoal: $dailyGoal, bestDaySteps: $bestDaySteps, bestWeekSteps: $bestWeekSteps)';
  }
}

/// @nodoc
abstract mixin class $GeneralAnalyticsModelCopyWith<$Res> {
  factory $GeneralAnalyticsModelCopyWith(GeneralAnalyticsModel value,
          $Res Function(GeneralAnalyticsModel) _then) =
      _$GeneralAnalyticsModelCopyWithImpl;
  @useResult
  $Res call({int dailyGoal, int bestDaySteps, int bestWeekSteps});
}

/// @nodoc
class _$GeneralAnalyticsModelCopyWithImpl<$Res>
    implements $GeneralAnalyticsModelCopyWith<$Res> {
  _$GeneralAnalyticsModelCopyWithImpl(this._self, this._then);

  final GeneralAnalyticsModel _self;
  final $Res Function(GeneralAnalyticsModel) _then;

  /// Create a copy of GeneralAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailyGoal = null,
    Object? bestDaySteps = null,
    Object? bestWeekSteps = null,
  }) {
    return _then(_self.copyWith(
      dailyGoal: null == dailyGoal
          ? _self.dailyGoal
          : dailyGoal // ignore: cast_nullable_to_non_nullable
              as int,
      bestDaySteps: null == bestDaySteps
          ? _self.bestDaySteps
          : bestDaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      bestWeekSteps: null == bestWeekSteps
          ? _self.bestWeekSteps
          : bestWeekSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [GeneralAnalyticsModel].
extension GeneralAnalyticsModelPatterns on GeneralAnalyticsModel {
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
    TResult Function(_GeneralAnalyticsModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel() when $default != null:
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
    TResult Function(_GeneralAnalyticsModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel():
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
    TResult? Function(_GeneralAnalyticsModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel() when $default != null:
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
    TResult Function(int dailyGoal, int bestDaySteps, int bestWeekSteps)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel() when $default != null:
        return $default(
            _that.dailyGoal, _that.bestDaySteps, _that.bestWeekSteps);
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
    TResult Function(int dailyGoal, int bestDaySteps, int bestWeekSteps)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel():
        return $default(
            _that.dailyGoal, _that.bestDaySteps, _that.bestWeekSteps);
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
    TResult? Function(int dailyGoal, int bestDaySteps, int bestWeekSteps)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GeneralAnalyticsModel() when $default != null:
        return $default(
            _that.dailyGoal, _that.bestDaySteps, _that.bestWeekSteps);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GeneralAnalyticsModel extends GeneralAnalyticsModel {
  const _GeneralAnalyticsModel(
      {required this.dailyGoal,
      required this.bestDaySteps,
      required this.bestWeekSteps})
      : super._();
  factory _GeneralAnalyticsModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralAnalyticsModelFromJson(json);

  @override
  final int dailyGoal;
  @override
  final int bestDaySteps;
  @override
  final int bestWeekSteps;

  /// Create a copy of GeneralAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GeneralAnalyticsModelCopyWith<_GeneralAnalyticsModel> get copyWith =>
      __$GeneralAnalyticsModelCopyWithImpl<_GeneralAnalyticsModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GeneralAnalyticsModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GeneralAnalyticsModel &&
            (identical(other.dailyGoal, dailyGoal) ||
                other.dailyGoal == dailyGoal) &&
            (identical(other.bestDaySteps, bestDaySteps) ||
                other.bestDaySteps == bestDaySteps) &&
            (identical(other.bestWeekSteps, bestWeekSteps) ||
                other.bestWeekSteps == bestWeekSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, dailyGoal, bestDaySteps, bestWeekSteps);

  @override
  String toString() {
    return 'GeneralAnalyticsModel(dailyGoal: $dailyGoal, bestDaySteps: $bestDaySteps, bestWeekSteps: $bestWeekSteps)';
  }
}

/// @nodoc
abstract mixin class _$GeneralAnalyticsModelCopyWith<$Res>
    implements $GeneralAnalyticsModelCopyWith<$Res> {
  factory _$GeneralAnalyticsModelCopyWith(_GeneralAnalyticsModel value,
          $Res Function(_GeneralAnalyticsModel) _then) =
      __$GeneralAnalyticsModelCopyWithImpl;
  @override
  @useResult
  $Res call({int dailyGoal, int bestDaySteps, int bestWeekSteps});
}

/// @nodoc
class __$GeneralAnalyticsModelCopyWithImpl<$Res>
    implements _$GeneralAnalyticsModelCopyWith<$Res> {
  __$GeneralAnalyticsModelCopyWithImpl(this._self, this._then);

  final _GeneralAnalyticsModel _self;
  final $Res Function(_GeneralAnalyticsModel) _then;

  /// Create a copy of GeneralAnalyticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dailyGoal = null,
    Object? bestDaySteps = null,
    Object? bestWeekSteps = null,
  }) {
    return _then(_GeneralAnalyticsModel(
      dailyGoal: null == dailyGoal
          ? _self.dailyGoal
          : dailyGoal // ignore: cast_nullable_to_non_nullable
              as int,
      bestDaySteps: null == bestDaySteps
          ? _self.bestDaySteps
          : bestDaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      bestWeekSteps: null == bestWeekSteps
          ? _self.bestWeekSteps
          : bestWeekSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
