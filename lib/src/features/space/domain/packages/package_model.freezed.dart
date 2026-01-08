// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'package_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PackageModel {
  String get id;
  String get name;
  num get amount;
  String get duration;
  String get imageUrl;
  List<String> get descriptions;
  String get status;
  String get currentPrice;
  bool get hasDiscount;
  String get createdAt;

  /// Create a copy of PackageModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PackageModelCopyWith<PackageModel> get copyWith =>
      _$PackageModelCopyWithImpl<PackageModel>(
          this as PackageModel, _$identity);

  /// Serializes this PackageModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PackageModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality()
                .equals(other.descriptions, descriptions) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.hasDiscount, hasDiscount) ||
                other.hasDiscount == hasDiscount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      amount,
      duration,
      imageUrl,
      const DeepCollectionEquality().hash(descriptions),
      status,
      currentPrice,
      hasDiscount,
      createdAt);

  @override
  String toString() {
    return 'PackageModel(id: $id, name: $name, amount: $amount, duration: $duration, imageUrl: $imageUrl, descriptions: $descriptions, status: $status, currentPrice: $currentPrice, hasDiscount: $hasDiscount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $PackageModelCopyWith<$Res> {
  factory $PackageModelCopyWith(
          PackageModel value, $Res Function(PackageModel) _then) =
      _$PackageModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      num amount,
      String duration,
      String imageUrl,
      List<String> descriptions,
      String status,
      String currentPrice,
      bool hasDiscount,
      String createdAt});
}

/// @nodoc
class _$PackageModelCopyWithImpl<$Res> implements $PackageModelCopyWith<$Res> {
  _$PackageModelCopyWithImpl(this._self, this._then);

  final PackageModel _self;
  final $Res Function(PackageModel) _then;

  /// Create a copy of PackageModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? amount = null,
    Object? duration = null,
    Object? imageUrl = null,
    Object? descriptions = null,
    Object? status = null,
    Object? currentPrice = null,
    Object? hasDiscount = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      descriptions: null == descriptions
          ? _self.descriptions
          : descriptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as String,
      hasDiscount: null == hasDiscount
          ? _self.hasDiscount
          : hasDiscount // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [PackageModel].
extension PackageModelPatterns on PackageModel {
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
    TResult Function(_PackageModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PackageModel() when $default != null:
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
    TResult Function(_PackageModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PackageModel():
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
    TResult? Function(_PackageModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PackageModel() when $default != null:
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
            String name,
            num amount,
            String duration,
            String imageUrl,
            List<String> descriptions,
            String status,
            String currentPrice,
            bool hasDiscount,
            String createdAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PackageModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.amount,
            _that.duration,
            _that.imageUrl,
            _that.descriptions,
            _that.status,
            _that.currentPrice,
            _that.hasDiscount,
            _that.createdAt);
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
            String name,
            num amount,
            String duration,
            String imageUrl,
            List<String> descriptions,
            String status,
            String currentPrice,
            bool hasDiscount,
            String createdAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PackageModel():
        return $default(
            _that.id,
            _that.name,
            _that.amount,
            _that.duration,
            _that.imageUrl,
            _that.descriptions,
            _that.status,
            _that.currentPrice,
            _that.hasDiscount,
            _that.createdAt);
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
            String name,
            num amount,
            String duration,
            String imageUrl,
            List<String> descriptions,
            String status,
            String currentPrice,
            bool hasDiscount,
            String createdAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PackageModel() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.amount,
            _that.duration,
            _that.imageUrl,
            _that.descriptions,
            _that.status,
            _that.currentPrice,
            _that.hasDiscount,
            _that.createdAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PackageModel extends PackageModel {
  const _PackageModel(
      {required this.id,
      required this.name,
      required this.amount,
      required this.duration,
      required this.imageUrl,
      required final List<String> descriptions,
      required this.status,
      required this.currentPrice,
      required this.hasDiscount,
      required this.createdAt})
      : _descriptions = descriptions,
        super._();
  factory _PackageModel.fromJson(Map<String, dynamic> json) =>
      _$PackageModelFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final num amount;
  @override
  final String duration;
  @override
  final String imageUrl;
  final List<String> _descriptions;
  @override
  List<String> get descriptions {
    if (_descriptions is EqualUnmodifiableListView) return _descriptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_descriptions);
  }

  @override
  final String status;
  @override
  final String currentPrice;
  @override
  final bool hasDiscount;
  @override
  final String createdAt;

  /// Create a copy of PackageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PackageModelCopyWith<_PackageModel> get copyWith =>
      __$PackageModelCopyWithImpl<_PackageModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PackageModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PackageModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality()
                .equals(other._descriptions, _descriptions) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentPrice, currentPrice) ||
                other.currentPrice == currentPrice) &&
            (identical(other.hasDiscount, hasDiscount) ||
                other.hasDiscount == hasDiscount) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      amount,
      duration,
      imageUrl,
      const DeepCollectionEquality().hash(_descriptions),
      status,
      currentPrice,
      hasDiscount,
      createdAt);

  @override
  String toString() {
    return 'PackageModel(id: $id, name: $name, amount: $amount, duration: $duration, imageUrl: $imageUrl, descriptions: $descriptions, status: $status, currentPrice: $currentPrice, hasDiscount: $hasDiscount, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$PackageModelCopyWith<$Res>
    implements $PackageModelCopyWith<$Res> {
  factory _$PackageModelCopyWith(
          _PackageModel value, $Res Function(_PackageModel) _then) =
      __$PackageModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      num amount,
      String duration,
      String imageUrl,
      List<String> descriptions,
      String status,
      String currentPrice,
      bool hasDiscount,
      String createdAt});
}

/// @nodoc
class __$PackageModelCopyWithImpl<$Res>
    implements _$PackageModelCopyWith<$Res> {
  __$PackageModelCopyWithImpl(this._self, this._then);

  final _PackageModel _self;
  final $Res Function(_PackageModel) _then;

  /// Create a copy of PackageModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? amount = null,
    Object? duration = null,
    Object? imageUrl = null,
    Object? descriptions = null,
    Object? status = null,
    Object? currentPrice = null,
    Object? hasDiscount = null,
    Object? createdAt = null,
  }) {
    return _then(_PackageModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      duration: null == duration
          ? _self.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: null == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String,
      descriptions: null == descriptions
          ? _self._descriptions
          : descriptions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentPrice: null == currentPrice
          ? _self.currentPrice
          : currentPrice // ignore: cast_nullable_to_non_nullable
              as String,
      hasDiscount: null == hasDiscount
          ? _self.hasDiscount
          : hasDiscount // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
