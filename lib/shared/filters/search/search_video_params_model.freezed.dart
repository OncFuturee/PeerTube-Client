// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_video_params_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchVideosParams {

 String get search; List<String>? get categoryOneOf; bool? get isLive; List<String>? get tagsOneOf; List<String>? get tagsAllOf; List<String>? get licenceOneOf; List<String>? get languageOneOf; NsfwFilter? get nsfw; bool? get isLocal; String? get privacy; List<String>? get uuids; bool? get hasHLSFiles; bool? get hasWebVideoFiles; bool? get skipCount; int? get start; int? get count; VideoSearchTarget? get searchTarget; VideoSearchSortCriteria? get sort; bool? get excludeAlreadyWatched; String? get host; DateTime? get startDate; DateTime? get endDate; DateTime? get originallyPublishedStartDate; DateTime? get originallyPublishedEndDate; int? get durationMin; int? get durationMax; String? get filterTag; List<String>? get filterTagAdditionalHosts;
/// Create a copy of SearchVideosParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchVideosParamsCopyWith<SearchVideosParams> get copyWith => _$SearchVideosParamsCopyWithImpl<SearchVideosParams>(this as SearchVideosParams, _$identity);

  /// Serializes this SearchVideosParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchVideosParams&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other.categoryOneOf, categoryOneOf)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&const DeepCollectionEquality().equals(other.tagsOneOf, tagsOneOf)&&const DeepCollectionEquality().equals(other.tagsAllOf, tagsAllOf)&&const DeepCollectionEquality().equals(other.licenceOneOf, licenceOneOf)&&const DeepCollectionEquality().equals(other.languageOneOf, languageOneOf)&&(identical(other.nsfw, nsfw) || other.nsfw == nsfw)&&(identical(other.isLocal, isLocal) || other.isLocal == isLocal)&&(identical(other.privacy, privacy) || other.privacy == privacy)&&const DeepCollectionEquality().equals(other.uuids, uuids)&&(identical(other.hasHLSFiles, hasHLSFiles) || other.hasHLSFiles == hasHLSFiles)&&(identical(other.hasWebVideoFiles, hasWebVideoFiles) || other.hasWebVideoFiles == hasWebVideoFiles)&&(identical(other.skipCount, skipCount) || other.skipCount == skipCount)&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.searchTarget, searchTarget) || other.searchTarget == searchTarget)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.excludeAlreadyWatched, excludeAlreadyWatched) || other.excludeAlreadyWatched == excludeAlreadyWatched)&&(identical(other.host, host) || other.host == host)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.originallyPublishedStartDate, originallyPublishedStartDate) || other.originallyPublishedStartDate == originallyPublishedStartDate)&&(identical(other.originallyPublishedEndDate, originallyPublishedEndDate) || other.originallyPublishedEndDate == originallyPublishedEndDate)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.durationMax, durationMax) || other.durationMax == durationMax)&&(identical(other.filterTag, filterTag) || other.filterTag == filterTag)&&const DeepCollectionEquality().equals(other.filterTagAdditionalHosts, filterTagAdditionalHosts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,search,const DeepCollectionEquality().hash(categoryOneOf),isLive,const DeepCollectionEquality().hash(tagsOneOf),const DeepCollectionEquality().hash(tagsAllOf),const DeepCollectionEquality().hash(licenceOneOf),const DeepCollectionEquality().hash(languageOneOf),nsfw,isLocal,privacy,const DeepCollectionEquality().hash(uuids),hasHLSFiles,hasWebVideoFiles,skipCount,start,count,searchTarget,sort,excludeAlreadyWatched,host,startDate,endDate,originallyPublishedStartDate,originallyPublishedEndDate,durationMin,durationMax,filterTag,const DeepCollectionEquality().hash(filterTagAdditionalHosts)]);

