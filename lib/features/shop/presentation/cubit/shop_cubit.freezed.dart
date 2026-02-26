// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shop_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShopState implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState()';
}


}

/// @nodoc
class $ShopStateCopyWith<$Res>  {
$ShopStateCopyWith(ShopState _, $Res Function(ShopState) __);
}


/// Adds pattern-matching-related methods to [ShopState].
extension ShopStatePatterns on ShopState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ShopInitial value)?  initial,TResult Function( ShopLoading value)?  loading,TResult Function( ShopError value)?  error,TResult Function( ShopLoaded value)?  loaded,TResult Function( ShopEmpty value)?  empty,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ShopInitial() when initial != null:
return initial(_that);case ShopLoading() when loading != null:
return loading(_that);case ShopError() when error != null:
return error(_that);case ShopLoaded() when loaded != null:
return loaded(_that);case ShopEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ShopInitial value)  initial,required TResult Function( ShopLoading value)  loading,required TResult Function( ShopError value)  error,required TResult Function( ShopLoaded value)  loaded,required TResult Function( ShopEmpty value)  empty,}){
final _that = this;
switch (_that) {
case ShopInitial():
return initial(_that);case ShopLoading():
return loading(_that);case ShopError():
return error(_that);case ShopLoaded():
return loaded(_that);case ShopEmpty():
return empty(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ShopInitial value)?  initial,TResult? Function( ShopLoading value)?  loading,TResult? Function( ShopError value)?  error,TResult? Function( ShopLoaded value)?  loaded,TResult? Function( ShopEmpty value)?  empty,}){
final _that = this;
switch (_that) {
case ShopInitial() when initial != null:
return initial(_that);case ShopLoading() when loading != null:
return loading(_that);case ShopError() when error != null:
return error(_that);case ShopLoaded() when loaded != null:
return loaded(_that);case ShopEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( String errorMessage)?  error,TResult Function( List<ShopModel> shops,  List<ShopModel> filteredShops,  bool openOnly,  ShopSortType sortType)?  loaded,TResult Function()?  empty,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ShopInitial() when initial != null:
return initial();case ShopLoading() when loading != null:
return loading();case ShopError() when error != null:
return error(_that.errorMessage);case ShopLoaded() when loaded != null:
return loaded(_that.shops,_that.filteredShops,_that.openOnly,_that.sortType);case ShopEmpty() when empty != null:
return empty();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( String errorMessage)  error,required TResult Function( List<ShopModel> shops,  List<ShopModel> filteredShops,  bool openOnly,  ShopSortType sortType)  loaded,required TResult Function()  empty,}) {final _that = this;
switch (_that) {
case ShopInitial():
return initial();case ShopLoading():
return loading();case ShopError():
return error(_that.errorMessage);case ShopLoaded():
return loaded(_that.shops,_that.filteredShops,_that.openOnly,_that.sortType);case ShopEmpty():
return empty();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( String errorMessage)?  error,TResult? Function( List<ShopModel> shops,  List<ShopModel> filteredShops,  bool openOnly,  ShopSortType sortType)?  loaded,TResult? Function()?  empty,}) {final _that = this;
switch (_that) {
case ShopInitial() when initial != null:
return initial();case ShopLoading() when loading != null:
return loading();case ShopError() when error != null:
return error(_that.errorMessage);case ShopLoaded() when loaded != null:
return loaded(_that.shops,_that.filteredShops,_that.openOnly,_that.sortType);case ShopEmpty() when empty != null:
return empty();case _:
  return null;

}
}

}

/// @nodoc


class ShopInitial with DiagnosticableTreeMixin implements ShopState {
  const ShopInitial();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState.initial'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState.initial()';
}


}




/// @nodoc


class ShopLoading with DiagnosticableTreeMixin implements ShopState {
  const ShopLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState.loading'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState.loading()';
}


}




/// @nodoc


class ShopError with DiagnosticableTreeMixin implements ShopState {
  const ShopError({required this.errorMessage});
  

