// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'comparison_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ComparisonModel {
  UserStatisticsModel get userStatistics;
  UserStatisticsModel get friendStatistics;

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ComparisonModelCopyWith<ComparisonModel> get copyWith =>
      _$ComparisonModelCopyWithImpl<ComparisonModel>(
          this as ComparisonModel, _$identity);

  /// Serializes this ComparisonModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ComparisonModel &&
            (identical(other.userStatistics, userStatistics) ||
                other.userStatistics == userStatistics) &&
            (identical(other.friendStatistics, friendStatistics) ||
                other.friendStatistics == friendStatistics));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userStatistics, friendStatistics);

  @override
  String toString() {
    return 'ComparisonModel(userStatistics: $userStatistics, friendStatistics: $friendStatistics)';
  }
}

/// @nodoc
abstract mixin class $ComparisonModelCopyWith<$Res> {
  factory $ComparisonModelCopyWith(
          ComparisonModel value, $Res Function(ComparisonModel) _then) =
      _$ComparisonModelCopyWithImpl;
  @useResult
  $Res call(
      {UserStatisticsModel userStatistics,
      UserStatisticsModel friendStatistics});

  $UserStatisticsModelCopyWith<$Res> get userStatistics;
  $UserStatisticsModelCopyWith<$Res> get friendStatistics;
}

/// @nodoc
class _$ComparisonModelCopyWithImpl<$Res>
    implements $ComparisonModelCopyWith<$Res> {
  _$ComparisonModelCopyWithImpl(this._self, this._then);

  final ComparisonModel _self;
  final $Res Function(ComparisonModel) _then;

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userStatistics = null,
    Object? friendStatistics = null,
  }) {
    return _then(_self.copyWith(
      userStatistics: null == userStatistics
          ? _self.userStatistics
          : userStatistics // ignore: cast_nullable_to_non_nullable
              as UserStatisticsModel,
      friendStatistics: null == friendStatistics
          ? _self.friendStatistics
          : friendStatistics // ignore: cast_nullable_to_non_nullable
              as UserStatisticsModel,
    ));
  }

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatisticsModelCopyWith<$Res> get userStatistics {
    return $UserStatisticsModelCopyWith<$Res>(_self.userStatistics, (value) {
      return _then(_self.copyWith(userStatistics: value));
    });
  }

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatisticsModelCopyWith<$Res> get friendStatistics {
    return $UserStatisticsModelCopyWith<$Res>(_self.friendStatistics, (value) {
      return _then(_self.copyWith(friendStatistics: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ComparisonModel].
extension ComparisonModelPatterns on ComparisonModel {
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
    TResult Function(_ComparisonModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel() when $default != null:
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
    TResult Function(_ComparisonModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel():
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
    TResult? Function(_ComparisonModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel() when $default != null:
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
    TResult Function(UserStatisticsModel userStatistics,
            UserStatisticsModel friendStatistics)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel() when $default != null:
        return $default(_that.userStatistics, _that.friendStatistics);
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
    TResult Function(UserStatisticsModel userStatistics,
            UserStatisticsModel friendStatistics)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel():
        return $default(_that.userStatistics, _that.friendStatistics);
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
    TResult? Function(UserStatisticsModel userStatistics,
            UserStatisticsModel friendStatistics)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ComparisonModel() when $default != null:
        return $default(_that.userStatistics, _that.friendStatistics);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ComparisonModel implements ComparisonModel {
  const _ComparisonModel(
      {required this.userStatistics, required this.friendStatistics});
  factory _ComparisonModel.fromJson(Map<String, dynamic> json) =>
      _$ComparisonModelFromJson(json);

  @override
  final UserStatisticsModel userStatistics;
  @override
  final UserStatisticsModel friendStatistics;

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ComparisonModelCopyWith<_ComparisonModel> get copyWith =>
      __$ComparisonModelCopyWithImpl<_ComparisonModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ComparisonModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ComparisonModel &&
            (identical(other.userStatistics, userStatistics) ||
                other.userStatistics == userStatistics) &&
            (identical(other.friendStatistics, friendStatistics) ||
                other.friendStatistics == friendStatistics));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userStatistics, friendStatistics);

  @override
  String toString() {
    return 'ComparisonModel(userStatistics: $userStatistics, friendStatistics: $friendStatistics)';
  }
}

/// @nodoc
abstract mixin class _$ComparisonModelCopyWith<$Res>
    implements $ComparisonModelCopyWith<$Res> {
  factory _$ComparisonModelCopyWith(
          _ComparisonModel value, $Res Function(_ComparisonModel) _then) =
      __$ComparisonModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {UserStatisticsModel userStatistics,
      UserStatisticsModel friendStatistics});

  @override
  $UserStatisticsModelCopyWith<$Res> get userStatistics;
  @override
  $UserStatisticsModelCopyWith<$Res> get friendStatistics;
}

/// @nodoc
class __$ComparisonModelCopyWithImpl<$Res>
    implements _$ComparisonModelCopyWith<$Res> {
  __$ComparisonModelCopyWithImpl(this._self, this._then);

  final _ComparisonModel _self;
  final $Res Function(_ComparisonModel) _then;

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userStatistics = null,
    Object? friendStatistics = null,
  }) {
    return _then(_ComparisonModel(
      userStatistics: null == userStatistics
          ? _self.userStatistics
          : userStatistics // ignore: cast_nullable_to_non_nullable
              as UserStatisticsModel,
      friendStatistics: null == friendStatistics
          ? _self.friendStatistics
          : friendStatistics // ignore: cast_nullable_to_non_nullable
              as UserStatisticsModel,
    ));
  }

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatisticsModelCopyWith<$Res> get userStatistics {
    return $UserStatisticsModelCopyWith<$Res>(_self.userStatistics, (value) {
      return _then(_self.copyWith(userStatistics: value));
    });
  }

  /// Create a copy of ComparisonModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserStatisticsModelCopyWith<$Res> get friendStatistics {
    return $UserStatisticsModelCopyWith<$Res>(_self.friendStatistics, (value) {
      return _then(_self.copyWith(friendStatistics: value));
    });
  }
}

// dart format on
