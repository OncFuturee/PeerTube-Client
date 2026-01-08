// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_params_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationParams {

 int? get start; int? get count; String? get sort; bool? get unread; List<UserNotificationType>? get typeOneOf;
/// Create a copy of NotificationParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationParamsCopyWith<NotificationParams> get copyWith => _$NotificationParamsCopyWithImpl<NotificationParams>(this as NotificationParams, _$identity);

  /// Serializes this NotificationParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.unread, unread) || other.unread == unread)&&const DeepCollectionEquality().equals(other.typeOneOf, typeOneOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort,unread,const DeepCollectionEquality().hash(typeOneOf));

@override
String toString() {
  return 'NotificationParams(start: $start, count: $count, sort: $sort, unread: $unread, typeOneOf: $typeOneOf)';
}


}

/// @nodoc
abstract mixin class $NotificationParamsCopyWith<$Res>  {
  factory $NotificationParamsCopyWith(NotificationParams value, $Res Function(NotificationParams) _then) = _$NotificationParamsCopyWithImpl;
@useResult
$Res call({
 int? start, int? count, String? sort, bool? unread, List<UserNotificationType>? typeOneOf
});




}
/// @nodoc
class _$NotificationParamsCopyWithImpl<$Res>
    implements $NotificationParamsCopyWith<$Res> {
  _$NotificationParamsCopyWithImpl(this._self, this._then);

  final NotificationParams _self;
  final $Res Function(NotificationParams) _then;

/// Create a copy of NotificationParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,Object? unread = freezed,Object? typeOneOf = freezed,}) {
  return _then(_self.copyWith(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,unread: freezed == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as bool?,typeOneOf: freezed == typeOneOf ? _self.typeOneOf : typeOneOf // ignore: cast_nullable_to_non_nullable
as List<UserNotificationType>?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationParams].
extension NotificationParamsPatterns on NotificationParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationParams value)  $default,){
final _that = this;
switch (_that) {
case _NotificationParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationParams value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? start,  int? count,  String? sort,  bool? unread,  List<UserNotificationType>? typeOneOf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationParams() when $default != null:
return $default(_that.start,_that.count,_that.sort,_that.unread,_that.typeOneOf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? start,  int? count,  String? sort,  bool? unread,  List<UserNotificationType>? typeOneOf)  $default,) {final _that = this;
switch (_that) {
case _NotificationParams():
return $default(_that.start,_that.count,_that.sort,_that.unread,_that.typeOneOf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? start,  int? count,  String? sort,  bool? unread,  List<UserNotificationType>? typeOneOf)?  $default,) {final _that = this;
switch (_that) {
case _NotificationParams() when $default != null:
return $default(_that.start,_that.count,_that.sort,_that.unread,_that.typeOneOf);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _NotificationParams implements NotificationParams {
  const _NotificationParams({this.start, this.count, this.sort, this.unread, final  List<UserNotificationType>? typeOneOf}): _typeOneOf = typeOneOf;
  factory _NotificationParams.fromJson(Map<String, dynamic> json) => _$NotificationParamsFromJson(json);

@override final  int? start;
@override final  int? count;
@override final  String? sort;
@override final  bool? unread;
 final  List<UserNotificationType>? _typeOneOf;
@override List<UserNotificationType>? get typeOneOf {
  final value = _typeOneOf;
  if (value == null) return null;
  if (_typeOneOf is EqualUnmodifiableListView) return _typeOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NotificationParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationParamsCopyWith<_NotificationParams> get copyWith => __$NotificationParamsCopyWithImpl<_NotificationParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.unread, unread) || other.unread == unread)&&const DeepCollectionEquality().equals(other._typeOneOf, _typeOneOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort,unread,const DeepCollectionEquality().hash(_typeOneOf));

@override
String toString() {
  return 'NotificationParams(start: $start, count: $count, sort: $sort, unread: $unread, typeOneOf: $typeOneOf)';
}


}

/// @nodoc
abstract mixin class _$NotificationParamsCopyWith<$Res> implements $NotificationParamsCopyWith<$Res> {
  factory _$NotificationParamsCopyWith(_NotificationParams value, $Res Function(_NotificationParams) _then) = __$NotificationParamsCopyWithImpl;
@override @useResult
$Res call({
 int? start, int? count, String? sort, bool? unread, List<UserNotificationType>? typeOneOf
});




}
/// @nodoc
class __$NotificationParamsCopyWithImpl<$Res>
    implements _$NotificationParamsCopyWith<$Res> {
  __$NotificationParamsCopyWithImpl(this._self, this._then);

  final _NotificationParams _self;
  final $Res Function(_NotificationParams) _then;

/// Create a copy of NotificationParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,Object? unread = freezed,Object? typeOneOf = freezed,}) {
  return _then(_NotificationParams(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,unread: freezed == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as bool?,typeOneOf: freezed == typeOneOf ? _self._typeOneOf : typeOneOf // ignore: cast_nullable_to_non_nullable
as List<UserNotificationType>?,
  ));
}


}

// dart format on
