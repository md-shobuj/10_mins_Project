// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice_board_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get nonce;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent(nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int nonce
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nonce = null,}) {
  return _then(_self.copyWith(
nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkReadFailedEvent value)?  markReadFailed,TResult Function( MarkUnreadFailedEvent value)?  markUnreadFailed,TResult Function( MarkAllFailedEvent value)?  markAllFailed,TResult Function( SwipedReadEvent value)?  swipedRead,TResult Function( SwipedUnreadEvent value)?  swipedUnread,TResult Function( MarkedAllReadEvent value)?  markedAllRead,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case SwipedReadEvent() when swipedRead != null:
return swipedRead(_that);case SwipedUnreadEvent() when swipedUnread != null:
return swipedUnread(_that);case MarkedAllReadEvent() when markedAllRead != null:
return markedAllRead(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkReadFailedEvent value)  markReadFailed,required TResult Function( MarkUnreadFailedEvent value)  markUnreadFailed,required TResult Function( MarkAllFailedEvent value)  markAllFailed,required TResult Function( SwipedReadEvent value)  swipedRead,required TResult Function( SwipedUnreadEvent value)  swipedUnread,required TResult Function( MarkedAllReadEvent value)  markedAllRead,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that);case MarkUnreadFailedEvent():
return markUnreadFailed(_that);case MarkAllFailedEvent():
return markAllFailed(_that);case SwipedReadEvent():
return swipedRead(_that);case SwipedUnreadEvent():
return swipedUnread(_that);case MarkedAllReadEvent():
return markedAllRead(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkReadFailedEvent value)?  markReadFailed,TResult? Function( MarkUnreadFailedEvent value)?  markUnreadFailed,TResult? Function( MarkAllFailedEvent value)?  markAllFailed,TResult? Function( SwipedReadEvent value)?  swipedRead,TResult? Function( SwipedUnreadEvent value)?  swipedUnread,TResult? Function( MarkedAllReadEvent value)?  markedAllRead,}){
final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that);case SwipedReadEvent() when swipedRead != null:
return swipedRead(_that);case SwipedUnreadEvent() when swipedUnread != null:
return swipedUnread(_that);case MarkedAllReadEvent() when markedAllRead != null:
return markedAllRead(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String noticeId,  int nonce)?  markReadFailed,TResult Function( String noticeId,  int nonce)?  markUnreadFailed,TResult Function( int nonce)?  markAllFailed,TResult Function( String noticeId,  int nonce)?  swipedRead,TResult Function( String noticeId,  int nonce)?  swipedUnread,TResult Function( int nonce)?  markedAllRead,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.noticeId,_that.nonce);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that.noticeId,_that.nonce);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that.nonce);case SwipedReadEvent() when swipedRead != null:
return swipedRead(_that.noticeId,_that.nonce);case SwipedUnreadEvent() when swipedUnread != null:
return swipedUnread(_that.noticeId,_that.nonce);case MarkedAllReadEvent() when markedAllRead != null:
return markedAllRead(_that.nonce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String noticeId,  int nonce)  markReadFailed,required TResult Function( String noticeId,  int nonce)  markUnreadFailed,required TResult Function( int nonce)  markAllFailed,required TResult Function( String noticeId,  int nonce)  swipedRead,required TResult Function( String noticeId,  int nonce)  swipedUnread,required TResult Function( int nonce)  markedAllRead,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent():
return markReadFailed(_that.noticeId,_that.nonce);case MarkUnreadFailedEvent():
return markUnreadFailed(_that.noticeId,_that.nonce);case MarkAllFailedEvent():
return markAllFailed(_that.nonce);case SwipedReadEvent():
return swipedRead(_that.noticeId,_that.nonce);case SwipedUnreadEvent():
return swipedUnread(_that.noticeId,_that.nonce);case MarkedAllReadEvent():
return markedAllRead(_that.nonce);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String noticeId,  int nonce)?  markReadFailed,TResult? Function( String noticeId,  int nonce)?  markUnreadFailed,TResult? Function( int nonce)?  markAllFailed,TResult? Function( String noticeId,  int nonce)?  swipedRead,TResult? Function( String noticeId,  int nonce)?  swipedUnread,TResult? Function( int nonce)?  markedAllRead,}) {final _that = this;
switch (_that) {
case MarkReadFailedEvent() when markReadFailed != null:
return markReadFailed(_that.noticeId,_that.nonce);case MarkUnreadFailedEvent() when markUnreadFailed != null:
return markUnreadFailed(_that.noticeId,_that.nonce);case MarkAllFailedEvent() when markAllFailed != null:
return markAllFailed(_that.nonce);case SwipedReadEvent() when swipedRead != null:
return swipedRead(_that.noticeId,_that.nonce);case SwipedUnreadEvent() when swipedUnread != null:
return swipedUnread(_that.noticeId,_that.nonce);case MarkedAllReadEvent() when markedAllRead != null:
return markedAllRead(_that.nonce);case _:
  return null;

}
}

}

