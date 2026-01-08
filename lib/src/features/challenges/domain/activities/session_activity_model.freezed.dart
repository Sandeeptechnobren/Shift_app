// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_activity_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionActivityModel {
  String get date;
  String get totalTimeSpent;
  List<SessionModel> get sessions;

  /// Create a copy of SessionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SessionActivityModelCopyWith<SessionActivityModel> get copyWith =>
      _$SessionActivityModelCopyWithImpl<SessionActivityModel>(
          this as SessionActivityModel, _$identity);

  /// Serializes this SessionActivityModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SessionActivityModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.totalTimeSpent, totalTimeSpent) ||
                other.totalTimeSpent == totalTimeSpent) &&
            const DeepCollectionEquality().equals(other.sessions, sessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, totalTimeSpent,
      const DeepCollectionEquality().hash(sessions));

  @override
  String toString() {
    return 'SessionActivityModel(date: $date, totalTimeSpent: $totalTimeSpent, sessions: $sessions)';
  }
}

/// @nodoc
abstract mixin class $SessionActivityModelCopyWith<$Res> {
  factory $SessionActivityModelCopyWith(SessionActivityModel value,
          $Res Function(SessionActivityModel) _then) =
      _$SessionActivityModelCopyWithImpl;
  @useResult
  $Res call({String date, String totalTimeSpent, List<SessionModel> sessions});
}

/// @nodoc
class _$SessionActivityModelCopyWithImpl<$Res>
    implements $SessionActivityModelCopyWith<$Res> {
  _$SessionActivityModelCopyWithImpl(this._self, this._then);

  final SessionActivityModel _self;
  final $Res Function(SessionActivityModel) _then;

  /// Create a copy of SessionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? totalTimeSpent = null,
    Object? sessions = null,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      totalTimeSpent: null == totalTimeSpent
          ? _self.totalTimeSpent
          : totalTimeSpent // ignore: cast_nullable_to_non_nullable
              as String,
      sessions: null == sessions
          ? _self.sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as List<SessionModel>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SessionActivityModel].
extension SessionActivityModelPatterns on SessionActivityModel {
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
    TResult Function(_SessionActivityModel value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel() when $default != null:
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
    TResult Function(_SessionActivityModel value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel():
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
    TResult? Function(_SessionActivityModel value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel() when $default != null:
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
            String date, String totalTimeSpent, List<SessionModel> sessions)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel() when $default != null:
        return $default(_that.date, _that.totalTimeSpent, _that.sessions);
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
            String date, String totalTimeSpent, List<SessionModel> sessions)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel():
        return $default(_that.date, _that.totalTimeSpent, _that.sessions);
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
            String date, String totalTimeSpent, List<SessionModel> sessions)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SessionActivityModel() when $default != null:
        return $default(_that.date, _that.totalTimeSpent, _that.sessions);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SessionActivityModel implements SessionActivityModel {
  const _SessionActivityModel(
      {required this.date,
      required this.totalTimeSpent,
      required final List<SessionModel> sessions})
      : _sessions = sessions;
  factory _SessionActivityModel.fromJson(Map<String, dynamic> json) =>
      _$SessionActivityModelFromJson(json);

  @override
  final String date;
  @override
  final String totalTimeSpent;
  final List<SessionModel> _sessions;
  @override
  List<SessionModel> get sessions {
    if (_sessions is EqualUnmodifiableListView) return _sessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sessions);
  }

  /// Create a copy of SessionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SessionActivityModelCopyWith<_SessionActivityModel> get copyWith =>
      __$SessionActivityModelCopyWithImpl<_SessionActivityModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SessionActivityModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SessionActivityModel &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.totalTimeSpent, totalTimeSpent) ||
                other.totalTimeSpent == totalTimeSpent) &&
            const DeepCollectionEquality().equals(other._sessions, _sessions));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, totalTimeSpent,
      const DeepCollectionEquality().hash(_sessions));

  @override
  String toString() {
    return 'SessionActivityModel(date: $date, totalTimeSpent: $totalTimeSpent, sessions: $sessions)';
  }
}

/// @nodoc
abstract mixin class _$SessionActivityModelCopyWith<$Res>
    implements $SessionActivityModelCopyWith<$Res> {
  factory _$SessionActivityModelCopyWith(_SessionActivityModel value,
          $Res Function(_SessionActivityModel) _then) =
      __$SessionActivityModelCopyWithImpl;
  @override
  @useResult
  $Res call({String date, String totalTimeSpent, List<SessionModel> sessions});
}

/// @nodoc
class __$SessionActivityModelCopyWithImpl<$Res>
    implements _$SessionActivityModelCopyWith<$Res> {
  __$SessionActivityModelCopyWithImpl(this._self, this._then);

  final _SessionActivityModel _self;
  final $Res Function(_SessionActivityModel) _then;

  /// Create a copy of SessionActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? totalTimeSpent = null,
    Object? sessions = null,
  }) {
    return _then(_SessionActivityModel(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      totalTimeSpent: null == totalTimeSpent
          ? _self.totalTimeSpent
          : totalTimeSpent // ignore: cast_nullable_to_non_nullable
              as String,
      sessions: null == sessions
          ? _self._sessions
          : sessions // ignore: cast_nullable_to_non_nullable
              as List<SessionModel>,
    ));
  }
}

// dart format on
