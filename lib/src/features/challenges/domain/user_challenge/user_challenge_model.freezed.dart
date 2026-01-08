// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_challenge_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserChallengeModel {
  String get userChallengeId;
  int get totalSteps;
  int get stepsLeft;
  int get goal;
  int get daysLeft;
  String get level;
  int get dailyCap;
  int get dailySteps;
  int get totalChallengeDays;

  /// Create a copy of UserChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserChallengeModelCopyWith<UserChallengeModel> get copyWith =>
      _$UserChallengeModelCopyWithImpl<UserChallengeModel>(
          this as UserChallengeModel, _$identity);

  /// Serializes this UserChallengeModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserChallengeModel &&
            (identical(other.userChallengeId, userChallengeId) ||
                other.userChallengeId == userChallengeId) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.stepsLeft, stepsLeft) ||
                other.stepsLeft == stepsLeft) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.daysLeft, daysLeft) ||
                other.daysLeft == daysLeft) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.dailyCap, dailyCap) ||
                other.dailyCap == dailyCap) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.totalChallengeDays, totalChallengeDays) ||
                other.totalChallengeDays == totalChallengeDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userChallengeId,
      totalSteps,
      stepsLeft,
      goal,
      daysLeft,
      level,
      dailyCap,
      dailySteps,
      totalChallengeDays);

  @override
  String toString() {
    return 'UserChallengeModel(userChallengeId: $userChallengeId, totalSteps: $totalSteps, stepsLeft: $stepsLeft, goal: $goal, daysLeft: $daysLeft, level: $level, dailyCap: $dailyCap, dailySteps: $dailySteps, totalChallengeDays: $totalChallengeDays)';
  }
}

/// @nodoc
abstract mixin class $UserChallengeModelCopyWith<$Res> {
  factory $UserChallengeModelCopyWith(
          UserChallengeModel value, $Res Function(UserChallengeModel) _then) =
      _$UserChallengeModelCopyWithImpl;
  @useResult
  $Res call(
      {String userChallengeId,
      int totalSteps,
      int stepsLeft,
      int goal,
      int daysLeft,
      String level,
      int dailyCap,
      int dailySteps,
      int totalChallengeDays});
}

