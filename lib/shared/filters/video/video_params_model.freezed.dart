// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_params_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VideoParams {

 List<String>? get autoTagOneOf; List<int>? get categoryOneOf; int? get count; bool? get excludeAlreadyWatched; bool? get hasHLSFiles; bool? get hasWebVideoFiles; String? get host; dynamic get include; bool? get isLive; bool? get isLocal; List<String>? get languageOneOf; List<int>? get licenceOneOf; NsfwFilter? get nsfw; List<int>? get privacyOneOf; String? get search; String? get skipCount; VideoSortCriteria? get sort; int? get start; List<String>? get tagsAllOf; List<String>? get tagsOneOf;
/// Create a copy of VideoParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VideoParamsCopyWith<VideoParams> get copyWith => _$VideoParamsCopyWithImpl<VideoParams>(this as VideoParams, _$identity);

  /// Serializes this VideoParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoParams&&const DeepCollectionEquality().equals(other.autoTagOneOf, autoTagOneOf)&&const DeepCollectionEquality().equals(other.categoryOneOf, categoryOneOf)&&(identical(other.count, count) || other.count == count)&&(identical(other.excludeAlreadyWatched, excludeAlreadyWatched) || other.excludeAlreadyWatched == excludeAlreadyWatched)&&(identical(other.hasHLSFiles, hasHLSFiles) || other.hasHLSFiles == hasHLSFiles)&&(identical(other.hasWebVideoFiles, hasWebVideoFiles) || other.hasWebVideoFiles == hasWebVideoFiles)&&(identical(other.host, host) || other.host == host)&&const DeepCollectionEquality().equals(other.include, include)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.isLocal, isLocal) || other.isLocal == isLocal)&&const DeepCollectionEquality().equals(other.languageOneOf, languageOneOf)&&const DeepCollectionEquality().equals(other.licenceOneOf, licenceOneOf)&&(identical(other.nsfw, nsfw) || other.nsfw == nsfw)&&const DeepCollectionEquality().equals(other.privacyOneOf, privacyOneOf)&&(identical(other.search, search) || other.search == search)&&(identical(other.skipCount, skipCount) || other.skipCount == skipCount)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.start, start) || other.start == start)&&const DeepCollectionEquality().equals(other.tagsAllOf, tagsAllOf)&&const DeepCollectionEquality().equals(other.tagsOneOf, tagsOneOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(autoTagOneOf),const DeepCollectionEquality().hash(categoryOneOf),count,excludeAlreadyWatched,hasHLSFiles,hasWebVideoFiles,host,const DeepCollectionEquality().hash(include),isLive,isLocal,const DeepCollectionEquality().hash(languageOneOf),const DeepCollectionEquality().hash(licenceOneOf),nsfw,const DeepCollectionEquality().hash(privacyOneOf),search,skipCount,sort,start,const DeepCollectionEquality().hash(tagsAllOf),const DeepCollectionEquality().hash(tagsOneOf)]);

@override
String toString() {
  return 'VideoParams(autoTagOneOf: $autoTagOneOf, categoryOneOf: $categoryOneOf, count: $count, excludeAlreadyWatched: $excludeAlreadyWatched, hasHLSFiles: $hasHLSFiles, hasWebVideoFiles: $hasWebVideoFiles, host: $host, include: $include, isLive: $isLive, isLocal: $isLocal, languageOneOf: $languageOneOf, licenceOneOf: $licenceOneOf, nsfw: $nsfw, privacyOneOf: $privacyOneOf, search: $search, skipCount: $skipCount, sort: $sort, start: $start, tagsAllOf: $tagsAllOf, tagsOneOf: $tagsOneOf)';
}


}