@override
String toString() {
  return 'SearchVideosParams(search: $search, categoryOneOf: $categoryOneOf, isLive: $isLive, tagsOneOf: $tagsOneOf, tagsAllOf: $tagsAllOf, licenceOneOf: $licenceOneOf, languageOneOf: $languageOneOf, nsfw: $nsfw, isLocal: $isLocal, privacy: $privacy, uuids: $uuids, hasHLSFiles: $hasHLSFiles, hasWebVideoFiles: $hasWebVideoFiles, skipCount: $skipCount, start: $start, count: $count, searchTarget: $searchTarget, sort: $sort, excludeAlreadyWatched: $excludeAlreadyWatched, host: $host, startDate: $startDate, endDate: $endDate, originallyPublishedStartDate: $originallyPublishedStartDate, originallyPublishedEndDate: $originallyPublishedEndDate, durationMin: $durationMin, durationMax: $durationMax, filterTag: $filterTag, filterTagAdditionalHosts: $filterTagAdditionalHosts)';
}


}

/// @nodoc
abstract mixin class $SearchVideosParamsCopyWith<$Res>  {
  factory $SearchVideosParamsCopyWith(SearchVideosParams value, $Res Function(SearchVideosParams) _then) = _$SearchVideosParamsCopyWithImpl;
@useResult
$Res call({
 String search, List<String>? categoryOneOf, bool? isLive, List<String>? tagsOneOf, List<String>? tagsAllOf, List<String>? licenceOneOf, List<String>? languageOneOf, NsfwFilter? nsfw, bool? isLocal, String? privacy, List<String>? uuids, bool? hasHLSFiles, bool? hasWebVideoFiles, bool? skipCount, int? start, int? count, VideoSearchTarget? searchTarget, VideoSearchSortCriteria? sort, bool? excludeAlreadyWatched, String? host, DateTime? startDate, DateTime? endDate, DateTime? originallyPublishedStartDate, DateTime? originallyPublishedEndDate, int? durationMin, int? durationMax, String? filterTag, List<String>? filterTagAdditionalHosts
});




}
/// @nodoc
class _$SearchVideosParamsCopyWithImpl<$Res>
    implements $SearchVideosParamsCopyWith<$Res> {
  _$SearchVideosParamsCopyWithImpl(this._self, this._then);

  final SearchVideosParams _self;
  final $Res Function(SearchVideosParams) _then;

/// Create a copy of SearchVideosParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? categoryOneOf = freezed,Object? isLive = freezed,Object? tagsOneOf = freezed,Object? tagsAllOf = freezed,Object? licenceOneOf = freezed,Object? languageOneOf = freezed,Object? nsfw = freezed,Object? isLocal = freezed,Object? privacy = freezed,Object? uuids = freezed,Object? hasHLSFiles = freezed,Object? hasWebVideoFiles = freezed,Object? skipCount = freezed,Object? start = freezed,Object? count = freezed,Object? searchTarget = freezed,Object? sort = freezed,Object? excludeAlreadyWatched = freezed,Object? host = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? originallyPublishedStartDate = freezed,Object? originallyPublishedEndDate = freezed,Object? durationMin = freezed,Object? durationMax = freezed,Object? filterTag = freezed,Object? filterTagAdditionalHosts = freezed,}) {
  return _then(_self.copyWith(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,categoryOneOf: freezed == categoryOneOf ? _self.categoryOneOf : categoryOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,isLive: freezed == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool?,tagsOneOf: freezed == tagsOneOf ? _self.tagsOneOf : tagsOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,tagsAllOf: freezed == tagsAllOf ? _self.tagsAllOf : tagsAllOf // ignore: cast_nullable_to_non_nullable
as List<String>?,licenceOneOf: freezed == licenceOneOf ? _self.licenceOneOf : licenceOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,languageOneOf: freezed == languageOneOf ? _self.languageOneOf : languageOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,nsfw: freezed == nsfw ? _self.nsfw : nsfw // ignore: cast_nullable_to_non_nullable
as NsfwFilter?,isLocal: freezed == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool?,privacy: freezed == privacy ? _self.privacy : privacy // ignore: cast_nullable_to_non_nullable
as String?,uuids: freezed == uuids ? _self.uuids : uuids // ignore: cast_nullable_to_non_nullable
as List<String>?,hasHLSFiles: freezed == hasHLSFiles ? _self.hasHLSFiles : hasHLSFiles // ignore: cast_nullable_to_non_nullable
as bool?,hasWebVideoFiles: freezed == hasWebVideoFiles ? _self.hasWebVideoFiles : hasWebVideoFiles // ignore: cast_nullable_to_non_nullable
as bool?,skipCount: freezed == skipCount ? _self.skipCount : skipCount // ignore: cast_nullable_to_non_nullable
as bool?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,searchTarget: freezed == searchTarget ? _self.searchTarget : searchTarget // ignore: cast_nullable_to_non_nullable
as VideoSearchTarget?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as VideoSearchSortCriteria?,excludeAlreadyWatched: freezed == excludeAlreadyWatched ? _self.excludeAlreadyWatched : excludeAlreadyWatched // ignore: cast_nullable_to_non_nullable
as bool?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,originallyPublishedStartDate: freezed == originallyPublishedStartDate ? _self.originallyPublishedStartDate : originallyPublishedStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,originallyPublishedEndDate: freezed == originallyPublishedEndDate ? _self.originallyPublishedEndDate : originallyPublishedEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,durationMax: freezed == durationMax ? _self.durationMax : durationMax // ignore: cast_nullable_to_non_nullable
as int?,filterTag: freezed == filterTag ? _self.filterTag : filterTag // ignore: cast_nullable_to_non_nullable
as String?,filterTagAdditionalHosts: freezed == filterTagAdditionalHosts ? _self.filterTagAdditionalHosts : filterTagAdditionalHosts // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchVideosParams].
extension SearchVideosParamsPatterns on SearchVideosParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchVideosParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchVideosParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchVideosParams value)  $default,){
final _that = this;
switch (_that) {
case _SearchVideosParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchVideosParams value)?  $default,){
final _that = this;
switch (_that) {
case _SearchVideosParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  List<String>? categoryOneOf,  bool? isLive,  List<String>? tagsOneOf,  List<String>? tagsAllOf,  List<String>? licenceOneOf,  List<String>? languageOneOf,  NsfwFilter? nsfw,  bool? isLocal,  String? privacy,  List<String>? uuids,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  bool? skipCount,  int? start,  int? count,  VideoSearchTarget? searchTarget,  VideoSearchSortCriteria? sort,  bool? excludeAlreadyWatched,  String? host,  DateTime? startDate,  DateTime? endDate,  DateTime? originallyPublishedStartDate,  DateTime? originallyPublishedEndDate,  int? durationMin,  int? durationMax,  String? filterTag,  List<String>? filterTagAdditionalHosts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchVideosParams() when $default != null:
return $default(_that.search,_that.categoryOneOf,_that.isLive,_that.tagsOneOf,_that.tagsAllOf,_that.licenceOneOf,_that.languageOneOf,_that.nsfw,_that.isLocal,_that.privacy,_that.uuids,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.skipCount,_that.start,_that.count,_that.searchTarget,_that.sort,_that.excludeAlreadyWatched,_that.host,_that.startDate,_that.endDate,_that.originallyPublishedStartDate,_that.originallyPublishedEndDate,_that.durationMin,_that.durationMax,_that.filterTag,_that.filterTagAdditionalHosts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  List<String>? categoryOneOf,  bool? isLive,  List<String>? tagsOneOf,  List<String>? tagsAllOf,  List<String>? licenceOneOf,  List<String>? languageOneOf,  NsfwFilter? nsfw,  bool? isLocal,  String? privacy,  List<String>? uuids,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  bool? skipCount,  int? start,  int? count,  VideoSearchTarget? searchTarget,  VideoSearchSortCriteria? sort,  bool? excludeAlreadyWatched,  String? host,  DateTime? startDate,  DateTime? endDate,  DateTime? originallyPublishedStartDate,  DateTime? originallyPublishedEndDate,  int? durationMin,  int? durationMax,  String? filterTag,  List<String>? filterTagAdditionalHosts)  $default,) {final _that = this;
switch (_that) {
case _SearchVideosParams():
return $default(_that.search,_that.categoryOneOf,_that.isLive,_that.tagsOneOf,_that.tagsAllOf,_that.licenceOneOf,_that.languageOneOf,_that.nsfw,_that.isLocal,_that.privacy,_that.uuids,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.skipCount,_that.start,_that.count,_that.searchTarget,_that.sort,_that.excludeAlreadyWatched,_that.host,_that.startDate,_that.endDate,_that.originallyPublishedStartDate,_that.originallyPublishedEndDate,_that.durationMin,_that.durationMax,_that.filterTag,_that.filterTagAdditionalHosts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  List<String>? categoryOneOf,  bool? isLive,  List<String>? tagsOneOf,  List<String>? tagsAllOf,  List<String>? licenceOneOf,  List<String>? languageOneOf,  NsfwFilter? nsfw,  bool? isLocal,  String? privacy,  List<String>? uuids,  bool? hasHLSFiles,  bool? hasWebVideoFiles,  bool? skipCount,  int? start,  int? count,  VideoSearchTarget? searchTarget,  VideoSearchSortCriteria? sort,  bool? excludeAlreadyWatched,  String? host,  DateTime? startDate,  DateTime? endDate,  DateTime? originallyPublishedStartDate,  DateTime? originallyPublishedEndDate,  int? durationMin,  int? durationMax,  String? filterTag,  List<String>? filterTagAdditionalHosts)?  $default,) {final _that = this;
switch (_that) {
case _SearchVideosParams() when $default != null:
return $default(_that.search,_that.categoryOneOf,_that.isLive,_that.tagsOneOf,_that.tagsAllOf,_that.licenceOneOf,_that.languageOneOf,_that.nsfw,_that.isLocal,_that.privacy,_that.uuids,_that.hasHLSFiles,_that.hasWebVideoFiles,_that.skipCount,_that.start,_that.count,_that.searchTarget,_that.sort,_that.excludeAlreadyWatched,_that.host,_that.startDate,_that.endDate,_that.originallyPublishedStartDate,_that.originallyPublishedEndDate,_that.durationMin,_that.durationMax,_that.filterTag,_that.filterTagAdditionalHosts);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(includeIfNull: false)
class _SearchVideosParams implements SearchVideosParams {
  const _SearchVideosParams({required this.search, final  List<String>? categoryOneOf, this.isLive, final  List<String>? tagsOneOf, final  List<String>? tagsAllOf, final  List<String>? licenceOneOf, final  List<String>? languageOneOf, this.nsfw, this.isLocal, this.privacy, final  List<String>? uuids, this.hasHLSFiles, this.hasWebVideoFiles, this.skipCount, this.start, this.count, this.searchTarget, this.sort, this.excludeAlreadyWatched, this.host, this.startDate, this.endDate, this.originallyPublishedStartDate, this.originallyPublishedEndDate, this.durationMin, this.durationMax, this.filterTag, final  List<String>? filterTagAdditionalHosts}): _categoryOneOf = categoryOneOf,_tagsOneOf = tagsOneOf,_tagsAllOf = tagsAllOf,_licenceOneOf = licenceOneOf,_languageOneOf = languageOneOf,_uuids = uuids,_filterTagAdditionalHosts = filterTagAdditionalHosts;
  factory _SearchVideosParams.fromJson(Map<String, dynamic> json) => _$SearchVideosParamsFromJson(json);

@override final  String search;
 final  List<String>? _categoryOneOf;
@override List<String>? get categoryOneOf {
  final value = _categoryOneOf;
  if (value == null) return null;
  if (_categoryOneOf is EqualUnmodifiableListView) return _categoryOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? isLive;
 final  List<String>? _tagsOneOf;
@override List<String>? get tagsOneOf {
  final value = _tagsOneOf;
  if (value == null) return null;
  if (_tagsOneOf is EqualUnmodifiableListView) return _tagsOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _tagsAllOf;
@override List<String>? get tagsAllOf {
  final value = _tagsAllOf;
  if (value == null) return null;
  if (_tagsAllOf is EqualUnmodifiableListView) return _tagsAllOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _licenceOneOf;
@override List<String>? get licenceOneOf {
  final value = _licenceOneOf;
  if (value == null) return null;
  if (_licenceOneOf is EqualUnmodifiableListView) return _licenceOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _languageOneOf;
@override List<String>? get languageOneOf {
  final value = _languageOneOf;
  if (value == null) return null;
  if (_languageOneOf is EqualUnmodifiableListView) return _languageOneOf;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  NsfwFilter? nsfw;
@override final  bool? isLocal;
@override final  String? privacy;
 final  List<String>? _uuids;
@override List<String>? get uuids {
  final value = _uuids;
  if (value == null) return null;
  if (_uuids is EqualUnmodifiableListView) return _uuids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? hasHLSFiles;
@override final  bool? hasWebVideoFiles;
@override final  bool? skipCount;
@override final  int? start;
@override final  int? count;
@override final  VideoSearchTarget? searchTarget;
@override final  VideoSearchSortCriteria? sort;
@override final  bool? excludeAlreadyWatched;
@override final  String? host;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  DateTime? originallyPublishedStartDate;
@override final  DateTime? originallyPublishedEndDate;
@override final  int? durationMin;
@override final  int? durationMax;
@override final  String? filterTag;
 final  List<String>? _filterTagAdditionalHosts;
@override List<String>? get filterTagAdditionalHosts {
  final value = _filterTagAdditionalHosts;
  if (value == null) return null;
  if (_filterTagAdditionalHosts is EqualUnmodifiableListView) return _filterTagAdditionalHosts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SearchVideosParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchVideosParamsCopyWith<_SearchVideosParams> get copyWith => __$SearchVideosParamsCopyWithImpl<_SearchVideosParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchVideosParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchVideosParams&&(identical(other.search, search) || other.search == search)&&const DeepCollectionEquality().equals(other._categoryOneOf, _categoryOneOf)&&(identical(other.isLive, isLive) || other.isLive == isLive)&&const DeepCollectionEquality().equals(other._tagsOneOf, _tagsOneOf)&&const DeepCollectionEquality().equals(other._tagsAllOf, _tagsAllOf)&&const DeepCollectionEquality().equals(other._licenceOneOf, _licenceOneOf)&&const DeepCollectionEquality().equals(other._languageOneOf, _languageOneOf)&&(identical(other.nsfw, nsfw) || other.nsfw == nsfw)&&(identical(other.isLocal, isLocal) || other.isLocal == isLocal)&&(identical(other.privacy, privacy) || other.privacy == privacy)&&const DeepCollectionEquality().equals(other._uuids, _uuids)&&(identical(other.hasHLSFiles, hasHLSFiles) || other.hasHLSFiles == hasHLSFiles)&&(identical(other.hasWebVideoFiles, hasWebVideoFiles) || other.hasWebVideoFiles == hasWebVideoFiles)&&(identical(other.skipCount, skipCount) || other.skipCount == skipCount)&&(identical(other.start, start) || other.start == start)&&(identical(other.count, count) || other.count == count)&&(identical(other.searchTarget, searchTarget) || other.searchTarget == searchTarget)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.excludeAlreadyWatched, excludeAlreadyWatched) || other.excludeAlreadyWatched == excludeAlreadyWatched)&&(identical(other.host, host) || other.host == host)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.originallyPublishedStartDate, originallyPublishedStartDate) || other.originallyPublishedStartDate == originallyPublishedStartDate)&&(identical(other.originallyPublishedEndDate, originallyPublishedEndDate) || other.originallyPublishedEndDate == originallyPublishedEndDate)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.durationMax, durationMax) || other.durationMax == durationMax)&&(identical(other.filterTag, filterTag) || other.filterTag == filterTag)&&const DeepCollectionEquality().equals(other._filterTagAdditionalHosts, _filterTagAdditionalHosts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,search,const DeepCollectionEquality().hash(_categoryOneOf),isLive,const DeepCollectionEquality().hash(_tagsOneOf),const DeepCollectionEquality().hash(_tagsAllOf),const DeepCollectionEquality().hash(_licenceOneOf),const DeepCollectionEquality().hash(_languageOneOf),nsfw,isLocal,privacy,const DeepCollectionEquality().hash(_uuids),hasHLSFiles,hasWebVideoFiles,skipCount,start,count,searchTarget,sort,excludeAlreadyWatched,host,startDate,endDate,originallyPublishedStartDate,originallyPublishedEndDate,durationMin,durationMax,filterTag,const DeepCollectionEquality().hash(_filterTagAdditionalHosts)]);

@override
String toString() {
  return 'SearchVideosParams(search: $search, categoryOneOf: $categoryOneOf, isLive: $isLive, tagsOneOf: $tagsOneOf, tagsAllOf: $tagsAllOf, licenceOneOf: $licenceOneOf, languageOneOf: $languageOneOf, nsfw: $nsfw, isLocal: $isLocal, privacy: $privacy, uuids: $uuids, hasHLSFiles: $hasHLSFiles, hasWebVideoFiles: $hasWebVideoFiles, skipCount: $skipCount, start: $start, count: $count, searchTarget: $searchTarget, sort: $sort, excludeAlreadyWatched: $excludeAlreadyWatched, host: $host, startDate: $startDate, endDate: $endDate, originallyPublishedStartDate: $originallyPublishedStartDate, originallyPublishedEndDate: $originallyPublishedEndDate, durationMin: $durationMin, durationMax: $durationMax, filterTag: $filterTag, filterTagAdditionalHosts: $filterTagAdditionalHosts)';
}


}

/// @nodoc
abstract mixin class _$SearchVideosParamsCopyWith<$Res> implements $SearchVideosParamsCopyWith<$Res> {
  factory _$SearchVideosParamsCopyWith(_SearchVideosParams value, $Res Function(_SearchVideosParams) _then) = __$SearchVideosParamsCopyWithImpl;
@override @useResult
$Res call({
 String search, List<String>? categoryOneOf, bool? isLive, List<String>? tagsOneOf, List<String>? tagsAllOf, List<String>? licenceOneOf, List<String>? languageOneOf, NsfwFilter? nsfw, bool? isLocal, String? privacy, List<String>? uuids, bool? hasHLSFiles, bool? hasWebVideoFiles, bool? skipCount, int? start, int? count, VideoSearchTarget? searchTarget, VideoSearchSortCriteria? sort, bool? excludeAlreadyWatched, String? host, DateTime? startDate, DateTime? endDate, DateTime? originallyPublishedStartDate, DateTime? originallyPublishedEndDate, int? durationMin, int? durationMax, String? filterTag, List<String>? filterTagAdditionalHosts
});




}
/// @nodoc
class __$SearchVideosParamsCopyWithImpl<$Res>
    implements _$SearchVideosParamsCopyWith<$Res> {
  __$SearchVideosParamsCopyWithImpl(this._self, this._then);

  final _SearchVideosParams _self;
  final $Res Function(_SearchVideosParams) _then;

/// Create a copy of SearchVideosParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? categoryOneOf = freezed,Object? isLive = freezed,Object? tagsOneOf = freezed,Object? tagsAllOf = freezed,Object? licenceOneOf = freezed,Object? languageOneOf = freezed,Object? nsfw = freezed,Object? isLocal = freezed,Object? privacy = freezed,Object? uuids = freezed,Object? hasHLSFiles = freezed,Object? hasWebVideoFiles = freezed,Object? skipCount = freezed,Object? start = freezed,Object? count = freezed,Object? searchTarget = freezed,Object? sort = freezed,Object? excludeAlreadyWatched = freezed,Object? host = freezed,Object? startDate = freezed,Object? endDate = freezed,Object? originallyPublishedStartDate = freezed,Object? originallyPublishedEndDate = freezed,Object? durationMin = freezed,Object? durationMax = freezed,Object? filterTag = freezed,Object? filterTagAdditionalHosts = freezed,}) {
  return _then(_SearchVideosParams(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,categoryOneOf: freezed == categoryOneOf ? _self._categoryOneOf : categoryOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,isLive: freezed == isLive ? _self.isLive : isLive // ignore: cast_nullable_to_non_nullable
as bool?,tagsOneOf: freezed == tagsOneOf ? _self._tagsOneOf : tagsOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,tagsAllOf: freezed == tagsAllOf ? _self._tagsAllOf : tagsAllOf // ignore: cast_nullable_to_non_nullable
as List<String>?,licenceOneOf: freezed == licenceOneOf ? _self._licenceOneOf : licenceOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,languageOneOf: freezed == languageOneOf ? _self._languageOneOf : languageOneOf // ignore: cast_nullable_to_non_nullable
as List<String>?,nsfw: freezed == nsfw ? _self.nsfw : nsfw // ignore: cast_nullable_to_non_nullable
as NsfwFilter?,isLocal: freezed == isLocal ? _self.isLocal : isLocal // ignore: cast_nullable_to_non_nullable
as bool?,privacy: freezed == privacy ? _self.privacy : privacy // ignore: cast_nullable_to_non_nullable
as String?,uuids: freezed == uuids ? _self._uuids : uuids // ignore: cast_nullable_to_non_nullable
as List<String>?,hasHLSFiles: freezed == hasHLSFiles ? _self.hasHLSFiles : hasHLSFiles // ignore: cast_nullable_to_non_nullable
as bool?,hasWebVideoFiles: freezed == hasWebVideoFiles ? _self.hasWebVideoFiles : hasWebVideoFiles // ignore: cast_nullable_to_non_nullable
as bool?,skipCount: freezed == skipCount ? _self.skipCount : skipCount // ignore: cast_nullable_to_non_nullable
as bool?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,searchTarget: freezed == searchTarget ? _self.searchTarget : searchTarget // ignore: cast_nullable_to_non_nullable
as VideoSearchTarget?,sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as VideoSearchSortCriteria?,excludeAlreadyWatched: freezed == excludeAlreadyWatched ? _self.excludeAlreadyWatched : excludeAlreadyWatched // ignore: cast_nullable_to_non_nullable
as bool?,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,originallyPublishedStartDate: freezed == originallyPublishedStartDate ? _self.originallyPublishedStartDate : originallyPublishedStartDate // ignore: cast_nullable_to_non_nullable
as DateTime?,originallyPublishedEndDate: freezed == originallyPublishedEndDate ? _self.originallyPublishedEndDate : originallyPublishedEndDate // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,durationMax: freezed == durationMax ? _self.durationMax : durationMax // ignore: cast_nullable_to_non_nullable
as int?,filterTag: freezed == filterTag ? _self.filterTag : filterTag // ignore: cast_nullable_to_non_nullable
as String?,filterTagAdditionalHosts: freezed == filterTagAdditionalHosts ? _self._filterTagAdditionalHosts : filterTagAdditionalHosts // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
