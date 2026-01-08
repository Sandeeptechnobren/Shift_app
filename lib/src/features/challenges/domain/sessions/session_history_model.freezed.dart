// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_history_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
SessionHistoryModel _$SessionHistoryModelFromJson(Map<String, dynamic> json) {
  return _SessionHistoryModelModel.fromJson(json);
}

/// @nodoc
mixin _$SessionHistoryModel {
  List<SessionModel> get sessions;
  PaginationMetadataModel get meta;

  /// Create a copy of SessionHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionHistoryModelCopyWith<SessionHistoryModel> get copyWith =>
      _$SessionHistoryModelCopyWithImpl<SessionHistoryModel>(
          this as SessionHistoryModel, _$identity);

  /// Serializes this SessionHistoryModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionHistoryModel &&
            const DeepCollectionEquality().equals(other.sessions, sessions) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(sessions), meta);

  @override
  String toString() {
    return 'SessionHistoryModel(sessions: $sessions, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class $SessionHistoryModelCopyWith<$Res> {
  factory $SessionHistoryModelCopyWith(
          SessionHistoryModel value, $Res Function(SessionHistoryModel) _then) =
      _$SessionHistoryModelCopyWithImpl;
  @useResult
  $Res call({List<SessionModel> sessions, PaginationMetadataModel meta});

  $PaginationMetadataModelCopyWith<$Res> get meta;
}

/// @nodoc
class _$SessionHistoryModelCopyWithImpl<$Res>
    implements $SessionHistoryModelCopyWith<$Res> {
  _$SessionHistoryModelCopyWithImpl(this._self, this._then);

  final SessionHistoryModel _self;
  final $Res Function(SessionHistoryModel) _then;

  /// Create a copy of SessionHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessions = null,
    Object? meta = null,
  }) {
    return _then(_self.copyWith(
      sessions: null == sessions
          ? _self.sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as List<SessionModel>,
      meta: null == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of SessionHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaginationMetadataModelCopyWith<$Res> get meta {
    return $PaginationMetadataModelCopyWith<$Res>(_self.meta, (value) {
      return _then(_self.copyWith(meta: value));
    });
  }
}

/// Adds pattern-matching-related methods to [SessionHistoryModel].
extension SessionHistoryModelPatterns on SessionHistoryModel {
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
    TResult Function(_SessionHistoryModelModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel() when $default != null:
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
    TResult Function(_SessionHistoryModelModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel():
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
    TResult? Function(_SessionHistoryModelModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel() when $default != null:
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
    TResult Function(List<SessionModel> sessions, PaginationMetadataModel meta)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel() when $default != null:
        return $default(_that.sessions, _that.meta);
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
    TResult Function(List<SessionModel> sessions, PaginationMetadataModel meta)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel():
        return $default(_that.sessions, _that.meta);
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
            List<SessionModel> sessions, PaginationMetadataModel meta)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionHistoryModelModel() when $default != null:
        return $default(_that.sessions, _that.meta);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SessionHistoryModelModel implements SessionHistoryModel {
  const _SessionHistoryModelModel(
      {required final List<SessionModel> sessions, required this.meta})
      : _sessions = sessions;
  factory _SessionHistoryModelModel.fromJson(Map<String, dynamic> json) =>
      _$SessionHistoryModelModelFromJson(json);

  final List<SessionModel> _sessions;
  @override
  List<SessionModel> get sessions {
    if (_sessions is EqualUnmodifiableListView) return _sessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sessions);
  }

  @override
  final PaginationMetadataModel meta;

  /// Create a copy of SessionHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SessionHistoryModelModelCopyWith<_SessionHistoryModelModel> get copyWith =>
      __$SessionHistoryModelModelCopyWithImpl<_SessionHistoryModelModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SessionHistoryModelModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SessionHistoryModelModel &&
            const DeepCollectionEquality().equals(other._sessions, _sessions) &&
            (identical(other.meta, meta) || other.meta == meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_sessions), meta);

  @override
  String toString() {
    return 'SessionHistoryModel(sessions: $sessions, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class _$SessionHistoryModelModelCopyWith<$Res>
    implements $SessionHistoryModelCopyWith<$Res> {
  factory _$SessionHistoryModelModelCopyWith(_SessionHistoryModelModel value,
          $Res Function(_SessionHistoryModelModel) _then) =
      __$SessionHistoryModelModelCopyWithImpl;
  @override
  @useResult
  $Res call({List<SessionModel> sessions, PaginationMetadataModel meta});

  @override
  $PaginationMetadataModelCopyWith<$Res> get meta;
}

/// @nodoc
class __$SessionHistoryModelModelCopyWithImpl<$Res>
    implements _$SessionHistoryModelModelCopyWith<$Res> {
  __$SessionHistoryModelModelCopyWithImpl(this._self, this._then);

  final _SessionHistoryModelModel _self;
  final $Res Function(_SessionHistoryModelModel) _then;

  /// Create a copy of SessionHistoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sessions = null,
    Object? meta = null,
  }) {
    return _then(_SessionHistoryModelModel(
      sessions: null == sessions
          ? _self._sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as List<SessionModel>,
      meta: null == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as PaginationMetadataModel,
    ));
  }

  /// Create a copy of SessionHistoryModel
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
