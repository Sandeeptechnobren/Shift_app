// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_statistics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserStatisticsModel {
  int get dailySteps;
  int get yesterdaySteps;
  int get averageStepsSevenDaysAgo;
  int get bestDaySteps;
  int get bestWeekSteps;
  int get daysWon;
  FriendModel get user;
  bool get winner;

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserStatisticsModelCopyWith<UserStatisticsModel> get copyWith =>
      _$UserStatisticsModelCopyWithImpl<UserStatisticsModel>(
          this as UserStatisticsModel, _$identity);

  /// Serializes this UserStatisticsModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserStatisticsModel &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.yesterdaySteps, yesterdaySteps) ||
                other.yesterdaySteps == yesterdaySteps) &&
            (identical(
                    other.averageStepsSevenDaysAgo, averageStepsSevenDaysAgo) ||
                other.averageStepsSevenDaysAgo == averageStepsSevenDaysAgo) &&
            (identical(other.bestDaySteps, bestDaySteps) ||
                other.bestDaySteps == bestDaySteps) &&
            (identical(other.bestWeekSteps, bestWeekSteps) ||
                other.bestWeekSteps == bestWeekSteps) &&
            (identical(other.daysWon, daysWon) || other.daysWon == daysWon) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.winner, winner) || other.winner == winner));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dailySteps,
      yesterdaySteps,
      averageStepsSevenDaysAgo,
      bestDaySteps,
      bestWeekSteps,
      daysWon,
      user,
      winner);

  @override
  String toString() {
    return 'UserStatisticsModel(dailySteps: $dailySteps, yesterdaySteps: $yesterdaySteps, averageStepsSevenDaysAgo: $averageStepsSevenDaysAgo, bestDaySteps: $bestDaySteps, bestWeekSteps: $bestWeekSteps, daysWon: $daysWon, user: $user, winner: $winner)';
  }
}

/// @nodoc
abstract mixin class $UserStatisticsModelCopyWith<$Res> {
  factory $UserStatisticsModelCopyWith(
          UserStatisticsModel value, $Res Function(UserStatisticsModel) _then) =
      _$UserStatisticsModelCopyWithImpl;
  @useResult
  $Res call(
      {int dailySteps,
      int yesterdaySteps,
      int averageStepsSevenDaysAgo,
      int bestDaySteps,
      int bestWeekSteps,
      int daysWon,
      FriendModel user,
      bool winner});

  $FriendModelCopyWith<$Res> get user;
}

