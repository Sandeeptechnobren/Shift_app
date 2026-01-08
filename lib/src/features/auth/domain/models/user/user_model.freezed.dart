// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {
  String get id;
  String get username;
  String? get firstname;
  String? get lastname;
  String get email;
  GenderModel get gender;
  AgeRangeModel get ageGroup;
  num get goal;
  num? get dailySteps;
  String? get imagePath;
  String? get referralUrl;
  CountryModel? get country;
  bool? get hasJoinedChallenge;
  List<ActiveSubscriptionModel>? get activeSubscriptions;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<UserModel> get copyWith =>
      _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstname, firstname) ||
                other.firstname == firstname) &&
            (identical(other.lastname, lastname) ||
                other.lastname == lastname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.ageGroup, ageGroup) ||
                other.ageGroup == ageGroup) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.referralUrl, referralUrl) ||
                other.referralUrl == referralUrl) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.hasJoinedChallenge, hasJoinedChallenge) ||
                other.hasJoinedChallenge == hasJoinedChallenge) &&
            const DeepCollectionEquality()
                .equals(other.activeSubscriptions, activeSubscriptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      username,
      firstname,
      lastname,
      email,
      gender,
      ageGroup,
      goal,
      dailySteps,
      imagePath,
      referralUrl,
      country,
      hasJoinedChallenge,
      const DeepCollectionEquality().hash(activeSubscriptions));

  @override
  String toString() {
    return 'UserModel(id: $id, username: $username, firstname: $firstname, lastname: $lastname, email: $email, gender: $gender, ageGroup: $ageGroup, goal: $goal, dailySteps: $dailySteps, imagePath: $imagePath, referralUrl: $referralUrl, country: $country, hasJoinedChallenge: $hasJoinedChallenge, activeSubscriptions: $activeSubscriptions)';
  }
}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) =
      _$UserModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String username,
      String? firstname,
      String? lastname,
      String email,
      GenderModel gender,
      AgeRangeModel ageGroup,
      num goal,
      num? dailySteps,
      String? imagePath,
      String? referralUrl,
      CountryModel? country,
      bool? hasJoinedChallenge,
      List<ActiveSubscriptionModel>? activeSubscriptions});

  $GenderModelCopyWith<$Res> get gender;
  $AgeRangeModelCopyWith<$Res> get ageGroup;
  $CountryModelCopyWith<$Res>? get country;
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res> implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? firstname = freezed,
    Object? lastname = freezed,
    Object? email = null,
    Object? gender = null,
    Object? ageGroup = null,
    Object? goal = null,
    Object? dailySteps = freezed,
    Object? imagePath = freezed,
    Object? referralUrl = freezed,
    Object? country = freezed,
    Object? hasJoinedChallenge = freezed,
    Object? activeSubscriptions = freezed,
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
      firstname: freezed == firstname
          ? _self.firstname
          : firstname // ignore: cast_nullable_to_non_nullable
              as String?,
      lastname: freezed == lastname
          ? _self.lastname
          : lastname // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as GenderModel,
      ageGroup: null == ageGroup
          ? _self.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as AgeRangeModel,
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
      referralUrl: freezed == referralUrl
          ? _self.referralUrl
          : referralUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as CountryModel?,
      hasJoinedChallenge: freezed == hasJoinedChallenge
          ? _self.hasJoinedChallenge
          : hasJoinedChallenge // ignore: cast_nullable_to_non_nullable
              as bool?,
      activeSubscriptions: freezed == activeSubscriptions
          ? _self.activeSubscriptions
          : activeSubscriptions // ignore: cast_nullable_to_non_nullable
              as List<ActiveSubscriptionModel>?,
    ));
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GenderModelCopyWith<$Res> get gender {
    return $GenderModelCopyWith<$Res>(_self.gender, (value) {
      return _then(_self.copyWith(gender: value));
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AgeRangeModelCopyWith<$Res> get ageGroup {
    return $AgeRangeModelCopyWith<$Res>(_self.ageGroup, (value) {
      return _then(_self.copyWith(ageGroup: value));
    });
  }

  /// Create a copy of UserModel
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

/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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
    TResult Function(_UserModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
    TResult Function(_UserModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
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
    TResult? Function(_UserModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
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
            String? firstname,
            String? lastname,
            String email,
            GenderModel gender,
            AgeRangeModel ageGroup,
            num goal,
            num? dailySteps,
            String? imagePath,
            String? referralUrl,
            CountryModel? country,
            bool? hasJoinedChallenge,
            List<ActiveSubscriptionModel>? activeSubscriptions)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.id,
            _that.username,
            _that.firstname,
            _that.lastname,
            _that.email,
            _that.gender,
            _that.ageGroup,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.referralUrl,
            _that.country,
            _that.hasJoinedChallenge,
            _that.activeSubscriptions);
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
            String? firstname,
            String? lastname,
            String email,
            GenderModel gender,
            AgeRangeModel ageGroup,
            num goal,
            num? dailySteps,
            String? imagePath,
            String? referralUrl,
            CountryModel? country,
            bool? hasJoinedChallenge,
            List<ActiveSubscriptionModel>? activeSubscriptions)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel():
        return $default(
            _that.id,
            _that.username,
            _that.firstname,
            _that.lastname,
            _that.email,
            _that.gender,
            _that.ageGroup,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.referralUrl,
            _that.country,
            _that.hasJoinedChallenge,
            _that.activeSubscriptions);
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
            String? firstname,
            String? lastname,
            String email,
            GenderModel gender,
            AgeRangeModel ageGroup,
            num goal,
            num? dailySteps,
            String? imagePath,
            String? referralUrl,
            CountryModel? country,
            bool? hasJoinedChallenge,
            List<ActiveSubscriptionModel>? activeSubscriptions)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _UserModel() when $default != null:
        return $default(
            _that.id,
            _that.username,
            _that.firstname,
            _that.lastname,
            _that.email,
            _that.gender,
            _that.ageGroup,
            _that.goal,
            _that.dailySteps,
            _that.imagePath,
            _that.referralUrl,
            _that.country,
            _that.hasJoinedChallenge,
            _that.activeSubscriptions);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _UserModel extends UserModel {
  const _UserModel(
      {required this.id,
      required this.username,
      this.firstname,
      this.lastname,
      required this.email,
      required this.gender,
      required this.ageGroup,
      required this.goal,
      this.dailySteps,
      this.imagePath,
      this.referralUrl,
      this.country,
      this.hasJoinedChallenge,
      final List<ActiveSubscriptionModel>? activeSubscriptions})
      : _activeSubscriptions = activeSubscriptions,
        super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  final String id;
  @override
  final String username;
  @override
  final String? firstname;
  @override
  final String? lastname;
  @override
  final String email;
  @override
  final GenderModel gender;
  @override
  final AgeRangeModel ageGroup;
  @override
  final num goal;
  @override
  final num? dailySteps;
  @override
  final String? imagePath;
  @override
  final String? referralUrl;
  @override
  final CountryModel? country;
  @override
  final bool? hasJoinedChallenge;
  final List<ActiveSubscriptionModel>? _activeSubscriptions;
  @override
  List<ActiveSubscriptionModel>? get activeSubscriptions {
    final value = _activeSubscriptions;
    if (value == null) return null;
    if (_activeSubscriptions is EqualUnmodifiableListView)
      return _activeSubscriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserModelCopyWith<_UserModel> get copyWith =>
      __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UserModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstname, firstname) ||
                other.firstname == firstname) &&
            (identical(other.lastname, lastname) ||
                other.lastname == lastname) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.ageGroup, ageGroup) ||
                other.ageGroup == ageGroup) &&
            (identical(other.goal, goal) || other.goal == goal) &&
            (identical(other.dailySteps, dailySteps) ||
                other.dailySteps == dailySteps) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.referralUrl, referralUrl) ||
                other.referralUrl == referralUrl) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.hasJoinedChallenge, hasJoinedChallenge) ||
                other.hasJoinedChallenge == hasJoinedChallenge) &&
            const DeepCollectionEquality()
                .equals(other._activeSubscriptions, _activeSubscriptions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      username,
      firstname,
      lastname,
      email,
      gender,
      ageGroup,
      goal,
      dailySteps,
      imagePath,
      referralUrl,
      country,
      hasJoinedChallenge,
      const DeepCollectionEquality().hash(_activeSubscriptions));

  @override
  String toString() {
    return 'UserModel(id: $id, username: $username, firstname: $firstname, lastname: $lastname, email: $email, gender: $gender, ageGroup: $ageGroup, goal: $goal, dailySteps: $dailySteps, imagePath: $imagePath, referralUrl: $referralUrl, country: $country, hasJoinedChallenge: $hasJoinedChallenge, activeSubscriptions: $activeSubscriptions)';
  }
}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(
          _UserModel value, $Res Function(_UserModel) _then) =
      __$UserModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String username,
      String? firstname,
      String? lastname,
      String email,
      GenderModel gender,
      AgeRangeModel ageGroup,
      num goal,
      num? dailySteps,
      String? imagePath,
      String? referralUrl,
      CountryModel? country,
      bool? hasJoinedChallenge,
      List<ActiveSubscriptionModel>? activeSubscriptions});

  @override
  $GenderModelCopyWith<$Res> get gender;
  @override
  $AgeRangeModelCopyWith<$Res> get ageGroup;
  @override
  $CountryModelCopyWith<$Res>? get country;
}

