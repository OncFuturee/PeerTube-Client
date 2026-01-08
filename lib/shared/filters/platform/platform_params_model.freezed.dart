// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform_params_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlatformParams {

 int? get start; int? get count; PlatformSortCriteria? get sort; bool? get signup; bool? get healthy; String? get nsfwPolicy; String? get search; List<String>? get categoriesOr; List<String>? get languagesOr; bool? get liveEnabled; int? get minUserQuota; int? get customizations; String? get randomSortSeed; String? get filterTag;
/// Create a copy of PlatformParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformParamsCopyWith<PlatformParams> get copyWith => _$PlatformParamsCopyWithImpl<PlatformParams>(this as PlatformParams, _$identity);

  /// Serializes this PlatformParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.nsfwPolicy, nsfwPolicy) || other.nsfwPolicy == nsfwPolicy)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.categoriesOr, categoriesOr)&&const DeepCollectionEquality().equals(other.languagesOr, languagesOr)&&(identical(other.liveEnabled, liveEnabled) || other.liveEnabled == liveEnabled)&&(identical(other.minUserQuota, minUserQuota) || other.minUserQuota == minUserQuota)&&(identical(other.customizations, customizations) || other.customizations == customizations)&&(identical(other.randomSortSeed, randomSortSeed) || other.randomSortSeed == randomSortSeed)&&(identical(other.filterTag, filterTag) || other.filterTag == filterTag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort,signup,healthy,nsfwPolicy,search,const DeepCollectionEquality().hash(categoriesOr),const DeepCollectionEquality().hash(languagesOr),liveEnabled,minUserQuota,customizations,randomSortSeed,filterTag);

@override
String toString() {
  return 'PlatformParams(start: $start, count: $count, sort: $sort, signup: $signup, healthy: $healthy, nsfwPolicy: $nsfwPolicy, search: $search, categoriesOr: $categoriesOr, languagesOr: $languagesOr, liveEnabled: $liveEnabled, minUserQuota: $minUserQuota, customizations: $customizations, randomSortSeed: $randomSortSeed, filterTag: $filterTag)';
}


}

