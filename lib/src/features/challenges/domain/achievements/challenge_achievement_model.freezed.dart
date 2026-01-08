// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_achievement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeAchievementModel {
  int get totalSteps;
  List<AchievementModel> get achievements;

  /// Create a copy of ChallengeAchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeAchievementModelCopyWith<ChallengeAchievementModel> get copyWith =>
      _$ChallengeAchievementModelCopyWithImpl<ChallengeAchievementModel>(
          this as ChallengeAchievementModel, _$identity);

  /// Serializes this ChallengeAchievementModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeAchievementModel &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            const DeepCollectionEquality()
                .equals(other.achievements, achievements));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSteps,
      const DeepCollectionEquality().hash(achievements));

  @override
  String toString() {
    return 'ChallengeAchievementModel(totalSteps: $totalSteps, achievements: $achievements)';
  }
}

/// @nodoc
abstract mixin class $ChallengeAchievementModelCopyWith<$Res> {
  factory $ChallengeAchievementModelCopyWith(ChallengeAchievementModel value,
          $Res Function(ChallengeAchievementModel) _then) =
      _$ChallengeAchievementModelCopyWithImpl;
  @useResult
  $Res call({int totalSteps, List<AchievementModel> achievements});
}

/// @nodoc
class _$ChallengeAchievementModelCopyWithImpl<$Res>
    implements $ChallengeAchievementModelCopyWith<$Res> {
  _$ChallengeAchievementModelCopyWithImpl(this._self, this._then);

  final ChallengeAchievementModel _self;
  final $Res Function(ChallengeAchievementModel) _then;

  /// Create a copy of ChallengeAchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSteps = null,
    Object? achievements = null,
  }) {
    return _then(_self.copyWith(
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _self.achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<AchievementModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChallengeAchievementModel].
extension ChallengeAchievementModelPatterns on ChallengeAchievementModel {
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
    TResult Function(_ChallengeAchievementModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel() when $default != null:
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
    TResult Function(_ChallengeAchievementModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel():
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
    TResult? Function(_ChallengeAchievementModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel() when $default != null:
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
    TResult Function(int totalSteps, List<AchievementModel> achievements)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel() when $default != null:
        return $default(_that.totalSteps, _that.achievements);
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
    TResult Function(int totalSteps, List<AchievementModel> achievements)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel():
        return $default(_that.totalSteps, _that.achievements);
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
    TResult? Function(int totalSteps, List<AchievementModel> achievements)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeAchievementModel() when $default != null:
        return $default(_that.totalSteps, _that.achievements);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeAchievementModel extends ChallengeAchievementModel {
  const _ChallengeAchievementModel(
      {required this.totalSteps,
      required final List<AchievementModel> achievements})
      : _achievements = achievements,
        super._();
  factory _ChallengeAchievementModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeAchievementModelFromJson(json);

  @override
  final int totalSteps;
  final List<AchievementModel> _achievements;
  @override
  List<AchievementModel> get achievements {
    if (_achievements is EqualUnmodifiableListView) return _achievements;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_achievements);
  }

  /// Create a copy of ChallengeAchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeAchievementModelCopyWith<_ChallengeAchievementModel>
      get copyWith =>
          __$ChallengeAchievementModelCopyWithImpl<_ChallengeAchievementModel>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeAchievementModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeAchievementModel &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            const DeepCollectionEquality()
                .equals(other._achievements, _achievements));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalSteps,
      const DeepCollectionEquality().hash(_achievements));

  @override
  String toString() {
    return 'ChallengeAchievementModel(totalSteps: $totalSteps, achievements: $achievements)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeAchievementModelCopyWith<$Res>
    implements $ChallengeAchievementModelCopyWith<$Res> {
  factory _$ChallengeAchievementModelCopyWith(_ChallengeAchievementModel value,
          $Res Function(_ChallengeAchievementModel) _then) =
      __$ChallengeAchievementModelCopyWithImpl;
  @override
  @useResult
  $Res call({int totalSteps, List<AchievementModel> achievements});
}

/// @nodoc
class __$ChallengeAchievementModelCopyWithImpl<$Res>
    implements _$ChallengeAchievementModelCopyWith<$Res> {
  __$ChallengeAchievementModelCopyWithImpl(this._self, this._then);

  final _ChallengeAchievementModel _self;
  final $Res Function(_ChallengeAchievementModel) _then;

  /// Create a copy of ChallengeAchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalSteps = null,
    Object? achievements = null,
  }) {
    return _then(_ChallengeAchievementModel(
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      achievements: null == achievements
          ? _self._achievements
          : achievements // ignore: cast_nullable_to_non_nullable
              as List<AchievementModel>,
    ));
  }
}

// dart format on
