// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'goal_statistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GoalStatisticsModel {
  GeneralAnalyticsModel get generalAnalytics;
  List get monthlyAnalytics;
  bool get loaded;

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GoalStatisticsModelCopyWith<GoalStatisticsModel> get copyWith =>
      _$GoalStatisticsModelCopyWithImpl<GoalStatisticsModel>(
          this as GoalStatisticsModel, _$identity);

  /// Serializes this GoalStatisticsModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GoalStatisticsModel &&
            (identical(other.generalAnalytics, generalAnalytics) ||
                other.generalAnalytics == generalAnalytics) &&
            const DeepCollectionEquality()
                .equals(other.monthlyAnalytics, monthlyAnalytics) &&
            (identical(other.loaded, loaded) || other.loaded == loaded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, generalAnalytics,
      const DeepCollectionEquality().hash(monthlyAnalytics), loaded);

  @override
  String toString() {
    return 'GoalStatisticsModel(generalAnalytics: $generalAnalytics, monthlyAnalytics: $monthlyAnalytics, loaded: $loaded)';
  }
}

/// @nodoc
abstract mixin class $GoalStatisticsModelCopyWith<$Res> {
  factory $GoalStatisticsModelCopyWith(
          GoalStatisticsModel value, $Res Function(GoalStatisticsModel) _then) =
      _$GoalStatisticsModelCopyWithImpl;
  @useResult
  $Res call(
      {GeneralAnalyticsModel generalAnalytics,
      List monthlyAnalytics,
      bool loaded});

  $GeneralAnalyticsModelCopyWith<$Res> get generalAnalytics;
}

/// @nodoc
class _$GoalStatisticsModelCopyWithImpl<$Res>
    implements $GoalStatisticsModelCopyWith<$Res> {
  _$GoalStatisticsModelCopyWithImpl(this._self, this._then);

  final GoalStatisticsModel _self;
  final $Res Function(GoalStatisticsModel) _then;

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? generalAnalytics = null,
    Object? monthlyAnalytics = null,
    Object? loaded = null,
  }) {
    return _then(_self.copyWith(
      generalAnalytics: null == generalAnalytics
          ? _self.generalAnalytics
          : generalAnalytics // ignore: cast_nullable_to_non_nullable
              as GeneralAnalyticsModel,
      monthlyAnalytics: null == monthlyAnalytics
          ? _self.monthlyAnalytics
          : monthlyAnalytics // ignore: cast_nullable_to_non_nullable
              as List,
      loaded: null == loaded
          ? _self.loaded
          : loaded // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GeneralAnalyticsModelCopyWith<$Res> get generalAnalytics {
    return $GeneralAnalyticsModelCopyWith<$Res>(_self.generalAnalytics,
        (value) {
      return _then(_self.copyWith(generalAnalytics: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GoalStatisticsModel].
extension GoalStatisticsModelPatterns on GoalStatisticsModel {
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
    TResult Function(_GoalStatisticsModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel() when $default != null:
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
    TResult Function(_GoalStatisticsModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel():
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
    TResult? Function(_GoalStatisticsModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel() when $default != null:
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
    TResult Function(GeneralAnalyticsModel generalAnalytics,
            List monthlyAnalytics, bool loaded)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel() when $default != null:
        return $default(
            _that.generalAnalytics, _that.monthlyAnalytics, _that.loaded);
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
    TResult Function(GeneralAnalyticsModel generalAnalytics,
            List monthlyAnalytics, bool loaded)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel():
        return $default(
            _that.generalAnalytics, _that.monthlyAnalytics, _that.loaded);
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
    TResult? Function(GeneralAnalyticsModel generalAnalytics,
            List monthlyAnalytics, bool loaded)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GoalStatisticsModel() when $default != null:
        return $default(
            _that.generalAnalytics, _that.monthlyAnalytics, _that.loaded);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GoalStatisticsModel implements GoalStatisticsModel {
  const _GoalStatisticsModel(
      {required this.generalAnalytics,
      required final List monthlyAnalytics,
      this.loaded = false})
      : _monthlyAnalytics = monthlyAnalytics;
  factory _GoalStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$GoalStatisticsModelFromJson(json);

  @override
  final GeneralAnalyticsModel generalAnalytics;
  final List _monthlyAnalytics;
  @override
  List get monthlyAnalytics {
    if (_monthlyAnalytics is EqualUnmodifiableListView)
      return _monthlyAnalytics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_monthlyAnalytics);
  }

  @override
  @JsonKey()
  final bool loaded;

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GoalStatisticsModelCopyWith<_GoalStatisticsModel> get copyWith =>
      __$GoalStatisticsModelCopyWithImpl<_GoalStatisticsModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GoalStatisticsModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GoalStatisticsModel &&
            (identical(other.generalAnalytics, generalAnalytics) ||
                other.generalAnalytics == generalAnalytics) &&
            const DeepCollectionEquality()
                .equals(other._monthlyAnalytics, _monthlyAnalytics) &&
            (identical(other.loaded, loaded) || other.loaded == loaded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, generalAnalytics,
      const DeepCollectionEquality().hash(_monthlyAnalytics), loaded);

  @override
  String toString() {
    return 'GoalStatisticsModel(generalAnalytics: $generalAnalytics, monthlyAnalytics: $monthlyAnalytics, loaded: $loaded)';
  }
}

/// @nodoc
abstract mixin class _$GoalStatisticsModelCopyWith<$Res>
    implements $GoalStatisticsModelCopyWith<$Res> {
  factory _$GoalStatisticsModelCopyWith(_GoalStatisticsModel value,
          $Res Function(_GoalStatisticsModel) _then) =
      __$GoalStatisticsModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {GeneralAnalyticsModel generalAnalytics,
      List monthlyAnalytics,
      bool loaded});

  @override
  $GeneralAnalyticsModelCopyWith<$Res> get generalAnalytics;
}

/// @nodoc
class __$GoalStatisticsModelCopyWithImpl<$Res>
    implements _$GoalStatisticsModelCopyWith<$Res> {
  __$GoalStatisticsModelCopyWithImpl(this._self, this._then);

  final _GoalStatisticsModel _self;
  final $Res Function(_GoalStatisticsModel) _then;

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? generalAnalytics = null,
    Object? monthlyAnalytics = null,
    Object? loaded = null,
  }) {
    return _then(_GoalStatisticsModel(
      generalAnalytics: null == generalAnalytics
          ? _self.generalAnalytics
          : generalAnalytics // ignore: cast_nullable_to_non_nullable
              as GeneralAnalyticsModel,
      monthlyAnalytics: null == monthlyAnalytics
          ? _self._monthlyAnalytics
          : monthlyAnalytics // ignore: cast_nullable_to_non_nullable
              as List,
      loaded: null == loaded
          ? _self.loaded
          : loaded // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of GoalStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GeneralAnalyticsModelCopyWith<$Res> get generalAnalytics {
    return $GeneralAnalyticsModelCopyWith<$Res>(_self.generalAnalytics,
        (value) {
      return _then(_self.copyWith(generalAnalytics: value));
    });
  }
}

// dart format on
