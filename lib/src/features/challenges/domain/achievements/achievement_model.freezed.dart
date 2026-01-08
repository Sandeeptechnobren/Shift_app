// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievement_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AchievementModel {
  int get milestoneStep;
  bool get achievedMilestone;
  bool get isRewardable;
  String? get rewardImageUrl;

  /// Create a copy of AchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AchievementModelCopyWith<AchievementModel> get copyWith =>
      _$AchievementModelCopyWithImpl<AchievementModel>(
          this as AchievementModel, _$identity);

  /// Serializes this AchievementModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AchievementModel &&
            (identical(other.milestoneStep, milestoneStep) ||
                other.milestoneStep == milestoneStep) &&
            (identical(other.achievedMilestone, achievedMilestone) ||
                other.achievedMilestone == achievedMilestone) &&
            (identical(other.isRewardable, isRewardable) ||
                other.isRewardable == isRewardable) &&
            (identical(other.rewardImageUrl, rewardImageUrl) ||
                other.rewardImageUrl == rewardImageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, milestoneStep, achievedMilestone,
      isRewardable, rewardImageUrl);

  @override
  String toString() {
    return 'AchievementModel(milestoneStep: $milestoneStep, achievedMilestone: $achievedMilestone, isRewardable: $isRewardable, rewardImageUrl: $rewardImageUrl)';
  }
}

/// @nodoc
abstract mixin class $AchievementModelCopyWith<$Res> {
  factory $AchievementModelCopyWith(
          AchievementModel value, $Res Function(AchievementModel) _then) =
      _$AchievementModelCopyWithImpl;
  @useResult
  $Res call(
      {int milestoneStep,
      bool achievedMilestone,
      bool isRewardable,
      String? rewardImageUrl});
}

/// @nodoc
class _$AchievementModelCopyWithImpl<$Res>
    implements $AchievementModelCopyWith<$Res> {
  _$AchievementModelCopyWithImpl(this._self, this._then);

  final AchievementModel _self;
  final $Res Function(AchievementModel) _then;

  /// Create a copy of AchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? milestoneStep = null,
    Object? achievedMilestone = null,
    Object? isRewardable = null,
    Object? rewardImageUrl = freezed,
  }) {
    return _then(_self.copyWith(
      milestoneStep: null == milestoneStep
          ? _self.milestoneStep
          : milestoneStep // ignore: cast_nullable_to_non_nullable
              as int,
      achievedMilestone: null == achievedMilestone
          ? _self.achievedMilestone
          : achievedMilestone // ignore: cast_nullable_to_non_nullable
              as bool,
      isRewardable: null == isRewardable
          ? _self.isRewardable
          : isRewardable // ignore: cast_nullable_to_non_nullable
              as bool,
      rewardImageUrl: freezed == rewardImageUrl
          ? _self.rewardImageUrl
          : rewardImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AchievementModel].
extension AchievementModelPatterns on AchievementModel {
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
    TResult Function(_AchievementModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AchievementModel() when $default != null:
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
    TResult Function(_AchievementModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AchievementModel():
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
    TResult? Function(_AchievementModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AchievementModel() when $default != null:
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
    TResult Function(int milestoneStep, bool achievedMilestone,
            bool isRewardable, String? rewardImageUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AchievementModel() when $default != null:
        return $default(_that.milestoneStep, _that.achievedMilestone,
            _that.isRewardable, _that.rewardImageUrl);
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
    TResult Function(int milestoneStep, bool achievedMilestone,
            bool isRewardable, String? rewardImageUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AchievementModel():
        return $default(_that.milestoneStep, _that.achievedMilestone,
            _that.isRewardable, _that.rewardImageUrl);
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
    TResult? Function(int milestoneStep, bool achievedMilestone,
            bool isRewardable, String? rewardImageUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AchievementModel() when $default != null:
        return $default(_that.milestoneStep, _that.achievedMilestone,
            _that.isRewardable, _that.rewardImageUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AchievementModel extends AchievementModel {
  const _AchievementModel(
      {required this.milestoneStep,
      required this.achievedMilestone,
      required this.isRewardable,
      this.rewardImageUrl})
      : super._();
  factory _AchievementModel.fromJson(Map<String, dynamic> json) =>
      _$AchievementModelFromJson(json);

  @override
  final int milestoneStep;
  @override
  final bool achievedMilestone;
  @override
  final bool isRewardable;
  @override
  final String? rewardImageUrl;

  /// Create a copy of AchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AchievementModelCopyWith<_AchievementModel> get copyWith =>
      __$AchievementModelCopyWithImpl<_AchievementModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AchievementModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AchievementModel &&
            (identical(other.milestoneStep, milestoneStep) ||
                other.milestoneStep == milestoneStep) &&
            (identical(other.achievedMilestone, achievedMilestone) ||
                other.achievedMilestone == achievedMilestone) &&
            (identical(other.isRewardable, isRewardable) ||
                other.isRewardable == isRewardable) &&
            (identical(other.rewardImageUrl, rewardImageUrl) ||
                other.rewardImageUrl == rewardImageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, milestoneStep, achievedMilestone,
      isRewardable, rewardImageUrl);

  @override
  String toString() {
    return 'AchievementModel(milestoneStep: $milestoneStep, achievedMilestone: $achievedMilestone, isRewardable: $isRewardable, rewardImageUrl: $rewardImageUrl)';
  }
}

/// @nodoc
abstract mixin class _$AchievementModelCopyWith<$Res>
    implements $AchievementModelCopyWith<$Res> {
  factory _$AchievementModelCopyWith(
          _AchievementModel value, $Res Function(_AchievementModel) _then) =
      __$AchievementModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int milestoneStep,
      bool achievedMilestone,
      bool isRewardable,
      String? rewardImageUrl});
}

/// @nodoc
class __$AchievementModelCopyWithImpl<$Res>
    implements _$AchievementModelCopyWith<$Res> {
  __$AchievementModelCopyWithImpl(this._self, this._then);

  final _AchievementModel _self;
  final $Res Function(_AchievementModel) _then;

  /// Create a copy of AchievementModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? milestoneStep = null,
    Object? achievedMilestone = null,
    Object? isRewardable = null,
    Object? rewardImageUrl = freezed,
  }) {
    return _then(_AchievementModel(
      milestoneStep: null == milestoneStep
          ? _self.milestoneStep
          : milestoneStep // ignore: cast_nullable_to_non_nullable
              as int,
      achievedMilestone: null == achievedMilestone
          ? _self.achievedMilestone
          : achievedMilestone // ignore: cast_nullable_to_non_nullable
              as bool,
      isRewardable: null == isRewardable
          ? _self.isRewardable
          : isRewardable // ignore: cast_nullable_to_non_nullable
              as bool,
      rewardImageUrl: freezed == rewardImageUrl
          ? _self.rewardImageUrl
          : rewardImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
