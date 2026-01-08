// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'participant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParticipantModel {
  String get id;
  FriendModel get user;
  String get challenge;
  String get challengeLevel;
  String get status;
  String get updatedAt; // required final int totalTimeSpent,
// required final bool sessionInProgress,
  int get goal;
  int get dailyStepsCap;
  int get dailySteps;
  int get totalSteps;

  /// Create a copy of ParticipantModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ParticipantModelCopyWith<ParticipantModel> get copyWith =>
      _$ParticipantModelCopyWithImpl<ParticipantModel>(
          this as ParticipantModel, _$identity);

  /// Serializes this ParticipantModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ParticipantModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.challenge, challenge) ||
                other.challenge == challenge) &&
            (identical(other.challengeLevel, challengeLevel) ||
                other.challengeLevel == challengeLevel) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailyStepsCap, dailyStepsCap) ||
                other.dailyStepsCap == dailyStepsCap) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      user,
      challenge,
      challengeLevel,
      status,
      updatedAt,
      goal,
      dailyStepsCap,
      dailySteps,
      totalSteps);

  @override
  String toString() {
    return 'ParticipantModel(id: $id, user: $user, challenge: $challenge, challengeLevel: $challengeLevel, status: $status, updatedAt: $updatedAt, goal: $goal, dailyStepsCap: $dailyStepsCap, dailySteps: $dailySteps, totalSteps: $totalSteps)';
  }
}

/// @nodoc
abstract mixin class $ParticipantModelCopyWith<$Res> {
  factory $ParticipantModelCopyWith(
          ParticipantModel value, $Res Function(ParticipantModel) _then) =
      _$ParticipantModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      FriendModel user,
      String challenge,
      String challengeLevel,
      String status,
      String updatedAt,
      int goal,
      int dailyStepsCap,
      int dailySteps,
      int totalSteps});

  $FriendModelCopyWith<$Res> get user;
}

