// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mock_debug_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MockDebugState {

 bool get failNextLoadOnce; bool get failNextSaveOnce; bool get forceEmptyOnce; bool get useSpecFiveSecondDelay;
/// Create a copy of MockDebugState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MockDebugStateCopyWith<MockDebugState> get copyWith => _$MockDebugStateCopyWithImpl<MockDebugState>(this as MockDebugState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MockDebugState&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.forceEmptyOnce, forceEmptyOnce) || other.forceEmptyOnce == forceEmptyOnce)&&(identical(other.useSpecFiveSecondDelay, useSpecFiveSecondDelay) || other.useSpecFiveSecondDelay == useSpecFiveSecondDelay));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,forceEmptyOnce,useSpecFiveSecondDelay);

@override
String toString() {
  return 'MockDebugState(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, forceEmptyOnce: $forceEmptyOnce, useSpecFiveSecondDelay: $useSpecFiveSecondDelay)';
}


}

/// @nodoc
abstract mixin class $MockDebugStateCopyWith<$Res>  {
  factory $MockDebugStateCopyWith(MockDebugState value, $Res Function(MockDebugState) _then) = _$MockDebugStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool forceEmptyOnce, bool useSpecFiveSecondDelay
});




}
/// @nodoc
class _$MockDebugStateCopyWithImpl<$Res>
    implements $MockDebugStateCopyWith<$Res> {
  _$MockDebugStateCopyWithImpl(this._self, this._then);

  final MockDebugState _self;
  final $Res Function(MockDebugState) _then;

/// Create a copy of MockDebugState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? forceEmptyOnce = null,Object? useSpecFiveSecondDelay = null,}) {
  return _then(_self.copyWith(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,forceEmptyOnce: null == forceEmptyOnce ? _self.forceEmptyOnce : forceEmptyOnce // ignore: cast_nullable_to_non_nullable
as bool,useSpecFiveSecondDelay: null == useSpecFiveSecondDelay ? _self.useSpecFiveSecondDelay : useSpecFiveSecondDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MockDebugState].
extension MockDebugStatePatterns on MockDebugState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MockDebugState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MockDebugState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MockDebugState value)  $default,){
final _that = this;
switch (_that) {
case _MockDebugState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MockDebugState value)?  $default,){
final _that = this;
switch (_that) {
case _MockDebugState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce,  bool useSpecFiveSecondDelay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MockDebugState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce,_that.useSpecFiveSecondDelay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce,  bool useSpecFiveSecondDelay)  $default,) {final _that = this;
switch (_that) {
case _MockDebugState():
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce,_that.useSpecFiveSecondDelay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoadOnce,  bool failNextSaveOnce,  bool forceEmptyOnce,  bool useSpecFiveSecondDelay)?  $default,) {final _that = this;
switch (_that) {
case _MockDebugState() when $default != null:
return $default(_that.failNextLoadOnce,_that.failNextSaveOnce,_that.forceEmptyOnce,_that.useSpecFiveSecondDelay);case _:
  return null;

}
}

}

/// @nodoc


class _MockDebugState extends MockDebugState {
  const _MockDebugState({this.failNextLoadOnce = false, this.failNextSaveOnce = false, this.forceEmptyOnce = false, this.useSpecFiveSecondDelay = true}): super._();
  

@override@JsonKey() final  bool failNextLoadOnce;
@override@JsonKey() final  bool failNextSaveOnce;
@override@JsonKey() final  bool forceEmptyOnce;
@override@JsonKey() final  bool useSpecFiveSecondDelay;

/// Create a copy of MockDebugState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MockDebugStateCopyWith<_MockDebugState> get copyWith => __$MockDebugStateCopyWithImpl<_MockDebugState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MockDebugState&&(identical(other.failNextLoadOnce, failNextLoadOnce) || other.failNextLoadOnce == failNextLoadOnce)&&(identical(other.failNextSaveOnce, failNextSaveOnce) || other.failNextSaveOnce == failNextSaveOnce)&&(identical(other.forceEmptyOnce, forceEmptyOnce) || other.forceEmptyOnce == forceEmptyOnce)&&(identical(other.useSpecFiveSecondDelay, useSpecFiveSecondDelay) || other.useSpecFiveSecondDelay == useSpecFiveSecondDelay));
}


@override
int get hashCode => Object.hash(runtimeType,failNextLoadOnce,failNextSaveOnce,forceEmptyOnce,useSpecFiveSecondDelay);

@override
String toString() {
  return 'MockDebugState(failNextLoadOnce: $failNextLoadOnce, failNextSaveOnce: $failNextSaveOnce, forceEmptyOnce: $forceEmptyOnce, useSpecFiveSecondDelay: $useSpecFiveSecondDelay)';
}


}

/// @nodoc
abstract mixin class _$MockDebugStateCopyWith<$Res> implements $MockDebugStateCopyWith<$Res> {
  factory _$MockDebugStateCopyWith(_MockDebugState value, $Res Function(_MockDebugState) _then) = __$MockDebugStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoadOnce, bool failNextSaveOnce, bool forceEmptyOnce, bool useSpecFiveSecondDelay
});




}
/// @nodoc
class __$MockDebugStateCopyWithImpl<$Res>
    implements _$MockDebugStateCopyWith<$Res> {
  __$MockDebugStateCopyWithImpl(this._self, this._then);

  final _MockDebugState _self;
  final $Res Function(_MockDebugState) _then;

/// Create a copy of MockDebugState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoadOnce = null,Object? failNextSaveOnce = null,Object? forceEmptyOnce = null,Object? useSpecFiveSecondDelay = null,}) {
  return _then(_MockDebugState(
failNextLoadOnce: null == failNextLoadOnce ? _self.failNextLoadOnce : failNextLoadOnce // ignore: cast_nullable_to_non_nullable
as bool,failNextSaveOnce: null == failNextSaveOnce ? _self.failNextSaveOnce : failNextSaveOnce // ignore: cast_nullable_to_non_nullable
as bool,forceEmptyOnce: null == forceEmptyOnce ? _self.forceEmptyOnce : forceEmptyOnce // ignore: cast_nullable_to_non_nullable
as bool,useSpecFiveSecondDelay: null == useSpecFiveSecondDelay ? _self.useSpecFiveSecondDelay : useSpecFiveSecondDelay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