/// @nodoc
class __$UserModelCopyWithImpl<$Res> implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? firstname = freezed,
    Object? lastname = freezed,
    Object? email = null,
    Object? gender = null,
    Object? ageGroup = null,
    Object? goal = null,
    Object? dailySteps = freezed,
    Object? imagePath = freezed,
    Object? referralUrl = freezed,
    Object? country = freezed,
    Object? hasJoinedChallenge = freezed,
    Object? activeSubscriptions = freezed,
  }) {
    return _then(_UserModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      firstname: freezed == firstname
          ? _self.firstname
          : firstname // ignore: cast_nullable_to_non_nullable
              as String?,
      lastname: freezed == lastname
          ? _self.lastname
          : lastname // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      gender: null == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as GenderModel,
      ageGroup: null == ageGroup
          ? _self.ageGroup
          : ageGroup // ignore: cast_nullable_to_non_nullable
              as AgeRangeModel,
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
      referralUrl: freezed == referralUrl
          ? _self.referralUrl
          : referralUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as CountryModel?,
      hasJoinedChallenge: freezed == hasJoinedChallenge
          ? _self.hasJoinedChallenge
          : hasJoinedChallenge // ignore: cast_nullable_to_non_nullable
              as bool?,
      activeSubscriptions: freezed == activeSubscriptions
          ? _self._activeSubscriptions
          : activeSubscriptions // ignore: cast_nullable_to_non_nullable
              as List<ActiveSubscriptionModel>?,
    ));
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $GenderModelCopyWith<$Res> get gender {
    return $GenderModelCopyWith<$Res>(_self.gender, (value) {
      return _then(_self.copyWith(gender: value));
    });
  }

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AgeRangeModelCopyWith<$Res> get ageGroup {
    return $AgeRangeModelCopyWith<$Res>(_self.ageGroup, (value) {
      return _then(_self.copyWith(ageGroup: value));
    });
  }

  /// Create a copy of UserModel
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