/// @nodoc
class _$UserChallengeModelCopyWithImpl<$Res>
    implements $UserChallengeModelCopyWith<$Res> {
  _$UserChallengeModelCopyWithImpl(this._self, this._then);

  final UserChallengeModel _self;
  final $Res Function(UserChallengeModel) _then;

  /// Create a copy of UserChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userChallengeId = null,
    Object? totalSteps = null,
    Object? stepsLeft = null,
    Object? goal = null,
    Object? daysLeft = null,
    Object? level = null,
    Object? dailyCap = null,
    Object? dailySteps = null,
    Object? totalChallengeDays = null,
  }) {
    return _then(_self.copyWith(
      userChallengeId: null == userChallengeId
          ? _self.userChallengeId
          : userChallengeId // ignore: cast_nullable_to_non_nullable
              as String,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      stepsLeft: null == stepsLeft
          ? _self.stepsLeft
          : stepsLeft // ignore: cast_nullable_to_non_nullable
              as int,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as int,
      daysLeft: null == daysLeft
          ? _self.daysLeft
          : daysLeft // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      dailyCap: null == dailyCap
          ? _self.dailyCap
          : dailyCap // ignore: cast_nullable_to_non_nullable
              as int,
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallengeDays: null == totalChallengeDays
          ? _self.totalChallengeDays
          : totalChallengeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [UserChallengeModel].
extension UserChallengeModelPatterns on UserChallengeModel {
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
    TResult Function(_UserChallengeModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel() when $default != null:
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
    TResult Function(_UserChallengeModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel():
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
    TResult? Function(_UserChallengeModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel() when $default != null:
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
    TResult Function(
            String userChallengeId,
            int totalSteps,
            int stepsLeft,
            int goal,
            int daysLeft,
            String level,
            int dailyCap,
            int dailySteps,
            int totalChallengeDays)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel() when $default != null:
        return $default(
            _that.userChallengeId,
            _that.totalSteps,
            _that.stepsLeft,
            _that.goal,
            _that.daysLeft,
            _that.level,
            _that.dailyCap,
            _that.dailySteps,
            _that.totalChallengeDays);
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
    TResult Function(
            String userChallengeId,
            int totalSteps,
            int stepsLeft,
            int goal,
            int daysLeft,
            String level,
            int dailyCap,
            int dailySteps,
            int totalChallengeDays)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel():
        return $default(
            _that.userChallengeId,
            _that.totalSteps,
            _that.stepsLeft,
            _that.goal,
            _that.daysLeft,
            _that.level,
            _that.dailyCap,
            _that.dailySteps,
            _that.totalChallengeDays);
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
    TResult? Function(
            String userChallengeId,
            int totalSteps,
            int stepsLeft,
            int goal,
            int daysLeft,
            String level,
            int dailyCap,
            int dailySteps,
            int totalChallengeDays)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserChallengeModel() when $default != null:
        return $default(
            _that.userChallengeId,
            _that.totalSteps,
            _that.stepsLeft,
            _that.goal,
            _that.daysLeft,
            _that.level,
            _that.dailyCap,
            _that.dailySteps,
            _that.totalChallengeDays);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserChallengeModel implements UserChallengeModel {
  const _UserChallengeModel(
      {required this.userChallengeId,
      required this.totalSteps,
      required this.stepsLeft,
      required this.goal,
      required this.daysLeft,
      required this.level,
      required this.dailyCap,
      required this.dailySteps,
      required this.totalChallengeDays});
  factory _UserChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$UserChallengeModelFromJson(json);

  @override
  final String userChallengeId;
  @override
  final int totalSteps;
  @override
  final int stepsLeft;
  @override
  final int goal;
  @override
  final int daysLeft;
  @override
  final String level;
  @override
  final int dailyCap;
  @override
  final int dailySteps;
  @override
  final int totalChallengeDays;

  /// Create a copy of UserChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserChallengeModelCopyWith<_UserChallengeModel> get copyWith =>
      __$UserChallengeModelCopyWithImpl<_UserChallengeModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserChallengeModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserChallengeModel &&
            (identical(other.userChallengeId, userChallengeId) ||
                other.userChallengeId == userChallengeId) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps) &&
            (identical(other.stepsLeft, stepsLeft) ||
                other.stepsLeft == stepsLeft) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.daysLeft, daysLeft) ||
                other.daysLeft == daysLeft) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.dailyCap, dailyCap) ||
                other.dailyCap == dailyCap) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.totalChallengeDays, totalChallengeDays) ||
                other.totalChallengeDays == totalChallengeDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userChallengeId,
      totalSteps,
      stepsLeft,
      goal,
      daysLeft,
      level,
      dailyCap,
      dailySteps,
      totalChallengeDays);

  @override
  String toString() {
    return 'UserChallengeModel(userChallengeId: $userChallengeId, totalSteps: $totalSteps, stepsLeft: $stepsLeft, goal: $goal, daysLeft: $daysLeft, level: $level, dailyCap: $dailyCap, dailySteps: $dailySteps, totalChallengeDays: $totalChallengeDays)';
  }
}

/// @nodoc
abstract mixin class _$UserChallengeModelCopyWith<$Res>
    implements $UserChallengeModelCopyWith<$Res> {
  factory _$UserChallengeModelCopyWith(
          _UserChallengeModel value, $Res Function(_UserChallengeModel) _then) =
      __$UserChallengeModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userChallengeId,
      int totalSteps,
      int stepsLeft,
      int goal,
      int daysLeft,
      String level,
      int dailyCap,
      int dailySteps,
      int totalChallengeDays});
}

/// @nodoc
class __$UserChallengeModelCopyWithImpl<$Res>
    implements _$UserChallengeModelCopyWith<$Res> {
  __$UserChallengeModelCopyWithImpl(this._self, this._then);

  final _UserChallengeModel _self;
  final $Res Function(_UserChallengeModel) _then;

  /// Create a copy of UserChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userChallengeId = null,
    Object? totalSteps = null,
    Object? stepsLeft = null,
    Object? goal = null,
    Object? daysLeft = null,
    Object? level = null,
    Object? dailyCap = null,
    Object? dailySteps = null,
    Object? totalChallengeDays = null,
  }) {
    return _then(_UserChallengeModel(
      userChallengeId: null == userChallengeId
          ? _self.userChallengeId
          : userChallengeId // ignore: cast_nullable_to_non_nullable
              as String,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
      stepsLeft: null == stepsLeft
          ? _self.stepsLeft
          : stepsLeft // ignore: cast_nullable_to_non_nullable
              as int,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as int,
      daysLeft: null == daysLeft
          ? _self.daysLeft
          : daysLeft // ignore: cast_nullable_to_non_nullable
              as int,
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      dailyCap: null == dailyCap
          ? _self.dailyCap
          : dailyCap // ignore: cast_nullable_to_non_nullable
              as int,
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      totalChallengeDays: null == totalChallengeDays
          ? _self.totalChallengeDays
          : totalChallengeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
