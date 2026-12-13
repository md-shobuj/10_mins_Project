// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure()';
}


}

/// @nodoc
class $NoticeFailureCopyWith<$Res>  {
$NoticeFailureCopyWith(NoticeFailure _, $Res Function(NoticeFailure) __);
}


/// Adds pattern-matching-related methods to [NoticeFailure].
extension NoticeFailurePatterns on NoticeFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NetworkNoticeFailure value)?  network,TResult Function( SaveFailedNoticeFailure value)?  saveFailed,TResult Function( UnexpectedNoticeFailure value)?  unexpected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NetworkNoticeFailure() when network != null:
return network(_that);case SaveFailedNoticeFailure() when saveFailed != null:
return saveFailed(_that);case UnexpectedNoticeFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NetworkNoticeFailure value)  network,required TResult Function( SaveFailedNoticeFailure value)  saveFailed,required TResult Function( UnexpectedNoticeFailure value)  unexpected,}){
final _that = this;
switch (_that) {
case NetworkNoticeFailure():
return network(_that);case SaveFailedNoticeFailure():
return saveFailed(_that);case UnexpectedNoticeFailure():
return unexpected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NetworkNoticeFailure value)?  network,TResult? Function( SaveFailedNoticeFailure value)?  saveFailed,TResult? Function( UnexpectedNoticeFailure value)?  unexpected,}){
final _that = this;
switch (_that) {
case NetworkNoticeFailure() when network != null:
return network(_that);case SaveFailedNoticeFailure() when saveFailed != null:
return saveFailed(_that);case UnexpectedNoticeFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  network,TResult Function()?  saveFailed,TResult Function()?  unexpected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NetworkNoticeFailure() when network != null:
return network();case SaveFailedNoticeFailure() when saveFailed != null:
return saveFailed();case UnexpectedNoticeFailure() when unexpected != null:
return unexpected();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  network,required TResult Function()  saveFailed,required TResult Function()  unexpected,}) {final _that = this;
switch (_that) {
case NetworkNoticeFailure():
return network();case SaveFailedNoticeFailure():
return saveFailed();case UnexpectedNoticeFailure():
return unexpected();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  network,TResult? Function()?  saveFailed,TResult? Function()?  unexpected,}) {final _that = this;
switch (_that) {
case NetworkNoticeFailure() when network != null:
return network();case SaveFailedNoticeFailure() when saveFailed != null:
return saveFailed();case UnexpectedNoticeFailure() when unexpected != null:
return unexpected();case _:
  return null;

}
}

}

/// @nodoc


class NetworkNoticeFailure implements NoticeFailure {
  const NetworkNoticeFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkNoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.network()';
}


}




/// @nodoc


class SaveFailedNoticeFailure implements NoticeFailure {
  const SaveFailedNoticeFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveFailedNoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.saveFailed()';
}


}




/// @nodoc


class UnexpectedNoticeFailure implements NoticeFailure {
  const UnexpectedNoticeFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnexpectedNoticeFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoticeFailure.unexpected()';
}


}




// dart format on