/// @nodoc
abstract mixin class $PlatformParamsCopyWith<$Res>  {
  factory $PlatformParamsCopyWith(PlatformParams value, $Res Function(PlatformParams) _then) = _$PlatformParamsCopyWithImpl;
@useResult
$Res call({
 int? start, int? count, PlatformSortCriteria? sort, bool? signup, bool? healthy, String? nsfwPolicy, String? search, List<String>? categoriesOr, List<String>? languagesOr, bool? liveEnabled, int? minUserQuota, int? customizations, String? randomSortSeed, String? filterTag
});




}
/// @nodoc
class _$PlatformParamsCopyWithImpl<$Res>
    implements $PlatformParamsCopyWith<$Res> {
  _$PlatformParamsCopyWithImpl(this._self, this._then);

  final PlatformParams _self;
  final $Res Function(PlatformParams) _then;

/// Create a copy of PlatformParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,Object? signup = freezed,Object? healthy = freezed,Object? nsfwPolicy = freezed,Object? search = freezed,Object? categoriesOr = freezed,Object? languagesOr = freezed,Object? liveEnabled = freezed,Object? minUserQuota = freezed,Object? customizations = freezed,Object? randomSortSeed = freezed,Object? filterTag = freezed,}) {
  return _then(_self.copyWith(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as PlatformSortCriteria?,signup: freezed == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as bool?,healthy: freezed == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool?,nsfwPolicy: freezed == nsfwPolicy ? _self.nsfwPolicy : nsfwPolicy // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,categoriesOr: freezed == categoriesOr ? _self.categoriesOr : categoriesOr // ignore: cast_nullable_to_non_nullable
as List<String>?,languagesOr: freezed == languagesOr ? _self.languagesOr : languagesOr // ignore: cast_nullable_to_non_nullable
as List<String>?,liveEnabled: freezed == liveEnabled ? _self.liveEnabled : liveEnabled // ignore: cast_nullable_to_non_nullable
as bool?,minUserQuota: freezed == minUserQuota ? _self.minUserQuota : minUserQuota // ignore: cast_nullable_to_non_nullable
as int?,customizations: freezed == customizations ? _self.customizations : customizations // ignore: cast_nullable_to_non_nullable
as int?,randomSortSeed: freezed == randomSortSeed ? _self.randomSortSeed : randomSortSeed // ignore: cast_nullable_to_non_nullable
as String?,filterTag: freezed == filterTag ? _self.filterTag : filterTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlatformParams].
extension PlatformParamsPatterns on PlatformParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlatformParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlatformParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlatformParams value)  $default,){
final _that = this;
switch (_that) {
case _PlatformParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlatformParams value)?  $default,){
final _that = this;
switch (_that) {
case _PlatformParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? start,  int? count,  PlatformSortCriteria? sort,  bool? signup,  bool? healthy,  String? nsfwPolicy,  String? search,  List<String>? categoriesOr,  List<String>? languagesOr,  bool? liveEnabled,  int? minUserQuota,  int? customizations,  String? randomSortSeed,  String? filterTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlatformParams() when $default != null:
return $default(_that.start,_that.count,_that.sort,_that.signup,_that.healthy,_that.nsfwPolicy,_that.search,_that.categoriesOr,_that.languagesOr,_that.liveEnabled,_that.minUserQuota,_that.customizations,_that.randomSortSeed,_that.filterTag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? start,  int? count,  PlatformSortCriteria? sort,  bool? signup,  bool? healthy,  String? nsfwPolicy,  String? search,  List<String>? categoriesOr,  List<String>? languagesOr,  bool? liveEnabled,  int? minUserQuota,  int? customizations,  String? randomSortSeed,  String? filterTag)  $default,) {final _that = this;
switch (_that) {
case _PlatformParams():
return $default(_that.start,_that.count,_that.sort,_that.signup,_that.healthy,_that.nsfwPolicy,_that.search,_that.categoriesOr,_that.languagesOr,_that.liveEnabled,_that.minUserQuota,_that.customizations,_that.randomSortSeed,_that.filterTag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? start,  int? count,  PlatformSortCriteria? sort,  bool? signup,  bool? healthy,  String? nsfwPolicy,  String? search,  List<String>? categoriesOr,  List<String>? languagesOr,  bool? liveEnabled,  int? minUserQuota,  int? customizations,  String? randomSortSeed,  String? filterTag)?  $default,) {final _that = this;
switch (_that) {
case _PlatformParams() when $default != null:
return $default(_that.start,_that.count,_that.sort,_that.signup,_that.healthy,_that.nsfwPolicy,_that.search,_that.categoriesOr,_that.languagesOr,_that.liveEnabled,_that.minUserQuota,_that.customizations,_that.randomSortSeed,_that.filterTag);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _PlatformParams implements PlatformParams {
  const _PlatformParams({this.start, this.count, this.sort, this.signup, this.healthy, this.nsfwPolicy, this.search, final  List<String>? categoriesOr, final  List<String>? languagesOr, this.liveEnabled, this.minUserQuota, this.customizations, this.randomSortSeed, this.filterTag}): _categoriesOr = categoriesOr,_languagesOr = languagesOr;
  factory _PlatformParams.fromJson(Map<String, dynamic> json) => _$PlatformParamsFromJson(json);

@override final  int? start;
@override final  int? count;
@override final  PlatformSortCriteria? sort;
@override final  bool? signup;
@override final  bool? healthy;
@override final  String? nsfwPolicy;
@override final  String? search;
 final  List<String>? _categoriesOr;
@override List<String>? get categoriesOr {
  final value = _categoriesOr;
  if (value == null) return null;
  if (_categoriesOr is EqualUnmodifiableListView) return _categoriesOr;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _languagesOr;
@override List<String>? get languagesOr {
  final value = _languagesOr;
  if (value == null) return null;
  if (_languagesOr is EqualUnmodifiableListView) return _languagesOr;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? liveEnabled;
@override final  int? minUserQuota;
@override final  int? customizations;
@override final  String? randomSortSeed;
@override final  String? filterTag;

/// Create a copy of PlatformParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatformParamsCopyWith<_PlatformParams> get copyWith => __$PlatformParamsCopyWithImpl<_PlatformParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlatformParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlatformParams&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.signup, signup) || other.signup == signup)&&(identical(other.healthy, healthy) || other.healthy == healthy)&&(identical(other.nsfwPolicy, nsfwPolicy) || other.nsfwPolicy == nsfwPolicy)&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other._categoriesOr, _categoriesOr)&&const DeepCollectionEquality().equals(other._languagesOr, _languagesOr)&&(identical(other.liveEnabled, liveEnabled) || other.liveEnabled == liveEnabled)&&(identical(other.minUserQuota, minUserQuota) || other.minUserQuota == minUserQuota)&&(identical(other.customizations, customizations) || other.customizations == customizations)&&(identical(other.randomSortSeed, randomSortSeed) || other.randomSortSeed == randomSortSeed)&&(identical(other.filterTag, filterTag) || other.filterTag == filterTag));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,count,sort,signup,healthy,nsfwPolicy,search,const DeepCollectionEquality().hash(_categoriesOr),const DeepCollectionEquality().hash(_languagesOr),liveEnabled,minUserQuota,customizations,randomSortSeed,filterTag);

@override
String toString() {
  return 'PlatformParams(start: $start, count: $count, sort: $sort, signup: $signup, healthy: $healthy, nsfwPolicy: $nsfwPolicy, search: $search, categoriesOr: $categoriesOr, languagesOr: $languagesOr, liveEnabled: $liveEnabled, minUserQuota: $minUserQuota, customizations: $customizations, randomSortSeed: $randomSortSeed, filterTag: $filterTag)';
}


}

/// @nodoc
abstract mixin class _$PlatformParamsCopyWith<$Res> implements $PlatformParamsCopyWith<$Res> {
  factory _$PlatformParamsCopyWith(_PlatformParams value, $Res Function(_PlatformParams) _then) = __$PlatformParamsCopyWithImpl;
@override @useResult
$Res call({
 int? start, int? count, PlatformSortCriteria? sort, bool? signup, bool? healthy, String? nsfwPolicy, String? search, List<String>? categoriesOr, List<String>? languagesOr, bool? liveEnabled, int? minUserQuota, int? customizations, String? randomSortSeed, String? filterTag
});




}
/// @nodoc
class __$PlatformParamsCopyWithImpl<$Res>
    implements _$PlatformParamsCopyWith<$Res> {
  __$PlatformParamsCopyWithImpl(this._self, this._then);

  final _PlatformParams _self;
  final $Res Function(_PlatformParams) _then;

/// Create a copy of PlatformParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = freezed,Object? count = freezed,Object? sort = freezed,Object? signup = freezed,Object? healthy = freezed,Object? nsfwPolicy = freezed,Object? search = freezed,Object? categoriesOr = freezed,Object? languagesOr = freezed,Object? liveEnabled = freezed,Object? minUserQuota = freezed,Object? customizations = freezed,Object? randomSortSeed = freezed,Object? filterTag = freezed,}) {
  return _then(_PlatformParams(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as PlatformSortCriteria?,signup: freezed == signup ? _self.signup : signup // ignore: cast_nullable_to_non_nullable
as bool?,healthy: freezed == healthy ? _self.healthy : healthy // ignore: cast_nullable_to_non_nullable
as bool?,nsfwPolicy: freezed == nsfwPolicy ? _self.nsfwPolicy : nsfwPolicy // ignore: cast_nullable_to_non_nullable
as String?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,categoriesOr: freezed == categoriesOr ? _self._categoriesOr : categoriesOr // ignore: cast_nullable_to_non_nullable
as List<String>?,languagesOr: freezed == languagesOr ? _self._languagesOr : languagesOr // ignore: cast_nullable_to_non_nullable
as List<String>?,liveEnabled: freezed == liveEnabled ? _self.liveEnabled : liveEnabled // ignore: cast_nullable_to_non_nullable
as bool?,minUserQuota: freezed == minUserQuota ? _self.minUserQuota : minUserQuota // ignore: cast_nullable_to_non_nullable
as int?,customizations: freezed == customizations ? _self.customizations : customizations // ignore: cast_nullable_to_non_nullable
as int?,randomSortSeed: freezed == randomSortSeed ? _self.randomSortSeed : randomSortSeed // ignore: cast_nullable_to_non_nullable
as String?,filterTag: freezed == filterTag ? _self.filterTag : filterTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