/// @nodoc
class _$ParticipantModelCopyWithImpl<$Res>
    implements $ParticipantModelCopyWith<$Res> {
  _$ParticipantModelCopyWithImpl(this._self, this._then);

  final ParticipantModel _self;
  final $Res Function(ParticipantModel) _then;

  /// Create a copy of ParticipantModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? challenge = null,
    Object? challengeLevel = null,
    Object? status = null,
    Object? updatedAt = null,
    Object? goal = null,
    Object? dailyStepsCap = null,
    Object? dailySteps = null,
    Object? totalSteps = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as FriendModel,
      challenge: null == challenge
          ? _self.challenge
          : challenge // ignore: cast_nullable_to_non_nullable
              as String,
      challengeLevel: null == challengeLevel
          ? _self.challengeLevel
          : challengeLevel // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStepsCap: null == dailyStepsCap
          ? _self.dailyStepsCap
          : dailyStepsCap // ignore: cast_nullable_to_non_nullable
              as int,
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of ParticipantModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FriendModelCopyWith<$Res> get user {
    return $FriendModelCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ParticipantModel].
extension ParticipantModelPatterns on ParticipantModel {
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
    TResult Function(_ParticipantModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel() when $default != null:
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
    TResult Function(_ParticipantModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel():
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
    TResult? Function(_ParticipantModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel() when $default != null:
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
            String id,
            FriendModel user,
            String challenge,
            String challengeLevel,
            String status,
            String updatedAt,
            int goal,
            int dailyStepsCap,
            int dailySteps,
            int totalSteps)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel() when $default != null:
        return $default(
            _that.id,
            _that.user,
            _that.challenge,
            _that.challengeLevel,
            _that.status,
            _that.updatedAt,
            _that.goal,
            _that.dailyStepsCap,
            _that.dailySteps,
            _that.totalSteps);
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
            String id,
            FriendModel user,
            String challenge,
            String challengeLevel,
            String status,
            String updatedAt,
            int goal,
            int dailyStepsCap,
            int dailySteps,
            int totalSteps)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel():
        return $default(
            _that.id,
            _that.user,
            _that.challenge,
            _that.challengeLevel,
            _that.status,
            _that.updatedAt,
            _that.goal,
            _that.dailyStepsCap,
            _that.dailySteps,
            _that.totalSteps);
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
            String id,
            FriendModel user,
            String challenge,
            String challengeLevel,
            String status,
            String updatedAt,
            int goal,
            int dailyStepsCap,
            int dailySteps,
            int totalSteps)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ParticipantModel() when $default != null:
        return $default(
            _that.id,
            _that.user,
            _that.challenge,
            _that.challengeLevel,
            _that.status,
            _that.updatedAt,
            _that.goal,
            _that.dailyStepsCap,
            _that.dailySteps,
            _that.totalSteps);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ParticipantModel extends ParticipantModel {
  const _ParticipantModel(
      {required this.id,
      required this.user,
      required this.challenge,
      required this.challengeLevel,
      required this.status,
      required this.updatedAt,
      required this.goal,
      required this.dailyStepsCap,
      required this.dailySteps,
      required this.totalSteps})
      : super._();
  factory _ParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$ParticipantModelFromJson(json);

  @override
  final String id;
  @override
  final FriendModel user;
  @override
  final String challenge;
  @override
  final String challengeLevel;
  @override
  final String status;
  @override
  final String updatedAt;
// required final int totalTimeSpent,
// required final bool sessionInProgress,
  @override
  final int goal;
  @override
  final int dailyStepsCap;
  @override
  final int dailySteps;
  @override
  final int totalSteps;

  /// Create a copy of ParticipantModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ParticipantModelCopyWith<_ParticipantModel> get copyWith =>
      __$ParticipantModelCopyWithImpl<_ParticipantModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ParticipantModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ParticipantModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.challenge, challenge) ||
                other.challenge == challenge) &&
            (identical(other.challengeLevel, challengeLevel) ||
                other.challengeLevel == challengeLevel) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailyStepsCap, dailyStepsCap) ||
                other.dailyStepsCap == dailyStepsCap) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.totalSteps, totalSteps) ||
                other.totalSteps == totalSteps));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      user,
      challenge,
      challengeLevel,
      status,
      updatedAt,
      goal,
      dailyStepsCap,
      dailySteps,
      totalSteps);

  @override
  String toString() {
    return 'ParticipantModel(id: $id, user: $user, challenge: $challenge, challengeLevel: $challengeLevel, status: $status, updatedAt: $updatedAt, goal: $goal, dailyStepsCap: $dailyStepsCap, dailySteps: $dailySteps, totalSteps: $totalSteps)';
  }
}

/// @nodoc
abstract mixin class _$ParticipantModelCopyWith<$Res>
    implements $ParticipantModelCopyWith<$Res> {
  factory _$ParticipantModelCopyWith(
          _ParticipantModel value, $Res Function(_ParticipantModel) _then) =
      __$ParticipantModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      FriendModel user,
      String challenge,
      String challengeLevel,
      String status,
      String updatedAt,
      int goal,
      int dailyStepsCap,
      int dailySteps,
      int totalSteps});

  @override
  $FriendModelCopyWith<$Res> get user;
}

/// @nodoc
class __$ParticipantModelCopyWithImpl<$Res>
    implements _$ParticipantModelCopyWith<$Res> {
  __$ParticipantModelCopyWithImpl(this._self, this._then);

  final _ParticipantModel _self;
  final $Res Function(_ParticipantModel) _then;

  /// Create a copy of ParticipantModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? user = null,
    Object? challenge = null,
    Object? challengeLevel = null,
    Object? status = null,
    Object? updatedAt = null,
    Object? goal = null,
    Object? dailyStepsCap = null,
    Object? dailySteps = null,
    Object? totalSteps = null,
  }) {
    return _then(_ParticipantModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as FriendModel,
      challenge: null == challenge
          ? _self.challenge
          : challenge // ignore: cast_nullable_to_non_nullable
              as String,
      challengeLevel: null == challengeLevel
          ? _self.challengeLevel
          : challengeLevel // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as int,
      dailyStepsCap: null == dailyStepsCap
          ? _self.dailyStepsCap
          : dailyStepsCap // ignore: cast_nullable_to_non_nullable
              as int,
      dailySteps: null == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as int,
      totalSteps: null == totalSteps
          ? _self.totalSteps
          : totalSteps // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }

  /// Create a copy of ParticipantModel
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
