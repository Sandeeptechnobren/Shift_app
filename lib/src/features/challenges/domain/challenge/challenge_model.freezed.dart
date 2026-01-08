// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'challenge_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChallengeModel {
  String get id;
  String get title;
  String get description;
  String get imageUrl;
  String get startDate;
  String get endDate;
  String get createdAt;
  bool get locked;
  List<LevelModel> get levels;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChallengeModelCopyWith<ChallengeModel> get copyWith =>
      _$ChallengeModelCopyWithImpl<ChallengeModel>(
          this as ChallengeModel, _$identity);

  /// Serializes this ChallengeModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChallengeModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.locked, locked) || other.locked == locked) &&
            const DeepCollectionEquality().equals(other.levels, levels));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      imageUrl,
      startDate,
      endDate,
      createdAt,
      locked,
      const DeepCollectionEquality().hash(levels));

  @override
  String toString() {
    return 'ChallengeModel(id: $id, title: $title, description: $description, imageUrl: $imageUrl, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, locked: $locked, levels: $levels)';
  }
}

/// @nodoc
abstract mixin class $ChallengeModelCopyWith<$Res> {
  factory $ChallengeModelCopyWith(
          ChallengeModel value, $Res Function(ChallengeModel) _then) =
      _$ChallengeModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String imageUrl,
      String startDate,
      String endDate,
      String createdAt,
      bool locked,
      List<LevelModel> levels});
}

/// @nodoc
class _$ChallengeModelCopyWithImpl<$Res>
    implements $ChallengeModelCopyWith<$Res> {
  _$ChallengeModelCopyWithImpl(this._self, this._then);

  final ChallengeModel _self;
  final $Res Function(ChallengeModel) _then;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? locked = null,
    Object? levels = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      locked: null == locked
          ? _self.locked
          : locked // ignore: cast_nullable_to_non_nullable
              as bool,
      levels: null == levels
          ? _self.levels
          : levels // ignore: cast_nullable_to_non_nullable
              as List<LevelModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ChallengeModel].
extension ChallengeModelPatterns on ChallengeModel {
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
    TResult Function(_ChallengeModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel() when $default != null:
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
    TResult Function(_ChallengeModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel():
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
    TResult? Function(_ChallengeModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel() when $default != null:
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
            String title,
            String description,
            String imageUrl,
            String startDate,
            String endDate,
            String createdAt,
            bool locked,
            List<LevelModel> levels)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.imageUrl,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.locked,
            _that.levels);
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
            String title,
            String description,
            String imageUrl,
            String startDate,
            String endDate,
            String createdAt,
            bool locked,
            List<LevelModel> levels)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel():
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.imageUrl,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.locked,
            _that.levels);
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
            String title,
            String description,
            String imageUrl,
            String startDate,
            String endDate,
            String createdAt,
            bool locked,
            List<LevelModel> levels)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ChallengeModel() when $default != null:
        return $default(
            _that.id,
            _that.title,
            _that.description,
            _that.imageUrl,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.locked,
            _that.levels);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ChallengeModel extends ChallengeModel {
  const _ChallengeModel(
      {required this.id,
      required this.title,
      required this.description,
      required this.imageUrl,
      required this.startDate,
      required this.endDate,
      required this.createdAt,
      required this.locked,
      required final List<LevelModel> levels})
      : _levels = levels,
        super._();
  factory _ChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeModelFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String imageUrl;
  @override
  final String startDate;
  @override
  final String endDate;
  @override
  final String createdAt;
  @override
  final bool locked;
  final List<LevelModel> _levels;
  @override
  List<LevelModel> get levels {
    if (_levels is EqualUnmodifiableListView) return _levels;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_levels);
  }

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ChallengeModelCopyWith<_ChallengeModel> get copyWith =>
      __$ChallengeModelCopyWithImpl<_ChallengeModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ChallengeModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ChallengeModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.locked, locked) || other.locked == locked) &&
            const DeepCollectionEquality().equals(other._levels, _levels));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      description,
      imageUrl,
      startDate,
      endDate,
      createdAt,
      locked,
      const DeepCollectionEquality().hash(_levels));

  @override
  String toString() {
    return 'ChallengeModel(id: $id, title: $title, description: $description, imageUrl: $imageUrl, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, locked: $locked, levels: $levels)';
  }
}

/// @nodoc
abstract mixin class _$ChallengeModelCopyWith<$Res>
    implements $ChallengeModelCopyWith<$Res> {
  factory _$ChallengeModelCopyWith(
          _ChallengeModel value, $Res Function(_ChallengeModel) _then) =
      __$ChallengeModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String description,
      String imageUrl,
      String startDate,
      String endDate,
      String createdAt,
      bool locked,
      List<LevelModel> levels});
}

/// @nodoc
class __$ChallengeModelCopyWithImpl<$Res>
    implements _$ChallengeModelCopyWith<$Res> {
  __$ChallengeModelCopyWithImpl(this._self, this._then);

  final _ChallengeModel _self;
  final $Res Function(_ChallengeModel) _then;

  /// Create a copy of ChallengeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? imageUrl = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? locked = null,
    Object? levels = null,
  }) {
    return _then(_ChallengeModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      locked: null == locked
          ? _self.locked
          : locked // ignore: cast_nullable_to_non_nullable
              as bool,
      levels: null == levels
          ? _self._levels
          : levels // ignore: cast_nullable_to_non_nullable
              as List<LevelModel>,
    ));
  }
}

// dart format on