 final  String errorMessage;

/// Create a copy of ShopState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopErrorCopyWith<ShopError> get copyWith => _$ShopErrorCopyWithImpl<ShopError>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState.error'))
    ..add(DiagnosticsProperty('errorMessage', errorMessage));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopError&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,errorMessage);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState.error(errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ShopErrorCopyWith<$Res> implements $ShopStateCopyWith<$Res> {
  factory $ShopErrorCopyWith(ShopError value, $Res Function(ShopError) _then) = _$ShopErrorCopyWithImpl;
@useResult
$Res call({
 String errorMessage
});




}
/// @nodoc
class _$ShopErrorCopyWithImpl<$Res>
    implements $ShopErrorCopyWith<$Res> {
  _$ShopErrorCopyWithImpl(this._self, this._then);

  final ShopError _self;
  final $Res Function(ShopError) _then;

/// Create a copy of ShopState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? errorMessage = null,}) {
  return _then(ShopError(
errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ShopLoaded with DiagnosticableTreeMixin implements ShopState {
  const ShopLoaded({required final  List<ShopModel> shops, final  List<ShopModel> filteredShops = const [], this.openOnly = false, this.sortType = ShopSortType.none}): _shops = shops,_filteredShops = filteredShops;
  

 final  List<ShopModel> _shops;
 List<ShopModel> get shops {
  if (_shops is EqualUnmodifiableListView) return _shops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_shops);
}

 final  List<ShopModel> _filteredShops;
@JsonKey() List<ShopModel> get filteredShops {
  if (_filteredShops is EqualUnmodifiableListView) return _filteredShops;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredShops);
}

@JsonKey() final  bool openOnly;
@JsonKey() final  ShopSortType sortType;

/// Create a copy of ShopState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopLoadedCopyWith<ShopLoaded> get copyWith => _$ShopLoadedCopyWithImpl<ShopLoaded>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState.loaded'))
    ..add(DiagnosticsProperty('shops', shops))..add(DiagnosticsProperty('filteredShops', filteredShops))..add(DiagnosticsProperty('openOnly', openOnly))..add(DiagnosticsProperty('sortType', sortType));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopLoaded&&const DeepCollectionEquality().equals(other._shops, _shops)&&const DeepCollectionEquality().equals(other._filteredShops, _filteredShops)&&(identical(other.openOnly, openOnly) || other.openOnly == openOnly)&&(identical(other.sortType, sortType) || other.sortType == sortType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_shops),const DeepCollectionEquality().hash(_filteredShops),openOnly,sortType);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState.loaded(shops: $shops, filteredShops: $filteredShops, openOnly: $openOnly, sortType: $sortType)';
}


}

/// @nodoc
abstract mixin class $ShopLoadedCopyWith<$Res> implements $ShopStateCopyWith<$Res> {
  factory $ShopLoadedCopyWith(ShopLoaded value, $Res Function(ShopLoaded) _then) = _$ShopLoadedCopyWithImpl;
@useResult
$Res call({
 List<ShopModel> shops, List<ShopModel> filteredShops, bool openOnly, ShopSortType sortType
});




}
/// @nodoc
class _$ShopLoadedCopyWithImpl<$Res>
    implements $ShopLoadedCopyWith<$Res> {
  _$ShopLoadedCopyWithImpl(this._self, this._then);

  final ShopLoaded _self;
  final $Res Function(ShopLoaded) _then;

/// Create a copy of ShopState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? shops = null,Object? filteredShops = null,Object? openOnly = null,Object? sortType = null,}) {
  return _then(ShopLoaded(
shops: null == shops ? _self._shops : shops // ignore: cast_nullable_to_non_nullable
as List<ShopModel>,filteredShops: null == filteredShops ? _self._filteredShops : filteredShops // ignore: cast_nullable_to_non_nullable
as List<ShopModel>,openOnly: null == openOnly ? _self.openOnly : openOnly // ignore: cast_nullable_to_non_nullable
as bool,sortType: null == sortType ? _self.sortType : sortType // ignore: cast_nullable_to_non_nullable
as ShopSortType,
  ));
}


}

/// @nodoc


class ShopEmpty with DiagnosticableTreeMixin implements ShopState {
  const ShopEmpty();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ShopState.empty'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ShopState.empty()';
}


}




// dart format on
