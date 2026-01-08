// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pagination_metadata_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaginationMetadataModel {
  int get totalItems;
  int get currentPage;
  int get totalPages;
  int get pageSize;

  /// Create a copy of PaginationMetadataModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<PaginationMetadataModel> get copyWith =>
      _$PaginationMetadataModelCopyWithImpl<PaginationMetadataModel>(
          this as PaginationMetadataModel, _$identity);

  /// Serializes this PaginationMetadataModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaginationMetadataModel &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalItems, currentPage, totalPages, pageSize);

  @override
  String toString() {
    return 'PaginationMetadataModel(totalItems: $totalItems, currentPage: $currentPage, totalPages: $totalPages, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class $PaginationMetadataModelCopyWith<$Res> {
  factory $PaginationMetadataModelCopyWith(PaginationMetadataModel value,
          $Res Function(PaginationMetadataModel) _then) =
      _$PaginationMetadataModelCopyWithImpl;
  @useResult
  $Res call({int totalItems, int currentPage, int totalPages, int pageSize});
}

/// @nodoc
class _$PaginationMetadataModelCopyWithImpl<$Res>
    implements $PaginationMetadataModelCopyWith<$Res> {
  _$PaginationMetadataModelCopyWithImpl(this._self, this._then);

  final PaginationMetadataModel _self;
  final $Res Function(PaginationMetadataModel) _then;

  /// Create a copy of PaginationMetadataModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? currentPage = null,
    Object? totalPages = null,
    Object? pageSize = null,
  }) {
    return _then(_self.copyWith(
      totalItems: null == totalItems
          ? _self.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _self.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PaginationMetadataModel].
extension PaginationMetadataModelPatterns on PaginationMetadataModel {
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
    TResult Function(_PaginationMetadataModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel() when $default != null:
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
    TResult Function(_PaginationMetadataModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel():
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
    TResult? Function(_PaginationMetadataModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel() when $default != null:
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
            int totalItems, int currentPage, int totalPages, int pageSize)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel() when $default != null:
        return $default(_that.totalItems, _that.currentPage, _that.totalPages,
            _that.pageSize);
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
            int totalItems, int currentPage, int totalPages, int pageSize)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel():
        return $default(_that.totalItems, _that.currentPage, _that.totalPages,
            _that.pageSize);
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
            int totalItems, int currentPage, int totalPages, int pageSize)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PaginationMetadataModel() when $default != null:
        return $default(_that.totalItems, _that.currentPage, _that.totalPages,
            _that.pageSize);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PaginationMetadataModel extends PaginationMetadataModel {
  const _PaginationMetadataModel(
      {required this.totalItems,
      required this.currentPage,
      required this.totalPages,
      required this.pageSize})
      : super._();
  factory _PaginationMetadataModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationMetadataModelFromJson(json);

  @override
  final int totalItems;
  @override
  final int currentPage;
  @override
  final int totalPages;
  @override
  final int pageSize;

  /// Create a copy of PaginationMetadataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PaginationMetadataModelCopyWith<_PaginationMetadataModel> get copyWith =>
      __$PaginationMetadataModelCopyWithImpl<_PaginationMetadataModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PaginationMetadataModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PaginationMetadataModel &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalItems, currentPage, totalPages, pageSize);

  @override
  String toString() {
    return 'PaginationMetadataModel(totalItems: $totalItems, currentPage: $currentPage, totalPages: $totalPages, pageSize: $pageSize)';
  }
}

/// @nodoc
abstract mixin class _$PaginationMetadataModelCopyWith<$Res>
    implements $PaginationMetadataModelCopyWith<$Res> {
  factory _$PaginationMetadataModelCopyWith(_PaginationMetadataModel value,
          $Res Function(_PaginationMetadataModel) _then) =
      __$PaginationMetadataModelCopyWithImpl;
  @override
  @useResult
  $Res call({int totalItems, int currentPage, int totalPages, int pageSize});
}

/// @nodoc
class __$PaginationMetadataModelCopyWithImpl<$Res>
    implements _$PaginationMetadataModelCopyWith<$Res> {
  __$PaginationMetadataModelCopyWithImpl(this._self, this._then);

  final _PaginationMetadataModel _self;
  final $Res Function(_PaginationMetadataModel) _then;

  /// Create a copy of PaginationMetadataModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? totalItems = null,
    Object? currentPage = null,
    Object? totalPages = null,
    Object? pageSize = null,
  }) {
    return _then(_PaginationMetadataModel(
      totalItems: null == totalItems
          ? _self.totalItems
          : totalItems // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _self.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _self.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      pageSize: null == pageSize
          ? _self.pageSize
          : pageSize // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