/// @nodoc


class MarkReadFailedEvent implements NoticeFeedbackEvent {
  const MarkReadFailedEvent({required this.noticeId, required this.nonce});
  

 final  String noticeId;
@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadFailedEventCopyWith<MarkReadFailedEvent> get copyWith => _$MarkReadFailedEventCopyWithImpl<MarkReadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadFailedEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.markReadFailed(noticeId: $noticeId, nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $MarkReadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkReadFailedEventCopyWith(MarkReadFailedEvent value, $Res Function(MarkReadFailedEvent) _then) = _$MarkReadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, int nonce
});




}
/// @nodoc
class _$MarkReadFailedEventCopyWithImpl<$Res>
    implements $MarkReadFailedEventCopyWith<$Res> {
  _$MarkReadFailedEventCopyWithImpl(this._self, this._then);

  final MarkReadFailedEvent _self;
  final $Res Function(MarkReadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? nonce = null,}) {
  return _then(MarkReadFailedEvent(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MarkUnreadFailedEvent implements NoticeFeedbackEvent {
  const MarkUnreadFailedEvent({required this.noticeId, required this.nonce});
  

 final  String noticeId;
@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkUnreadFailedEventCopyWith<MarkUnreadFailedEvent> get copyWith => _$MarkUnreadFailedEventCopyWithImpl<MarkUnreadFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkUnreadFailedEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.markUnreadFailed(noticeId: $noticeId, nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $MarkUnreadFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkUnreadFailedEventCopyWith(MarkUnreadFailedEvent value, $Res Function(MarkUnreadFailedEvent) _then) = _$MarkUnreadFailedEventCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, int nonce
});




}
/// @nodoc
class _$MarkUnreadFailedEventCopyWithImpl<$Res>
    implements $MarkUnreadFailedEventCopyWith<$Res> {
  _$MarkUnreadFailedEventCopyWithImpl(this._self, this._then);

  final MarkUnreadFailedEvent _self;
  final $Res Function(MarkUnreadFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? nonce = null,}) {
  return _then(MarkUnreadFailedEvent(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MarkAllFailedEvent implements NoticeFeedbackEvent {
  const MarkAllFailedEvent({required this.nonce});
  

@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllFailedEventCopyWith<MarkAllFailedEvent> get copyWith => _$MarkAllFailedEventCopyWithImpl<MarkAllFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllFailedEvent&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.markAllFailed(nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $MarkAllFailedEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkAllFailedEventCopyWith(MarkAllFailedEvent value, $Res Function(MarkAllFailedEvent) _then) = _$MarkAllFailedEventCopyWithImpl;
@override @useResult
$Res call({
 int nonce
});




}
/// @nodoc
class _$MarkAllFailedEventCopyWithImpl<$Res>
    implements $MarkAllFailedEventCopyWith<$Res> {
  _$MarkAllFailedEventCopyWithImpl(this._self, this._then);

  final MarkAllFailedEvent _self;
  final $Res Function(MarkAllFailedEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nonce = null,}) {
  return _then(MarkAllFailedEvent(
nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SwipedReadEvent implements NoticeFeedbackEvent {
  const SwipedReadEvent({required this.noticeId, required this.nonce});
  

 final  String noticeId;
@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipedReadEventCopyWith<SwipedReadEvent> get copyWith => _$SwipedReadEventCopyWithImpl<SwipedReadEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipedReadEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.swipedRead(noticeId: $noticeId, nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $SwipedReadEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $SwipedReadEventCopyWith(SwipedReadEvent value, $Res Function(SwipedReadEvent) _then) = _$SwipedReadEventCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, int nonce
});




}
/// @nodoc
class _$SwipedReadEventCopyWithImpl<$Res>
    implements $SwipedReadEventCopyWith<$Res> {
  _$SwipedReadEventCopyWithImpl(this._self, this._then);

  final SwipedReadEvent _self;
  final $Res Function(SwipedReadEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? nonce = null,}) {
  return _then(SwipedReadEvent(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SwipedUnreadEvent implements NoticeFeedbackEvent {
  const SwipedUnreadEvent({required this.noticeId, required this.nonce});
  

 final  String noticeId;
@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipedUnreadEventCopyWith<SwipedUnreadEvent> get copyWith => _$SwipedUnreadEventCopyWithImpl<SwipedUnreadEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipedUnreadEvent&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,noticeId,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.swipedUnread(noticeId: $noticeId, nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $SwipedUnreadEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $SwipedUnreadEventCopyWith(SwipedUnreadEvent value, $Res Function(SwipedUnreadEvent) _then) = _$SwipedUnreadEventCopyWithImpl;
@override @useResult
$Res call({
 String noticeId, int nonce
});




}
/// @nodoc
class _$SwipedUnreadEventCopyWithImpl<$Res>
    implements $SwipedUnreadEventCopyWith<$Res> {
  _$SwipedUnreadEventCopyWithImpl(this._self, this._then);

  final SwipedUnreadEvent _self;
  final $Res Function(SwipedUnreadEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noticeId = null,Object? nonce = null,}) {
  return _then(SwipedUnreadEvent(
noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MarkedAllReadEvent implements NoticeFeedbackEvent {
  const MarkedAllReadEvent({required this.nonce});
  

@override final  int nonce;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkedAllReadEventCopyWith<MarkedAllReadEvent> get copyWith => _$MarkedAllReadEventCopyWithImpl<MarkedAllReadEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkedAllReadEvent&&(identical(other.nonce, nonce) || other.nonce == nonce));
}


@override
int get hashCode => Object.hash(runtimeType,nonce);

@override
String toString() {
  return 'NoticeFeedbackEvent.markedAllRead(nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $MarkedAllReadEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory $MarkedAllReadEventCopyWith(MarkedAllReadEvent value, $Res Function(MarkedAllReadEvent) _then) = _$MarkedAllReadEventCopyWithImpl;
@override @useResult
$Res call({
 int nonce
});




}
/// @nodoc
class _$MarkedAllReadEventCopyWithImpl<$Res>
    implements $MarkedAllReadEventCopyWith<$Res> {
  _$MarkedAllReadEventCopyWithImpl(this._self, this._then);

  final MarkedAllReadEvent _self;
  final $Res Function(MarkedAllReadEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nonce = null,}) {
  return _then(MarkedAllReadEvent(
nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$NoticeBoardState {

 List<Notice> get notices; NoticeFilter get filter; NoticeCategory? get selectedCategory; String? get expandedNoticeId; Set<String> get pinnedVisibleIds; Set<String> get inFlightNoticeIds; bool get isMarkingAll; NoticeFeedbackEvent? get pendingFeedback;
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeBoardStateCopyWith<NoticeBoardState> get copyWith => _$NoticeBoardStateCopyWithImpl<NoticeBoardState>(this as NoticeBoardState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeBoardState&&const DeepCollectionEquality().equals(other.notices, notices)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other.pinnedVisibleIds, pinnedVisibleIds)&&const DeepCollectionEquality().equals(other.inFlightNoticeIds, inFlightNoticeIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.pendingFeedback, pendingFeedback) || other.pendingFeedback == pendingFeedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(notices),filter,selectedCategory,expandedNoticeId,const DeepCollectionEquality().hash(pinnedVisibleIds),const DeepCollectionEquality().hash(inFlightNoticeIds),isMarkingAll,pendingFeedback);

@override
String toString() {
  return 'NoticeBoardState(notices: $notices, filter: $filter, selectedCategory: $selectedCategory, expandedNoticeId: $expandedNoticeId, pinnedVisibleIds: $pinnedVisibleIds, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAll: $isMarkingAll, pendingFeedback: $pendingFeedback)';
}


}

/// @nodoc
abstract mixin class $NoticeBoardStateCopyWith<$Res>  {
  factory $NoticeBoardStateCopyWith(NoticeBoardState value, $Res Function(NoticeBoardState) _then) = _$NoticeBoardStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> pinnedVisibleIds, Set<String> inFlightNoticeIds, bool isMarkingAll, NoticeFeedbackEvent? pendingFeedback
});


$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback;

}
/// @nodoc
class _$NoticeBoardStateCopyWithImpl<$Res>
    implements $NoticeBoardStateCopyWith<$Res> {
  _$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final NoticeBoardState _self;
  final $Res Function(NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notices = null,Object? filter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? pinnedVisibleIds = null,Object? inFlightNoticeIds = null,Object? isMarkingAll = null,Object? pendingFeedback = freezed,}) {
  return _then(_self.copyWith(
notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pinnedVisibleIds: null == pinnedVisibleIds ? _self.pinnedVisibleIds : pinnedVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self.inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,pendingFeedback: freezed == pendingFeedback ? _self.pendingFeedback : pendingFeedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback {
    if (_self.pendingFeedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.pendingFeedback!, (value) {
    return _then(_self.copyWith(pendingFeedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticeBoardState].
extension NoticeBoardStatePatterns on NoticeBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeBoardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeBoardState value)  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeBoardState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pinnedVisibleIds,  Set<String> inFlightNoticeIds,  bool isMarkingAll,  NoticeFeedbackEvent? pendingFeedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.selectedCategory,_that.expandedNoticeId,_that.pinnedVisibleIds,_that.inFlightNoticeIds,_that.isMarkingAll,_that.pendingFeedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pinnedVisibleIds,  Set<String> inFlightNoticeIds,  bool isMarkingAll,  NoticeFeedbackEvent? pendingFeedback)  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState():
return $default(_that.notices,_that.filter,_that.selectedCategory,_that.expandedNoticeId,_that.pinnedVisibleIds,_that.inFlightNoticeIds,_that.isMarkingAll,_that.pendingFeedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> notices,  NoticeFilter filter,  NoticeCategory? selectedCategory,  String? expandedNoticeId,  Set<String> pinnedVisibleIds,  Set<String> inFlightNoticeIds,  bool isMarkingAll,  NoticeFeedbackEvent? pendingFeedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticeBoardState() when $default != null:
return $default(_that.notices,_that.filter,_that.selectedCategory,_that.expandedNoticeId,_that.pinnedVisibleIds,_that.inFlightNoticeIds,_that.isMarkingAll,_that.pendingFeedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeBoardState extends NoticeBoardState {
  const _NoticeBoardState({required final  List<Notice> notices, this.filter = NoticeFilter.all, this.selectedCategory, this.expandedNoticeId, final  Set<String> pinnedVisibleIds = const <String>{}, final  Set<String> inFlightNoticeIds = const <String>{}, this.isMarkingAll = false, this.pendingFeedback}): _notices = notices,_pinnedVisibleIds = pinnedVisibleIds,_inFlightNoticeIds = inFlightNoticeIds,super._();
  

 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter filter;
@override final  NoticeCategory? selectedCategory;
@override final  String? expandedNoticeId;
 final  Set<String> _pinnedVisibleIds;
@override@JsonKey() Set<String> get pinnedVisibleIds {
  if (_pinnedVisibleIds is EqualUnmodifiableSetView) return _pinnedVisibleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_pinnedVisibleIds);
}

 final  Set<String> _inFlightNoticeIds;
@override@JsonKey() Set<String> get inFlightNoticeIds {
  if (_inFlightNoticeIds is EqualUnmodifiableSetView) return _inFlightNoticeIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightNoticeIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  NoticeFeedbackEvent? pendingFeedback;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeBoardStateCopyWith<_NoticeBoardState> get copyWith => __$NoticeBoardStateCopyWithImpl<_NoticeBoardState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeBoardState&&const DeepCollectionEquality().equals(other._notices, _notices)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&(identical(other.expandedNoticeId, expandedNoticeId) || other.expandedNoticeId == expandedNoticeId)&&const DeepCollectionEquality().equals(other._pinnedVisibleIds, _pinnedVisibleIds)&&const DeepCollectionEquality().equals(other._inFlightNoticeIds, _inFlightNoticeIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.pendingFeedback, pendingFeedback) || other.pendingFeedback == pendingFeedback));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notices),filter,selectedCategory,expandedNoticeId,const DeepCollectionEquality().hash(_pinnedVisibleIds),const DeepCollectionEquality().hash(_inFlightNoticeIds),isMarkingAll,pendingFeedback);

@override
String toString() {
  return 'NoticeBoardState(notices: $notices, filter: $filter, selectedCategory: $selectedCategory, expandedNoticeId: $expandedNoticeId, pinnedVisibleIds: $pinnedVisibleIds, inFlightNoticeIds: $inFlightNoticeIds, isMarkingAll: $isMarkingAll, pendingFeedback: $pendingFeedback)';
}


}

/// @nodoc
abstract mixin class _$NoticeBoardStateCopyWith<$Res> implements $NoticeBoardStateCopyWith<$Res> {
  factory _$NoticeBoardStateCopyWith(_NoticeBoardState value, $Res Function(_NoticeBoardState) _then) = __$NoticeBoardStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> notices, NoticeFilter filter, NoticeCategory? selectedCategory, String? expandedNoticeId, Set<String> pinnedVisibleIds, Set<String> inFlightNoticeIds, bool isMarkingAll, NoticeFeedbackEvent? pendingFeedback
});


@override $NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback;

}
/// @nodoc
class __$NoticeBoardStateCopyWithImpl<$Res>
    implements _$NoticeBoardStateCopyWith<$Res> {
  __$NoticeBoardStateCopyWithImpl(this._self, this._then);

  final _NoticeBoardState _self;
  final $Res Function(_NoticeBoardState) _then;

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notices = null,Object? filter = null,Object? selectedCategory = freezed,Object? expandedNoticeId = freezed,Object? pinnedVisibleIds = null,Object? inFlightNoticeIds = null,Object? isMarkingAll = null,Object? pendingFeedback = freezed,}) {
  return _then(_NoticeBoardState(
notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedNoticeId: freezed == expandedNoticeId ? _self.expandedNoticeId : expandedNoticeId // ignore: cast_nullable_to_non_nullable
as String?,pinnedVisibleIds: null == pinnedVisibleIds ? _self._pinnedVisibleIds : pinnedVisibleIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightNoticeIds: null == inFlightNoticeIds ? _self._inFlightNoticeIds : inFlightNoticeIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,pendingFeedback: freezed == pendingFeedback ? _self.pendingFeedback : pendingFeedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticeBoardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get pendingFeedback {
    if (_self.pendingFeedback == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.pendingFeedback!, (value) {
    return _then(_self.copyWith(pendingFeedback: value));
  });
}
}

// dart format on
