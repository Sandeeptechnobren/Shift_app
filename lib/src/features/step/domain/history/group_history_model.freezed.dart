// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupHistoryModel {
  List<GroupModel> get groups;
  PaginationMetadataModel get metadata;

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GroupHistoryModelCopyWith<GroupHistoryModel> get copyWith =>
      _$GroupHistoryModelCopyWithImpl<GroupHistoryModel>(
          this as GroupHistoryModel, _$identity);

  /// Serializes this GroupHistoryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GroupHistoryModel &&
            const DeepCollectionEquality().equals(other.groups, groups) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(groups), metadata);

  @override
  String toString() {
    return 'GroupHistoryModel(groups: $groups, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class $GroupHistoryModelCopyWith<$Res> {
  factory $GroupHistoryModelCopyWith(
          GroupHistoryModel value, $Res Function(GroupHistoryModel) _then) =
      _$GroupHistoryModelCopyWithImpl;
  @useResult
  $Res call({List<GroupModel> groups, PaginationMetadataModel metadata});

  $PaginationMetadataModelCopyWith<$Res> get metadata;
}

/// @nodoc
class _$GroupHistoryModelCopyWithImpl<$Res>
    implements $GroupHistoryModelCopyWith<$Res> {
  _$GroupHistoryModelCopyWithImpl(this._self, this._then);

  final GroupHistoryModel _self;
  final $Res Function(GroupHistoryModel) _then;

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? groups = null,
    Object? metadata = null,
  }) {
    return _then(_self.copyWith(
      groups: null == groups
          ? _self.groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<GroupModel>,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<$Res> get metadata {
    return $PaginationMetadataModelCopyWith<$Res>(_self.metadata, (value) {
      return _then(_self.copyWith(metadata: value));
    });
  }
}

/// Adds pattern-matching-related methods to [GroupHistoryModel].
extension GroupHistoryModelPatterns on GroupHistoryModel {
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
    TResult Function(_GroupHistoryModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel() when $default != null:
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
    TResult Function(_GroupHistoryModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel():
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
    TResult? Function(_GroupHistoryModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel() when $default != null:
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
    TResult Function(List<GroupModel> groups, PaginationMetadataModel metadata)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel() when $default != null:
        return $default(_that.groups, _that.metadata);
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
    TResult Function(List<GroupModel> groups, PaginationMetadataModel metadata)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel():
        return $default(_that.groups, _that.metadata);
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
            List<GroupModel> groups, PaginationMetadataModel metadata)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _GroupHistoryModel() when $default != null:
        return $default(_that.groups, _that.metadata);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _GroupHistoryModel extends GroupHistoryModel {
  const _GroupHistoryModel(
      {required final List<GroupModel> groups, required this.metadata})
      : _groups = groups,
        super._();
  factory _GroupHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$GroupHistoryModelFromJson(json);

  final List<GroupModel> _groups;
  @override
  List<GroupModel> get groups {
    if (_groups is EqualUnmodifiableListView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groups);
  }

  @override
  final PaginationMetadataModel metadata;

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GroupHistoryModelCopyWith<_GroupHistoryModel> get copyWith =>
      __$GroupHistoryModelCopyWithImpl<_GroupHistoryModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$GroupHistoryModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GroupHistoryModel &&
            const DeepCollectionEquality().equals(other._groups, _groups) &&
            (identical(other.metadata, metadata) ||
                other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_groups), metadata);

  @override
  String toString() {
    return 'GroupHistoryModel(groups: $groups, metadata: $metadata)';
  }
}

/// @nodoc
abstract mixin class _$GroupHistoryModelCopyWith<$Res>
    implements $GroupHistoryModelCopyWith<$Res> {
  factory _$GroupHistoryModelCopyWith(
          _GroupHistoryModel value, $Res Function(_GroupHistoryModel) _then) =
      __$GroupHistoryModelCopyWithImpl;
  @override
  @useResult
  $Res call({List<GroupModel> groups, PaginationMetadataModel metadata});

  @override
  $PaginationMetadataModelCopyWith<$Res> get metadata;
}

/// @nodoc
class __$GroupHistoryModelCopyWithImpl<$Res>
    implements _$GroupHistoryModelCopyWith<$Res> {
  __$GroupHistoryModelCopyWithImpl(this._self, this._then);

  final _GroupHistoryModel _self;
  final $Res Function(_GroupHistoryModel) _then;

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? groups = null,
    Object? metadata = null,
  }) {
    return _then(_GroupHistoryModel(
      groups: null == groups
          ? _self._groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<GroupModel>,
      metadata: null == metadata
          ? _self.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of GroupHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<$Res> get metadata {
    return $PaginationMetadataModelCopyWith<$Res>(_self.metadata, (value) {
      return _then(_self.copyWith(metadata: value));
    });
  }
}

// dart format on
