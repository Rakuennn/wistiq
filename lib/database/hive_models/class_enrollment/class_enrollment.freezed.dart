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
mixin _$ClassEnrollmentHiveModel {

 int get userId; int get classId; DateTime get lastReviewedAt; bool get isFavorite;
/// Create a copy of ClassEnrollmentHiveModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClassEnrollmentHiveModelCopyWith<ClassEnrollmentHiveModel> get copyWith => _$ClassEnrollmentHiveModelCopyWithImpl<ClassEnrollmentHiveModel>(this as ClassEnrollmentHiveModel, _$identity);

  /// Serializes this ClassEnrollmentHiveModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClassEnrollmentHiveModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.classId, classId) || other.classId == classId)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,classId,lastReviewedAt,isFavorite);

@override
String toString() {
  return 'ClassEnrollmentHiveModel(userId: $userId, classId: $classId, lastReviewedAt: $lastReviewedAt, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class $ClassEnrollmentHiveModelCopyWith<$Res>  {
  factory $ClassEnrollmentHiveModelCopyWith(ClassEnrollmentHiveModel value, $Res Function(ClassEnrollmentHiveModel) _then) = _$ClassEnrollmentHiveModelCopyWithImpl;
@useResult
$Res call({
 int userId, int classId, DateTime lastReviewedAt, bool isFavorite
});




}
/// @nodoc
class _$ClassEnrollmentHiveModelCopyWithImpl<$Res>
    implements $ClassEnrollmentHiveModelCopyWith<$Res> {
  _$ClassEnrollmentHiveModelCopyWithImpl(this._self, this._then);

  final ClassEnrollmentHiveModel _self;
  final $Res Function(ClassEnrollmentHiveModel) _then;

/// Create a copy of ClassEnrollmentHiveModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? classId = null,Object? lastReviewedAt = null,Object? isFavorite = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,classId: null == classId ? _self.classId : classId // ignore: cast_nullable_to_non_nullable
as int,lastReviewedAt: null == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ClassEnrollmentHiveModel].
extension ClassEnrollmentHiveModelPatterns on ClassEnrollmentHiveModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClassEnrollmentHiveModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClassEnrollmentHiveModel value)  $default,){
final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClassEnrollmentHiveModel value)?  $default,){
final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  int classId,  DateTime lastReviewedAt,  bool isFavorite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel() when $default != null:
return $default(_that.userId,_that.classId,_that.lastReviewedAt,_that.isFavorite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  int classId,  DateTime lastReviewedAt,  bool isFavorite)  $default,) {final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel():
return $default(_that.userId,_that.classId,_that.lastReviewedAt,_that.isFavorite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  int classId,  DateTime lastReviewedAt,  bool isFavorite)?  $default,) {final _that = this;
switch (_that) {
case _ClassEnrollmentHiveModel() when $default != null:
return $default(_that.userId,_that.classId,_that.lastReviewedAt,_that.isFavorite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClassEnrollmentHiveModel extends ClassEnrollmentHiveModel {
   _ClassEnrollmentHiveModel({required this.userId, required this.classId, required this.lastReviewedAt, required this.isFavorite}): super._();
  factory _ClassEnrollmentHiveModel.fromJson(Map<String, dynamic> json) => _$ClassEnrollmentHiveModelFromJson(json);

@override final  int userId;
@override final  int classId;
@override final  DateTime lastReviewedAt;
@override final  bool isFavorite;

/// Create a copy of ClassEnrollmentHiveModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClassEnrollmentHiveModelCopyWith<_ClassEnrollmentHiveModel> get copyWith => __$ClassEnrollmentHiveModelCopyWithImpl<_ClassEnrollmentHiveModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClassEnrollmentHiveModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClassEnrollmentHiveModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.classId, classId) || other.classId == classId)&&(identical(other.lastReviewedAt, lastReviewedAt) || other.lastReviewedAt == lastReviewedAt)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,classId,lastReviewedAt,isFavorite);

@override
String toString() {
  return 'ClassEnrollmentHiveModel(userId: $userId, classId: $classId, lastReviewedAt: $lastReviewedAt, isFavorite: $isFavorite)';
}


}

/// @nodoc
abstract mixin class _$ClassEnrollmentHiveModelCopyWith<$Res> implements $ClassEnrollmentHiveModelCopyWith<$Res> {
  factory _$ClassEnrollmentHiveModelCopyWith(_ClassEnrollmentHiveModel value, $Res Function(_ClassEnrollmentHiveModel) _then) = __$ClassEnrollmentHiveModelCopyWithImpl;
@override @useResult
$Res call({
 int userId, int classId, DateTime lastReviewedAt, bool isFavorite
});




}
/// @nodoc
class __$ClassEnrollmentHiveModelCopyWithImpl<$Res>
    implements _$ClassEnrollmentHiveModelCopyWith<$Res> {
  __$ClassEnrollmentHiveModelCopyWithImpl(this._self, this._then);

  final _ClassEnrollmentHiveModel _self;
  final $Res Function(_ClassEnrollmentHiveModel) _then;

/// Create a copy of ClassEnrollmentHiveModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? classId = null,Object? lastReviewedAt = null,Object? isFavorite = null,}) {
  return _then(_ClassEnrollmentHiveModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,classId: null == classId ? _self.classId : classId // ignore: cast_nullable_to_non_nullable
as int,lastReviewedAt: null == lastReviewedAt ? _self.lastReviewedAt : lastReviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
