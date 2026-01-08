// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_params_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelParams {

 int? get start; int? get count; ChannelSortCriteria? get sort;
/// Create a copy of ChannelParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelParamsCopyWith<ChannelParams> get copyWith => _$ChannelParamsCopyWithImpl<ChannelParams>(this as ChannelParams, _$identity);

  /// Serializes this ChannelParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort);

@override
String toString() {
  return 'ChannelParams(start: $start, count: $count, sort: $sort)';
}


}

/// @nodoc
abstract mixin class $ChannelParamsCopyWith<$Res>  {
  factory $ChannelParamsCopyWith(ChannelParams value, $Res Function(ChannelParams) _then) = _$ChannelParamsCopyWithImpl;
@useResult
$Res call({
 int? start, int? count, ChannelSortCriteria? sort
});




}
/// @nodoc
class _$ChannelParamsCopyWithImpl<$Res>
    implements $ChannelParamsCopyWith<$Res> {
  _$ChannelParamsCopyWithImpl(this._self, this._then);

  final ChannelParams _self;
  final $Res Function(ChannelParams) _then;

/// Create a copy of ChannelParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,}) {
  return _then(_self.copyWith(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ChannelSortCriteria?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelParams].
extension ChannelParamsPatterns on ChannelParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelParams value)  $default,){
final _that = this;
switch (_that) {
case _ChannelParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelParams value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? start,  int? count,  ChannelSortCriteria? sort)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelParams() when $default != null:
return $default(_that.start,_that.count,_that.sort);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? start,  int? count,  ChannelSortCriteria? sort)  $default,) {final _that = this;
switch (_that) {
case _ChannelParams():
return $default(_that.start,_that.count,_that.sort);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? start,  int? count,  ChannelSortCriteria? sort)?  $default,) {final _that = this;
switch (_that) {
case _ChannelParams() when $default != null:
return $default(_that.start,_that.count,_that.sort);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _ChannelParams implements ChannelParams {
  const _ChannelParams({this.start, this.count, this.sort});
  factory _ChannelParams.fromJson(Map<String, dynamic> json) => _$ChannelParamsFromJson(json);

@override final  int? start;
@override final  int? count;
@override final  ChannelSortCriteria? sort;

/// Create a copy of ChannelParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelParamsCopyWith<_ChannelParams> get copyWith => __$ChannelParamsCopyWithImpl<_ChannelParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort);

@override
String toString() {
  return 'ChannelParams(start: $start, count: $count, sort: $sort)';
}


}

/// @nodoc
abstract mixin class _$ChannelParamsCopyWith<$Res> implements $ChannelParamsCopyWith<$Res> {
  factory _$ChannelParamsCopyWith(_ChannelParams value, $Res Function(_ChannelParams) _then) = __$ChannelParamsCopyWithImpl;
@override @useResult
$Res call({
 int? start, int? count, ChannelSortCriteria? sort
});




}
/// @nodoc
class __$ChannelParamsCopyWithImpl<$Res>
    implements _$ChannelParamsCopyWith<$Res> {
  __$ChannelParamsCopyWithImpl(this._self, this._then);

  final _ChannelParams _self;
  final $Res Function(_ChannelParams) _then;

/// Create a copy of ChannelParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,}) {
  return _then(_ChannelParams(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ChannelSortCriteria?,
  ));
}


}

// dart format on
