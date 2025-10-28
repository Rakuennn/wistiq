// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wistiq_class.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WistiqClass {

 int get id; String get ownerId; int get tags;//Todo change int to object
 String get className; bool get visibility;
/// Create a copy of WistiqClass
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WistiqClassCopyWith<WistiqClass> get copyWith => _$WistiqClassCopyWithImpl<WistiqClass>(this as WistiqClass, _$identity);

  /// Serializes this WistiqClass to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WistiqClass&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.className, className) || other.className == className)&&(identical(other.visibility, visibility) || other.visibility == visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ownerId,tags,className,visibility);

@override
String toString() {
  return 'WistiqClass(id: $id, ownerId: $ownerId, tags: $tags, className: $className, visibility: $visibility)';
}


}

/// @nodoc
abstract mixin class $WistiqClassCopyWith<$Res>  {
  factory $WistiqClassCopyWith(WistiqClass value, $Res Function(WistiqClass) _then) = _$WistiqClassCopyWithImpl;
@useResult
$Res call({
 int id, String ownerId, int tags, String className, bool visibility
});




}
/// @nodoc
class _$WistiqClassCopyWithImpl<$Res>
    implements $WistiqClassCopyWith<$Res> {
  _$WistiqClassCopyWithImpl(this._self, this._then);

  final WistiqClass _self;
  final $Res Function(WistiqClass) _then;

/// Create a copy of WistiqClass
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ownerId = null,Object? tags = null,Object? className = null,Object? visibility = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as int,className: null == className ? _self.className : className // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WistiqClass].
extension WistiqClassPatterns on WistiqClass {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WistiqClass value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WistiqClass() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WistiqClass value)  $default,){
final _that = this;
switch (_that) {
case _WistiqClass():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WistiqClass value)?  $default,){
final _that = this;
switch (_that) {
case _WistiqClass() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String ownerId,  int tags,  String className,  bool visibility)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WistiqClass() when $default != null:
return $default(_that.id,_that.ownerId,_that.tags,_that.className,_that.visibility);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String ownerId,  int tags,  String className,  bool visibility)  $default,) {final _that = this;
switch (_that) {
case _WistiqClass():
return $default(_that.id,_that.ownerId,_that.tags,_that.className,_that.visibility);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String ownerId,  int tags,  String className,  bool visibility)?  $default,) {final _that = this;
switch (_that) {
case _WistiqClass() when $default != null:
return $default(_that.id,_that.ownerId,_that.tags,_that.className,_that.visibility);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WistiqClass implements WistiqClass {
   _WistiqClass({required this.id, required this.ownerId, required this.tags, required this.className, required this.visibility});
  factory _WistiqClass.fromJson(Map<String, dynamic> json) => _$WistiqClassFromJson(json);

@override final  int id;
@override final  String ownerId;
@override final  int tags;
//Todo change int to object
@override final  String className;
@override final  bool visibility;

/// Create a copy of WistiqClass
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WistiqClassCopyWith<_WistiqClass> get copyWith => __$WistiqClassCopyWithImpl<_WistiqClass>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WistiqClassToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WistiqClass&&(identical(other.id, id) || other.id == id)&&(identical(other.ownerId, ownerId) || other.ownerId == ownerId)&&(identical(other.tags, tags) || other.tags == tags)&&(identical(other.className, className) || other.className == className)&&(identical(other.visibility, visibility) || other.visibility == visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ownerId,tags,className,visibility);

@override
String toString() {
  return 'WistiqClass(id: $id, ownerId: $ownerId, tags: $tags, className: $className, visibility: $visibility)';
}


}

/// @nodoc
abstract mixin class _$WistiqClassCopyWith<$Res> implements $WistiqClassCopyWith<$Res> {
  factory _$WistiqClassCopyWith(_WistiqClass value, $Res Function(_WistiqClass) _then) = __$WistiqClassCopyWithImpl;
@override @useResult
$Res call({
 int id, String ownerId, int tags, String className, bool visibility
});




}
/// @nodoc
class __$WistiqClassCopyWithImpl<$Res>
    implements _$WistiqClassCopyWith<$Res> {
  __$WistiqClassCopyWithImpl(this._self, this._then);

  final _WistiqClass _self;
  final $Res Function(_WistiqClass) _then;

/// Create a copy of WistiqClass
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ownerId = null,Object? tags = null,Object? className = null,Object? visibility = null,}) {
  return _then(_WistiqClass(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,ownerId: null == ownerId ? _self.ownerId : ownerId // ignore: cast_nullable_to_non_nullable
as String,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as int,className: null == className ? _self.className : className // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
