// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'friend_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FriendModel {
  String get id;
  String get username;
  String get email;
  num get goal;
  num? get dailySteps;
  String? get imagePath;
  String get updatedAt;
  bool get isAdmin;
  CountryModel? get country;

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FriendModelCopyWith<FriendModel> get copyWith =>
      _$FriendModelCopyWithImpl<FriendModel>(this as FriendModel, _$identity);

  /// Serializes this FriendModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FriendModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin) &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, username, email, goal,
      dailySteps, imagePath, updatedAt, isAdmin, country);

  @override
  String toString() {
    return 'FriendModel(id: $id, username: $username, email: $email, goal: $goal, dailySteps: $dailySteps, imagePath: $imagePath, updatedAt: $updatedAt, isAdmin: $isAdmin, country: $country)';
  }
}

/// @nodoc
abstract mixin class $FriendModelCopyWith<$Res> {
  factory $FriendModelCopyWith(
          FriendModel value, $Res Function(FriendModel) _then) =
      _$FriendModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String username,
      String email,
      num goal,
      num? dailySteps,
      String? imagePath,
      String updatedAt,
      bool isAdmin,
      CountryModel? country});

  $CountryModelCopyWith<$Res>? get country;
}

/// @nodoc
class _$FriendModelCopyWithImpl<$Res> implements $FriendModelCopyWith<$Res> {
  _$FriendModelCopyWithImpl(this._self, this._then);

  final FriendModel _self;
  final $Res Function(FriendModel) _then;

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? email = null,
    Object? goal = null,
    Object? dailySteps = freezed,
    Object? imagePath = freezed,
    Object? updatedAt = null,
    Object? isAdmin = null,
    Object? country = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as num,
      dailySteps: freezed == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as num?,
      imagePath: freezed == imagePath
          ? _self.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      isAdmin: null == isAdmin
          ? _self.isAdmin
          : isAdmin // ignore: cast_nullable_to_non_nullable
              as bool,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as CountryModel?,
    ));
  }

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryModelCopyWith<$Res>? get country {
    if (_self.country == null) {
      return null;
    }

    return $CountryModelCopyWith<$Res>(_self.country!, (value) {
      return _then(_self.copyWith(country: value));
    });
  }
}

/// Adds pattern-matching-related methods to [FriendModel].
extension FriendModelPatterns on FriendModel {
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
    TResult Function(_FriendModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FriendModel() when $default != null:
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
    TResult Function(_FriendModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FriendModel():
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
    TResult? Function(_FriendModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FriendModel() when $default != null:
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
            String username,
            String email,
            num goal,
            num? dailySteps,
            String? imagePath,
            String updatedAt,
            bool isAdmin,
            CountryModel? country)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FriendModel() when $default != null:
        return $default(
            _that.id,
            _that.username,
            _that.email,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.updatedAt,
            _that.isAdmin,
            _that.country);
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
            String username,
            String email,
            num goal,
            num? dailySteps,
            String? imagePath,
            String updatedAt,
            bool isAdmin,
            CountryModel? country)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FriendModel():
        return $default(
            _that.id,
            _that.username,
            _that.email,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.updatedAt,
            _that.isAdmin,
            _that.country);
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
            String username,
            String email,
            num goal,
            num? dailySteps,
            String? imagePath,
            String updatedAt,
            bool isAdmin,
            CountryModel? country)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FriendModel() when $default != null:
        return $default(
            _that.id,
            _that.username,
            _that.email,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.updatedAt,
            _that.isAdmin,
            _that.country);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FriendModel extends FriendModel {
  const _FriendModel(
      {required this.id,
      required this.username,
      required this.email,
      required this.goal,
      this.dailySteps,
      this.imagePath,
      required this.updatedAt,
      this.isAdmin = false,
      this.country})
      : super._();
  factory _FriendModel.fromJson(Map<String, dynamic> json) =>
      _$FriendModelFromJson(json);

  @override
  final String id;
  @override
  final String username;
  @override
  final String email;
  @override
  final num goal;
  @override
  final num? dailySteps;
  @override
  final String? imagePath;
  @override
  final String updatedAt;
  @override
  @JsonKey()
  final bool isAdmin;
  @override
  final CountryModel? country;

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FriendModelCopyWith<_FriendModel> get copyWith =>
      __$FriendModelCopyWithImpl<_FriendModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FriendModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FriendModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isAdmin, isAdmin) || other.isAdmin == isAdmin) &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, username, email, goal,
      dailySteps, imagePath, updatedAt, isAdmin, country);

  @override
  String toString() {
    return 'FriendModel(id: $id, username: $username, email: $email, goal: $goal, dailySteps: $dailySteps, imagePath: $imagePath, updatedAt: $updatedAt, isAdmin: $isAdmin, country: $country)';
  }
}

/// @nodoc
abstract mixin class _$FriendModelCopyWith<$Res>
    implements $FriendModelCopyWith<$Res> {
  factory _$FriendModelCopyWith(
          _FriendModel value, $Res Function(_FriendModel) _then) =
      __$FriendModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String username,
      String email,
      num goal,
      num? dailySteps,
      String? imagePath,
      String updatedAt,
      bool isAdmin,
      CountryModel? country});

  @override
  $CountryModelCopyWith<$Res>? get country;
}

/// @nodoc
class __$FriendModelCopyWithImpl<$Res> implements _$FriendModelCopyWith<$Res> {
  __$FriendModelCopyWithImpl(this._self, this._then);

  final _FriendModel _self;
  final $Res Function(_FriendModel) _then;

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? email = null,
    Object? goal = null,
    Object? dailySteps = freezed,
    Object? imagePath = freezed,
    Object? updatedAt = null,
    Object? isAdmin = null,
    Object? country = freezed,
  }) {
    return _then(_FriendModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      goal: null == goal
          ? _self.goal
          : goal // ignore: cast_nullable_to_non_nullable
              as num,
      dailySteps: freezed == dailySteps
          ? _self.dailySteps
          : dailySteps // ignore: cast_nullable_to_non_nullable
              as num?,
      imagePath: freezed == imagePath
          ? _self.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      isAdmin: null == isAdmin
          ? _self.isAdmin
          : isAdmin // ignore: cast_nullable_to_non_nullable
              as bool,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as CountryModel?,
    ));
  }

  /// Create a copy of FriendModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryModelCopyWith<$Res>? get country {
    if (_self.country == null) {
      return null;
    }

    return $CountryModelCopyWith<$Res>(_self.country!, (value) {
      return _then(_self.copyWith(country: value));
    });
  }
}

// dart format on
