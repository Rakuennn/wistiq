// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'class_enrollment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClassEnrollment {
  String get id;
  String get userId;
  String get classId;
  DateTime get lastReviewedAt;
  bool get isFavorite;

  /// Create a copy of ClassEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassEnrollmentCopyWith<ClassEnrollment> get copyWith =>
      _$ClassEnrollmentCopyWithImpl<ClassEnrollment>(
          this as ClassEnrollment, _$identity);

  /// Serializes this ClassEnrollment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassEnrollment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.classId, classId) || other.classId == classId) &&
            (identical(other.lastReviewedAt, lastReviewedAt) ||
                other.lastReviewedAt == lastReviewedAt) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userId, classId, lastReviewedAt, isFavorite);

  @override
  String toString() {
    return 'ClassEnrollment(id: $id, userId: $userId, classId: $classId, lastReviewedAt: $lastReviewedAt, isFavorite: $isFavorite)';
  }
}

/// @nodoc
abstract mixin class $ClassEnrollmentCopyWith<$Res> {
  factory $ClassEnrollmentCopyWith(
          ClassEnrollment value, $Res Function(ClassEnrollment) _then) =
      _$ClassEnrollmentCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String userId,
      String classId,
      DateTime lastReviewedAt,
      bool isFavorite});
}

/// @nodoc
class _$ClassEnrollmentCopyWithImpl<$Res>
    implements $ClassEnrollmentCopyWith<$Res> {
  _$ClassEnrollmentCopyWithImpl(this._self, this._then);

  final ClassEnrollment _self;
  final $Res Function(ClassEnrollment) _then;

  /// Create a copy of ClassEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? classId = null,
    Object? lastReviewedAt = null,
    Object? isFavorite = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      classId: null == classId
          ? _self.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      lastReviewedAt: null == lastReviewedAt
          ? _self.lastReviewedAt
          : lastReviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isFavorite: null == isFavorite
          ? _self.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [ClassEnrollment].
extension ClassEnrollmentPatterns on ClassEnrollment {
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
    TResult Function(_ClassEnrollment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment() when $default != null:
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
    TResult Function(_ClassEnrollment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment():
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
    TResult? Function(_ClassEnrollment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment() when $default != null:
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
    TResult Function(String id, String userId, String classId,
            DateTime lastReviewedAt, bool isFavorite)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment() when $default != null:
        return $default(_that.id, _that.userId, _that.classId,
            _that.lastReviewedAt, _that.isFavorite);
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
    TResult Function(String id, String userId, String classId,
            DateTime lastReviewedAt, bool isFavorite)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment():
        return $default(_that.id, _that.userId, _that.classId,
            _that.lastReviewedAt, _that.isFavorite);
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
    TResult? Function(String id, String userId, String classId,
            DateTime lastReviewedAt, bool isFavorite)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassEnrollment() when $default != null:
        return $default(_that.id, _that.userId, _that.classId,
            _that.lastReviewedAt, _that.isFavorite);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ClassEnrollment implements ClassEnrollment {
  _ClassEnrollment(
      {required this.id,
      required this.userId,
      required this.classId,
      required this.lastReviewedAt,
      required this.isFavorite});
  factory _ClassEnrollment.fromJson(Map<String, dynamic> json) =>
      _$ClassEnrollmentFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String classId;
  @override
  final DateTime lastReviewedAt;
  @override
  final bool isFavorite;

  /// Create a copy of ClassEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassEnrollmentCopyWith<_ClassEnrollment> get copyWith =>
      __$ClassEnrollmentCopyWithImpl<_ClassEnrollment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClassEnrollmentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClassEnrollment &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.classId, classId) || other.classId == classId) &&
            (identical(other.lastReviewedAt, lastReviewedAt) ||
                other.lastReviewedAt == lastReviewedAt) &&
            (identical(other.isFavorite, isFavorite) ||
                other.isFavorite == isFavorite));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, userId, classId, lastReviewedAt, isFavorite);

  @override
  String toString() {
    return 'ClassEnrollment(id: $id, userId: $userId, classId: $classId, lastReviewedAt: $lastReviewedAt, isFavorite: $isFavorite)';
  }
}

/// @nodoc
abstract mixin class _$ClassEnrollmentCopyWith<$Res>
    implements $ClassEnrollmentCopyWith<$Res> {
  factory _$ClassEnrollmentCopyWith(
          _ClassEnrollment value, $Res Function(_ClassEnrollment) _then) =
      __$ClassEnrollmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String classId,
      DateTime lastReviewedAt,
      bool isFavorite});
}

/// @nodoc
class __$ClassEnrollmentCopyWithImpl<$Res>
    implements _$ClassEnrollmentCopyWith<$Res> {
  __$ClassEnrollmentCopyWithImpl(this._self, this._then);

  final _ClassEnrollment _self;
  final $Res Function(_ClassEnrollment) _then;

  /// Create a copy of ClassEnrollment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? classId = null,
    Object? lastReviewedAt = null,
    Object? isFavorite = null,
  }) {
    return _then(_ClassEnrollment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      classId: null == classId
          ? _self.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      lastReviewedAt: null == lastReviewedAt
          ? _self.lastReviewedAt
          : lastReviewedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isFavorite: null == isFavorite
          ? _self.isFavorite
          : isFavorite // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