/// @nodoc
class _$UserStatisticsModelCopyWithImpl<$Res>
    implements $UserStatisticsModelCopyWith<$Res> {
  _$UserStatisticsModelCopyWithImpl(this._self, this._then);

  final UserStatisticsModel _self;
  final $Res Function(UserStatisticsModel) _then;

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dailySteps = null,
    Object? yesterdaySteps = null,
    Object? averageStepsSevenDaysAgo = null,
    Object? bestDaySteps = null,
    Object? bestWeekSteps = null,
    Object? daysWon = null,
    Object? user = null,
    Object? winner = null,
  }) {
    return _then(_self.copyWith(
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      yesterdaySteps: null == yesterdaySteps
          ? _self.yesterdaySteps
          : yesterdaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      averageStepsSevenDaysAgo: null == averageStepsSevenDaysAgo
          ? _self.averageStepsSevenDaysAgo
          : averageStepsSevenDaysAgo // ignore: cast_nullable_to_non_nullable
              as int,
      bestDaySteps: null == bestDaySteps
          ? _self.bestDaySteps
          : bestDaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      bestWeekSteps: null == bestWeekSteps
          ? _self.bestWeekSteps
          : bestWeekSteps // ignore: cast_nullable_to_non_nullable
              as int,
      daysWon: null == daysWon
          ? _self.daysWon
          : daysWon // ignore: cast_nullable_to_non_nullable
              as int,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as FriendModel,
      winner: null == winner
          ? _self.winner
          : winner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FriendModelCopyWith<$Res> get user {
    return $FriendModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// Adds pattern-matching-related methods to [UserStatisticsModel].
extension UserStatisticsModelPatterns on UserStatisticsModel {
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
    TResult Function(_UserStatisticsModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel() when $default != null:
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
    TResult Function(_UserStatisticsModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel():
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
    TResult? Function(_UserStatisticsModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel() when $default != null:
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
            int dailySteps,
            int yesterdaySteps,
            int averageStepsSevenDaysAgo,
            int bestDaySteps,
            int bestWeekSteps,
            int daysWon,
            FriendModel user,
            bool winner)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel() when $default != null:
        return $default(
            _that.dailySteps,
            _that.yesterdaySteps,
            _that.averageStepsSevenDaysAgo,
            _that.bestDaySteps,
            _that.bestWeekSteps,
            _that.daysWon,
            _that.user,
            _that.winner);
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
            int dailySteps,
            int yesterdaySteps,
            int averageStepsSevenDaysAgo,
            int bestDaySteps,
            int bestWeekSteps,
            int daysWon,
            FriendModel user,
            bool winner)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel():
        return $default(
            _that.dailySteps,
            _that.yesterdaySteps,
            _that.averageStepsSevenDaysAgo,
            _that.bestDaySteps,
            _that.bestWeekSteps,
            _that.daysWon,
            _that.user,
            _that.winner);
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
            int dailySteps,
            int yesterdaySteps,
            int averageStepsSevenDaysAgo,
            int bestDaySteps,
            int bestWeekSteps,
            int daysWon,
            FriendModel user,
            bool winner)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserStatisticsModel() when $default != null:
        return $default(
            _that.dailySteps,
            _that.yesterdaySteps,
            _that.averageStepsSevenDaysAgo,
            _that.bestDaySteps,
            _that.bestWeekSteps,
            _that.daysWon,
            _that.user,
            _that.winner);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserStatisticsModel implements UserStatisticsModel {
  const _UserStatisticsModel(
      {required this.dailySteps,
      required this.yesterdaySteps,
      required this.averageStepsSevenDaysAgo,
      required this.bestDaySteps,
      required this.bestWeekSteps,
      required this.daysWon,
      required this.user,
      this.winner = false});
  factory _UserStatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$UserStatisticsModelFromJson(json);

  @override
  final int dailySteps;
  @override
  final int yesterdaySteps;
  @override
  final int averageStepsSevenDaysAgo;
  @override
  final int bestDaySteps;
  @override
  final int bestWeekSteps;
  @override
  final int daysWon;
  @override
  final FriendModel user;
  @override
  @JsonKey()
  final bool winner;

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserStatisticsModelCopyWith<_UserStatisticsModel> get copyWith =>
      __$UserStatisticsModelCopyWithImpl<_UserStatisticsModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserStatisticsModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserStatisticsModel &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.yesterdaySteps, yesterdaySteps) ||
                other.yesterdaySteps == yesterdaySteps) &&
            (identical(
                    other.averageStepsSevenDaysAgo, averageStepsSevenDaysAgo) ||
                other.averageStepsSevenDaysAgo == averageStepsSevenDaysAgo) &&
            (identical(other.bestDaySteps, bestDaySteps) ||
                other.bestDaySteps == bestDaySteps) &&
            (identical(other.bestWeekSteps, bestWeekSteps) ||
                other.bestWeekSteps == bestWeekSteps) &&
            (identical(other.daysWon, daysWon) || other.daysWon == daysWon) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.winner, winner) || other.winner == winner));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dailySteps,
      yesterdaySteps,
      averageStepsSevenDaysAgo,
      bestDaySteps,
      bestWeekSteps,
      daysWon,
      user,
      winner);

  @override
  String toString() {
    return 'UserStatisticsModel(dailySteps: $dailySteps, yesterdaySteps: $yesterdaySteps, averageStepsSevenDaysAgo: $averageStepsSevenDaysAgo, bestDaySteps: $bestDaySteps, bestWeekSteps: $bestWeekSteps, daysWon: $daysWon, user: $user, winner: $winner)';
  }
}

/// @nodoc
abstract mixin class _$UserStatisticsModelCopyWith<$Res>
    implements $UserStatisticsModelCopyWith<$Res> {
  factory _$UserStatisticsModelCopyWith(_UserStatisticsModel value,
          $Res Function(_UserStatisticsModel) _then) =
      __$UserStatisticsModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int dailySteps,
      int yesterdaySteps,
      int averageStepsSevenDaysAgo,
      int bestDaySteps,
      int bestWeekSteps,
      int daysWon,
      FriendModel user,
      bool winner});

  @override
  $FriendModelCopyWith<$Res> get user;
}

/// @nodoc
class __$UserStatisticsModelCopyWithImpl<$Res>
    implements _$UserStatisticsModelCopyWith<$Res> {
  __$UserStatisticsModelCopyWithImpl(this._self, this._then);

  final _UserStatisticsModel _self;
  final $Res Function(_UserStatisticsModel) _then;

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dailySteps = null,
    Object? yesterdaySteps = null,
    Object? averageStepsSevenDaysAgo = null,
    Object? bestDaySteps = null,
    Object? bestWeekSteps = null,
    Object? daysWon = null,
    Object? user = null,
    Object? winner = null,
  }) {
    return _then(_UserStatisticsModel(
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      yesterdaySteps: null == yesterdaySteps
          ? _self.yesterdaySteps
          : yesterdaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      averageStepsSevenDaysAgo: null == averageStepsSevenDaysAgo
          ? _self.averageStepsSevenDaysAgo
          : averageStepsSevenDaysAgo // ignore: cast_nullable_to_non_nullable
              as int,
      bestDaySteps: null == bestDaySteps
          ? _self.bestDaySteps
          : bestDaySteps // ignore: cast_nullable_to_non_nullable
              as int,
      bestWeekSteps: null == bestWeekSteps
          ? _self.bestWeekSteps
          : bestWeekSteps // ignore: cast_nullable_to_non_nullable
              as int,
      daysWon: null == daysWon
          ? _self.daysWon
          : daysWon // ignore: cast_nullable_to_non_nullable
              as int,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as FriendModel,
      winner: null == winner
          ? _self.winner
          : winner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of UserStatisticsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FriendModelCopyWith<$Res> get user {
    return $FriendModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

// dart format on