/// @nodoc
abstract mixin class $VideoParamsCopyWith<$Res>  {
  factory $VideoParamsCopyWith(VideoParams value, $Res Function(VideoParams) _then) = _$VideoParamsCopyWithImpl;
@useResult
$Res call({
 List<String>? autoTagOneOf, List<int>? categoryOneOf, int? count, bool? excludeAlreadyWatched, bool? hasHLSFiles, bool? hasWebVideoFiles, String? host, dynamic include, bool? isLive, bool? isLocal, List<String>? languageOneOf, List<int>? licenceOneOf, NsfwFilter? nsfw, List<int>? privacyOneOf, String? search, String? skipCount, VideoSortCriteria? sort, int? start, List<String>? tagsAllOf, List<String>? tagsOneOf
});




}
/// @nodoc
class _$VideoParamsCopyWithImpl<$Res>
    implements $VideoParamsCopyWith<$Res> {
  _$VideoParamsCopyWithImpl(this._self, this._then);

  final VideoParams _self;
  final $Res Function(VideoParams) _then;

/// Create a copy of VideoParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? autoTagOneOf = freezed,Object? categoryOneOf = freezed,Object? count = freezed,Object? excludeAlreadyWatched = freezed,Object? hasHLSFiles = freezed,Object? hasWebVideoFiles = freezed,Object? host = freezed,Object? include = freezed,Object? isLive = freezed,Object? isLocal = freezed,Object? languageOneOf = freezed,Object? licenceOneOf = freezed,Object? nsfw = freezed,Object? privacyOneOf = freezed,Object? search = freezed,Object? skipCount = freezed,Object? sort = freezed,Object? start = freezed,Object? tagsAllOf = freezed,Object? tagsOneOf = freezed,}) {
  return _then(_self.copyWith(
autoTagOneOf: freezed == autoTagOneOf ? _self.autoTagOneOf : autoTagOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,categoryOneOf: freezed == categoryOneOf ? _self.categoryOneOf : categoryOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,excludeAlreadyWatched: freezed == excludeAlreadyWatched ? _self.excludeAlreadyWatched : excludeAlreadyWatched // ignore: cast_nullable_to_non_nullable
as bool?,hasHLSFiles: freezed == hasHLSFiles ? _self.hasHLSFiles : hasHLSFiles // ignore: cast_nullable_to_non_nullable
as bool?,hasWebVideoFiles: freezed == hasWebVideoFiles ? _self.hasWebVideoFiles : hasWebVideoFiles // ignore: cast_nullable_to_non_nullable
as bool?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,include: freezed == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as dynamic,isLive: freezed == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool?,isLocal: freezed == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool?,languageOneOf: freezed == languageOneOf ? _self.languageOneOf : languageOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,licenceOneOf: freezed == licenceOneOf ? _self.licenceOneOf : licenceOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,nsfw: freezed == nsfw ? _self.nsfw : nsfw // ignore: cast_nullable_to_non_nullable
as NsfwFilter?,privacyOneOf: freezed == privacyOneOf ? _self.privacyOneOf : privacyOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,skipCount: freezed == skipCount ? _self.skipCount : skipCount // ignore: cast_nullable_to_non_nullable
as String?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as VideoSortCriteria?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,tagsAllOf: freezed == tagsAllOf ? _self.tagsAllOf : tagsAllOf // ignore: cast_nullable_to_non_nullable
as List<String>?,tagsOneOf: freezed == tagsOneOf ? _self.tagsOneOf : tagsOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [VideoParams].
extension VideoParamsPatterns on VideoParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VideoParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VideoParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VideoParams value)  $default,){
final _that = this;
switch (_that) {
case _VideoParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VideoParams value)?  $default,){
final _that = this;
switch (_that) {
case _VideoParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String>? autoTagOneOf,  List<int>? categoryOneOf,  int? count,  bool? excludeAlreadyWatched,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  String? host,  dynamic include,  bool? isLive,  bool? isLocal,  List<String>? languageOneOf,  List<int>? licenceOneOf,  NsfwFilter? nsfw,  List<int>? privacyOneOf,  String? search,  String? skipCount,  VideoSortCriteria? sort,  int? start,  List<String>? tagsAllOf,  List<String>? tagsOneOf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VideoParams() when $default != null:
return $default(_that.autoTagOneOf,_that.categoryOneOf,_that.count,_that.excludeAlreadyWatched,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.host,_that.include,_that.isLive,_that.isLocal,_that.languageOneOf,_that.licenceOneOf,_that.nsfw,_that.privacyOneOf,_that.search,_that.skipCount,_that.sort,_that.start,_that.tagsAllOf,_that.tagsOneOf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String>? autoTagOneOf,  List<int>? categoryOneOf,  int? count,  bool? excludeAlreadyWatched,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  String? host,  dynamic include,  bool? isLive,  bool? isLocal,  List<String>? languageOneOf,  List<int>? licenceOneOf,  NsfwFilter? nsfw,  List<int>? privacyOneOf,  String? search,  String? skipCount,  VideoSortCriteria? sort,  int? start,  List<String>? tagsAllOf,  List<String>? tagsOneOf)  $default,) {final _that = this;
switch (_that) {
case _VideoParams():
return $default(_that.autoTagOneOf,_that.categoryOneOf,_that.count,_that.excludeAlreadyWatched,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.host,_that.include,_that.isLive,_that.isLocal,_that.languageOneOf,_that.licenceOneOf,_that.nsfw,_that.privacyOneOf,_that.search,_that.skipCount,_that.sort,_that.start,_that.tagsAllOf,_that.tagsOneOf);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String>? autoTagOneOf,  List<int>? categoryOneOf,  int? count,  bool? excludeAlreadyWatched,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  String? host,  dynamic include,  bool? isLive,  bool? isLocal,  List<String>? languageOneOf,  List<int>? licenceOneOf,  NsfwFilter? nsfw,  List<int>? privacyOneOf,  String? search,  String? skipCount,  VideoSortCriteria? sort,  int? start,  List<String>? tagsAllOf,  List<String>? tagsOneOf)?  $default,) {final _that = this;
switch (_that) {
case _VideoParams() when $default != null:
return $default(_that.autoTagOneOf,_that.categoryOneOf,_that.count,_that.excludeAlreadyWatched,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.host,_that.include,_that.isLive,_that.isLocal,_that.languageOneOf,_that.licenceOneOf,_that.nsfw,_that.privacyOneOf,_that.search,_that.skipCount,_that.sort,_that.start,_that.tagsAllOf,_that.tagsOneOf);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _VideoParams implements VideoParams {
  const _VideoParams({final  List<String>? autoTagOneOf, final  List<int>? categoryOneOf, this.count, this.excludeAlreadyWatched, this.hasHLSFiles, this.hasWebVideoFiles, this.host, this.include, this.isLive, this.isLocal, final  List<String>? languageOneOf, final  List<int>? licenceOneOf, this.nsfw, final  List<int>? privacyOneOf, this.search, this.skipCount, this.sort, this.start, final  List<String>? tagsAllOf, final  List<String>? tagsOneOf}): _autoTagOneOf = autoTagOneOf,_categoryOneOf = categoryOneOf,_languageOneOf = languageOneOf,_licenceOneOf = licenceOneOf,_privacyOneOf = privacyOneOf,_tagsAllOf = tagsAllOf,_tagsOneOf = tagsOneOf;
  factory _VideoParams.fromJson(Map<String, dynamic> json) => _$VideoParamsFromJson(json);

 final  List<String>? _autoTagOneOf;
@override List<String>? get autoTagOneOf {
  final value = _autoTagOneOf;
  if (value == null) return null;
  if (_autoTagOneOf is EqualUnmodifiableListView) return _autoTagOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<int>? _categoryOneOf;
@override List<int>? get categoryOneOf {
  final value = _categoryOneOf;
  if (value == null) return null;
  if (_categoryOneOf is EqualUnmodifiableListView) return _categoryOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? count;
@override final  bool? excludeAlreadyWatched;
@override final  bool? hasHLSFiles;
@override final  bool? hasWebVideoFiles;
@override final  String? host;
@override final  dynamic include;
@override final  bool? isLive;
@override final  bool? isLocal;
 final  List<String>? _languageOneOf;
@override List<String>? get languageOneOf {
  final value = _languageOneOf;
  if (value == null) return null;
  if (_languageOneOf is EqualUnmodifiableListView) return _languageOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<int>? _licenceOneOf;
@override List<int>? get licenceOneOf {
  final value = _licenceOneOf;
  if (value == null) return null;
  if (_licenceOneOf is EqualUnmodifiableListView) return _licenceOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  NsfwFilter? nsfw;
 final  List<int>? _privacyOneOf;
@override List<int>? get privacyOneOf {
  final value = _privacyOneOf;
  if (value == null) return null;
  if (_privacyOneOf is EqualUnmodifiableListView) return _privacyOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? search;
@override final  String? skipCount;
@override final  VideoSortCriteria? sort;
@override final  int? start;
 final  List<String>? _tagsAllOf;
@override List<String>? get tagsAllOf {
  final value = _tagsAllOf;
  if (value == null) return null;
  if (_tagsAllOf is EqualUnmodifiableListView) return _tagsAllOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _tagsOneOf;
@override List<String>? get tagsOneOf {
  final value = _tagsOneOf;
  if (value == null) return null;
  if (_tagsOneOf is EqualUnmodifiableListView) return _tagsOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of VideoParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VideoParamsCopyWith<_VideoParams> get copyWith => __$VideoParamsCopyWithImpl<_VideoParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VideoParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VideoParams&&const DeepCollectionEquality().equals(other._autoTagOneOf, _autoTagOneOf)&&const DeepCollectionEquality().equals(other._categoryOneOf, _categoryOneOf)&&(identical(other.count, count) || other.count == count)&&(identical(other.excludeAlreadyWatched, excludeAlreadyWatched) || other.excludeAlreadyWatched == excludeAlreadyWatched)&&(identical(other.hasHLSFiles, hasHLSFiles) || other.hasHLSFiles == hasHLSFiles)&&(identical(other.hasWebVideoFiles, hasWebVideoFiles) || other.hasWebVideoFiles == hasWebVideoFiles)&&(identical(other.host, host) || other.host == host)&&const DeepCollectionEquality().equals(other.include, include)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&(identical(other.isLocal, isLocal) || other.isLocal == isLocal)&&const DeepCollectionEquality().equals(other._languageOneOf, _languageOneOf)&&const DeepCollectionEquality().equals(other._licenceOneOf, _licenceOneOf)&&(identical(other.nsfw, nsfw) || other.nsfw == nsfw)&&const DeepCollectionEquality().equals(other._privacyOneOf, _privacyOneOf)&&(identical(other.search, search) || other.search == search)&&(identical(other.skipCount, skipCount) || other.skipCount == skipCount)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.start, start) || other.start == start)&&const DeepCollectionEquality().equals(other._tagsAllOf, _tagsAllOf)&&const DeepCollectionEquality().equals(other._tagsOneOf, _tagsOneOf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_autoTagOneOf),const DeepCollectionEquality().hash(_categoryOneOf),count,excludeAlreadyWatched,hasHLSFiles,hasWebVideoFiles,host,const DeepCollectionEquality().hash(include),isLive,isLocal,const DeepCollectionEquality().hash(_languageOneOf),const DeepCollectionEquality().hash(_licenceOneOf),nsfw,const DeepCollectionEquality().hash(_privacyOneOf),search,skipCount,sort,start,const DeepCollectionEquality().hash(_tagsAllOf),const DeepCollectionEquality().hash(_tagsOneOf)]);

@override
String toString() {
  return 'VideoParams(autoTagOneOf: $autoTagOneOf, categoryOneOf: $categoryOneOf, count: $count, excludeAlreadyWatched: $excludeAlreadyWatched, hasHLSFiles: $hasHLSFiles, hasWebVideoFiles: $hasWebVideoFiles, host: $host, include: $include, isLive: $isLive, isLocal: $isLocal, languageOneOf: $languageOneOf, licenceOneOf: $licenceOneOf, nsfw: $nsfw, privacyOneOf: $privacyOneOf, search: $search, skipCount: $skipCount, sort: $sort, start: $start, tagsAllOf: $tagsAllOf, tagsOneOf: $tagsOneOf)';
}


}

/// @nodoc
abstract mixin class _$VideoParamsCopyWith<$Res> implements $VideoParamsCopyWith<$Res> {
  factory _$VideoParamsCopyWith(_VideoParams value, $Res Function(_VideoParams) _then) = __$VideoParamsCopyWithImpl;
@override @useResult
$Res call({
 List<String>? autoTagOneOf, List<int>? categoryOneOf, int? count, bool? excludeAlreadyWatched, bool? hasHLSFiles, bool? hasWebVideoFiles, String? host, dynamic include, bool? isLive, bool? isLocal, List<String>? languageOneOf, List<int>? licenceOneOf, NsfwFilter? nsfw, List<int>? privacyOneOf, String? search, String? skipCount, VideoSortCriteria? sort, int? start, List<String>? tagsAllOf, List<String>? tagsOneOf
});




}
/// @nodoc
class __$VideoParamsCopyWithImpl<$Res>
    implements _$VideoParamsCopyWith<$Res> {
  __$VideoParamsCopyWithImpl(this._self, this._then);

  final _VideoParams _self;
  final $Res Function(_VideoParams) _then;

/// Create a copy of VideoParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? autoTagOneOf = freezed,Object? categoryOneOf = freezed,Object? count = freezed,Object? excludeAlreadyWatched = freezed,Object? hasHLSFiles = freezed,Object? hasWebVideoFiles = freezed,Object? host = freezed,Object? include = freezed,Object? isLive = freezed,Object? isLocal = freezed,Object? languageOneOf = freezed,Object? licenceOneOf = freezed,Object? nsfw = freezed,Object? privacyOneOf = freezed,Object? search = freezed,Object? skipCount = freezed,Object? sort = freezed,Object? start = freezed,Object? tagsAllOf = freezed,Object? tagsOneOf = freezed,}) {
  return _then(_VideoParams(
autoTagOneOf: freezed == autoTagOneOf ? _self._autoTagOneOf : autoTagOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,categoryOneOf: freezed == categoryOneOf ? _self._categoryOneOf : categoryOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,excludeAlreadyWatched: freezed == excludeAlreadyWatched ? _self.excludeAlreadyWatched : excludeAlreadyWatched // ignore: cast_nullable_to_non_nullable
as bool?,hasHLSFiles: freezed == hasHLSFiles ? _self.hasHLSFiles : hasHLSFiles // ignore: cast_nullable_to_non_nullable
as bool?,hasWebVideoFiles: freezed == hasWebVideoFiles ? _self.hasWebVideoFiles : hasWebVideoFiles // ignore: cast_nullable_to_non_nullable
as bool?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,include: freezed == include ? _self.include : include // ignore: cast_nullable_to_non_nullable
as dynamic,isLive: freezed == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool?,isLocal: freezed == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool?,languageOneOf: freezed == languageOneOf ? _self._languageOneOf : languageOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,licenceOneOf: freezed == licenceOneOf ? _self._licenceOneOf : licenceOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,nsfw: freezed == nsfw ? _self.nsfw : nsfw // ignore: cast_nullable_to_non_nullable
as NsfwFilter?,privacyOneOf: freezed == privacyOneOf ? _self._privacyOneOf : privacyOneOf // ignore: cast_nullable_to_non_nullable
as List<int>?,search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,skipCount: freezed == skipCount ? _self.skipCount : skipCount // ignore: cast_nullable_to_non_nullable
as String?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as VideoSortCriteria?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,tagsAllOf: freezed == tagsAllOf ? _self._tagsAllOf : tagsAllOf // ignore: cast_nullable_to_non_nullable
as List<String>?,tagsOneOf: freezed == tagsOneOf ? _self._tagsOneOf : tagsOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
