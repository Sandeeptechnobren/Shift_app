// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberHistoryModel {
  List<FriendModel> get members;
  PaginationMetadataModel get meta;

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MemberHistoryModelCopyWith<MemberHistoryModel> get copyWith =>
      _$MemberHistoryModelCopyWithImpl<MemberHistoryModel>(
          this as MemberHistoryModel, _$identity);

  /// Serializes this MemberHistoryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberHistoryModel &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(members), meta);

  @override
  String toString() {
    return 'MemberHistoryModel(members: $members, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class $MemberHistoryModelCopyWith<$Res> {
  factory $MemberHistoryModelCopyWith(
          MemberHistoryModel value, $Res Function(MemberHistoryModel) _then) =
      _$MemberHistoryModelCopyWithImpl;
  @useResult
  $Res call({List<FriendModel> members, PaginationMetadataModel meta});

  $PaginationMetadataModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$MemberHistoryModelCopyWithImpl<$Res>
    implements $MemberHistoryModelCopyWith<$Res> {
  _$MemberHistoryModelCopyWithImpl(this._self, this._then);

  final MemberHistoryModel _self;
  final $Res Function(MemberHistoryModel) _then;

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = null,
    Object? meta = null,
  }) {
    return _then(_self.copyWith(
      members: null == members
          ? _self.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<FriendModel>,
      meta: null == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<$Res> get meta {
    return $PaginationMetadataModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [MemberHistoryModel].
extension MemberHistoryModelPatterns on MemberHistoryModel {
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
    TResult Function(_MemberHistoryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel() when $default != null:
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
    TResult Function(_MemberHistoryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel():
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
    TResult? Function(_MemberHistoryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel() when $default != null:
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
    TResult Function(List<FriendModel> members, PaginationMetadataModel meta)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel() when $default != null:
        return $default(_that.members, _that.meta);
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
    TResult Function(List<FriendModel> members, PaginationMetadataModel meta)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel():
        return $default(_that.members, _that.meta);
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
    TResult? Function(List<FriendModel> members, PaginationMetadataModel meta)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MemberHistoryModel() when $default != null:
        return $default(_that.members, _that.meta);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MemberHistoryModel extends MemberHistoryModel {
  const _MemberHistoryModel(
      {required final List<FriendModel> members, required this.meta})
      : _members = members,
        super._();
  factory _MemberHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$MemberHistoryModelFromJson(json);

  final List<FriendModel> _members;
  @override
  List<FriendModel> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  @override
  final PaginationMetadataModel meta;

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MemberHistoryModelCopyWith<_MemberHistoryModel> get copyWith =>
      __$MemberHistoryModelCopyWithImpl<_MemberHistoryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MemberHistoryModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MemberHistoryModel &&
            const DeepCollectionEquality().equals(other._members, _members) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_members), meta);

  @override
  String toString() {
    return 'MemberHistoryModel(members: $members, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class _$MemberHistoryModelCopyWith<$Res>
    implements $MemberHistoryModelCopyWith<$Res> {
  factory _$MemberHistoryModelCopyWith(
          _MemberHistoryModel value, $Res Function(_MemberHistoryModel) _then) =
      __$MemberHistoryModelCopyWithImpl;
  @override
  @useResult
  $Res call({List<FriendModel> members, PaginationMetadataModel meta});

  @override
  $PaginationMetadataModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$MemberHistoryModelCopyWithImpl<$Res>
    implements _$MemberHistoryModelCopyWith<$Res> {
  __$MemberHistoryModelCopyWithImpl(this._self, this._then);

  final _MemberHistoryModel _self;
  final $Res Function(_MemberHistoryModel) _then;

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? members = null,
    Object? meta = null,
  }) {
    return _then(_MemberHistoryModel(
      members: null == members
          ? _self._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<FriendModel>,
      meta: null == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of MemberHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<$Res> get meta {
    return $PaginationMetadataModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

// dart format on
