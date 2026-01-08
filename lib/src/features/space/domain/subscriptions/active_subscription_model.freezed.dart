// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_subscription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveSubscriptionModel {
  String get id;
  num get amount;
  String get processorSubscriptionId;
  String get status;
  String get startDate;
  String get endDate;
  String get createdAt;
  PackageModel get package;

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActiveSubscriptionModelCopyWith<ActiveSubscriptionModel> get copyWith =>
      _$ActiveSubscriptionModelCopyWithImpl<ActiveSubscriptionModel>(
          this as ActiveSubscriptionModel, _$identity);

  /// Serializes this ActiveSubscriptionModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActiveSubscriptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(
                    other.processorSubscriptionId, processorSubscriptionId) ||
                other.processorSubscriptionId == processorSubscriptionId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.package, package) || other.package == package));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, amount,
      processorSubscriptionId, status, startDate, endDate, createdAt, package);

  @override
  String toString() {
    return 'ActiveSubscriptionModel(id: $id, amount: $amount, processorSubscriptionId: $processorSubscriptionId, status: $status, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, package: $package)';
  }
}

/// @nodoc
abstract mixin class $ActiveSubscriptionModelCopyWith<$Res> {
  factory $ActiveSubscriptionModelCopyWith(ActiveSubscriptionModel value,
          $Res Function(ActiveSubscriptionModel) _then) =
      _$ActiveSubscriptionModelCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      num amount,
      String processorSubscriptionId,
      String status,
      String startDate,
      String endDate,
      String createdAt,
      PackageModel package});

  $PackageModelCopyWith<$Res> get package;
}

/// @nodoc
class _$ActiveSubscriptionModelCopyWithImpl<$Res>
    implements $ActiveSubscriptionModelCopyWith<$Res> {
  _$ActiveSubscriptionModelCopyWithImpl(this._self, this._then);

  final ActiveSubscriptionModel _self;
  final $Res Function(ActiveSubscriptionModel) _then;

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? processorSubscriptionId = null,
    Object? status = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? package = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      processorSubscriptionId: null == processorSubscriptionId
          ? _self.processorSubscriptionId
          : processorSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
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
      package: null == package
          ? _self.package
          : package // ignore: cast_nullable_to_non_nullable
              as PackageModel,
    ));
  }

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PackageModelCopyWith<$Res> get package {
    return $PackageModelCopyWith<$Res>(_self.package, (value) {
      return _then(_self.copyWith(package: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ActiveSubscriptionModel].
extension ActiveSubscriptionModelPatterns on ActiveSubscriptionModel {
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
    TResult Function(_ActiveSubscriptionModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel() when $default != null:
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
    TResult Function(_ActiveSubscriptionModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel():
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
    TResult? Function(_ActiveSubscriptionModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel() when $default != null:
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
            num amount,
            String processorSubscriptionId,
            String status,
            String startDate,
            String endDate,
            String createdAt,
            PackageModel package)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel() when $default != null:
        return $default(
            _that.id,
            _that.amount,
            _that.processorSubscriptionId,
            _that.status,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.package);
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
            num amount,
            String processorSubscriptionId,
            String status,
            String startDate,
            String endDate,
            String createdAt,
            PackageModel package)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel():
        return $default(
            _that.id,
            _that.amount,
            _that.processorSubscriptionId,
            _that.status,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.package);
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
            num amount,
            String processorSubscriptionId,
            String status,
            String startDate,
            String endDate,
            String createdAt,
            PackageModel package)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ActiveSubscriptionModel() when $default != null:
        return $default(
            _that.id,
            _that.amount,
            _that.processorSubscriptionId,
            _that.status,
            _that.startDate,
            _that.endDate,
            _that.createdAt,
            _that.package);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ActiveSubscriptionModel implements ActiveSubscriptionModel {
  const _ActiveSubscriptionModel(
      {required this.id,
      required this.amount,
      required this.processorSubscriptionId,
      required this.status,
      required this.startDate,
      required this.endDate,
      required this.createdAt,
      required this.package});
  factory _ActiveSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$ActiveSubscriptionModelFromJson(json);

  @override
  final String id;
  @override
  final num amount;
  @override
  final String processorSubscriptionId;
  @override
  final String status;
  @override
  final String startDate;
  @override
  final String endDate;
  @override
  final String createdAt;
  @override
  final PackageModel package;

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActiveSubscriptionModelCopyWith<_ActiveSubscriptionModel> get copyWith =>
      __$ActiveSubscriptionModelCopyWithImpl<_ActiveSubscriptionModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActiveSubscriptionModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActiveSubscriptionModel &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(
                    other.processorSubscriptionId, processorSubscriptionId) ||
                other.processorSubscriptionId == processorSubscriptionId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.package, package) || other.package == package));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, amount,
      processorSubscriptionId, status, startDate, endDate, createdAt, package);

  @override
  String toString() {
    return 'ActiveSubscriptionModel(id: $id, amount: $amount, processorSubscriptionId: $processorSubscriptionId, status: $status, startDate: $startDate, endDate: $endDate, createdAt: $createdAt, package: $package)';
  }
}

/// @nodoc
abstract mixin class _$ActiveSubscriptionModelCopyWith<$Res>
    implements $ActiveSubscriptionModelCopyWith<$Res> {
  factory _$ActiveSubscriptionModelCopyWith(_ActiveSubscriptionModel value,
          $Res Function(_ActiveSubscriptionModel) _then) =
      __$ActiveSubscriptionModelCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      num amount,
      String processorSubscriptionId,
      String status,
      String startDate,
      String endDate,
      String createdAt,
      PackageModel package});

  @override
  $PackageModelCopyWith<$Res> get package;
}

/// @nodoc
class __$ActiveSubscriptionModelCopyWithImpl<$Res>
    implements _$ActiveSubscriptionModelCopyWith<$Res> {
  __$ActiveSubscriptionModelCopyWithImpl(this._self, this._then);

  final _ActiveSubscriptionModel _self;
  final $Res Function(_ActiveSubscriptionModel) _then;

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? amount = null,
    Object? processorSubscriptionId = null,
    Object? status = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? createdAt = null,
    Object? package = null,
  }) {
    return _then(_ActiveSubscriptionModel(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _self.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as num,
      processorSubscriptionId: null == processorSubscriptionId
          ? _self.processorSubscriptionId
          : processorSubscriptionId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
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
      package: null == package
          ? _self.package
          : package // ignore: cast_nullable_to_non_nullable
              as PackageModel,
    ));
  }

  /// Create a copy of ActiveSubscriptionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PackageModelCopyWith<$Res> get package {
    return $PackageModelCopyWith<$Res>(_self.package, (value) {
      return _then(_self.copyWith(package: value));
    });
  }
}

// dart format on
