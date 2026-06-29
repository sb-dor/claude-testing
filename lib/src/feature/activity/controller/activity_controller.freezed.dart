// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActivityState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActivityState()';
}


}

/// @nodoc
class $ActivityStateCopyWith<$Res>  {
$ActivityStateCopyWith(ActivityState _, $Res Function(ActivityState) __);
}


/// Adds pattern-matching-related methods to [ActivityState].
extension ActivityStatePatterns on ActivityState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Activity$IdleState value)?  idle,TResult Function( Activity$InProgressState value)?  inProgress,TResult Function( Activity$CompletedState value)?  completed,TResult Function( Activity$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Activity$IdleState() when idle != null:
return idle(_that);case Activity$InProgressState() when inProgress != null:
return inProgress(_that);case Activity$CompletedState() when completed != null:
return completed(_that);case Activity$ErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Activity$IdleState value)  idle,required TResult Function( Activity$InProgressState value)  inProgress,required TResult Function( Activity$CompletedState value)  completed,required TResult Function( Activity$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case Activity$IdleState():
return idle(_that);case Activity$InProgressState():
return inProgress(_that);case Activity$CompletedState():
return completed(_that);case Activity$ErrorState():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Activity$IdleState value)?  idle,TResult? Function( Activity$InProgressState value)?  inProgress,TResult? Function( Activity$CompletedState value)?  completed,TResult? Function( Activity$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case Activity$IdleState() when idle != null:
return idle(_that);case Activity$InProgressState() when inProgress != null:
return inProgress(_that);case Activity$CompletedState() when completed != null:
return completed(_that);case Activity$ErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function( Map<DateTime, int> countsByDay,  int total)?  completed,TResult Function( Object? error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Activity$IdleState() when idle != null:
return idle();case Activity$InProgressState() when inProgress != null:
return inProgress();case Activity$CompletedState() when completed != null:
return completed(_that.countsByDay,_that.total);case Activity$ErrorState() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function( Map<DateTime, int> countsByDay,  int total)  completed,required TResult Function( Object? error)  error,}) {final _that = this;
switch (_that) {
case Activity$IdleState():
return idle();case Activity$InProgressState():
return inProgress();case Activity$CompletedState():
return completed(_that.countsByDay,_that.total);case Activity$ErrorState():
return error(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function( Map<DateTime, int> countsByDay,  int total)?  completed,TResult? Function( Object? error)?  error,}) {final _that = this;
switch (_that) {
case Activity$IdleState() when idle != null:
return idle();case Activity$InProgressState() when inProgress != null:
return inProgress();case Activity$CompletedState() when completed != null:
return completed(_that.countsByDay,_that.total);case Activity$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Activity$IdleState implements ActivityState {
  const Activity$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Activity$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActivityState.idle()';
}


}




/// @nodoc


class Activity$InProgressState implements ActivityState {
  const Activity$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Activity$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ActivityState.inProgress()';
}


}




/// @nodoc


class Activity$CompletedState implements ActivityState {
  const Activity$CompletedState({required final  Map<DateTime, int> countsByDay, required this.total}): _countsByDay = countsByDay;
  

 final  Map<DateTime, int> _countsByDay;
 Map<DateTime, int> get countsByDay {
  if (_countsByDay is EqualUnmodifiableMapView) return _countsByDay;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_countsByDay);
}

 final  int total;

/// Create a copy of ActivityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Activity$CompletedStateCopyWith<Activity$CompletedState> get copyWith => _$Activity$CompletedStateCopyWithImpl<Activity$CompletedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Activity$CompletedState&&const DeepCollectionEquality().equals(other._countsByDay, _countsByDay)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_countsByDay),total);

@override
String toString() {
  return 'ActivityState.completed(countsByDay: $countsByDay, total: $total)';
}


}

/// @nodoc
abstract mixin class $Activity$CompletedStateCopyWith<$Res> implements $ActivityStateCopyWith<$Res> {
  factory $Activity$CompletedStateCopyWith(Activity$CompletedState value, $Res Function(Activity$CompletedState) _then) = _$Activity$CompletedStateCopyWithImpl;
@useResult
$Res call({
 Map<DateTime, int> countsByDay, int total
});




}
/// @nodoc
class _$Activity$CompletedStateCopyWithImpl<$Res>
    implements $Activity$CompletedStateCopyWith<$Res> {
  _$Activity$CompletedStateCopyWithImpl(this._self, this._then);

  final Activity$CompletedState _self;
  final $Res Function(Activity$CompletedState) _then;

/// Create a copy of ActivityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? countsByDay = null,Object? total = null,}) {
  return _then(Activity$CompletedState(
countsByDay: null == countsByDay ? _self._countsByDay : countsByDay // ignore: cast_nullable_to_non_nullable
as Map<DateTime, int>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class Activity$ErrorState implements ActivityState {
  const Activity$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of ActivityState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Activity$ErrorStateCopyWith<Activity$ErrorState> get copyWith => _$Activity$ErrorStateCopyWithImpl<Activity$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Activity$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'ActivityState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $Activity$ErrorStateCopyWith<$Res> implements $ActivityStateCopyWith<$Res> {
  factory $Activity$ErrorStateCopyWith(Activity$ErrorState value, $Res Function(Activity$ErrorState) _then) = _$Activity$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$Activity$ErrorStateCopyWithImpl<$Res>
    implements $Activity$ErrorStateCopyWith<$Res> {
  _$Activity$ErrorStateCopyWithImpl(this._self, this._then);

  final Activity$ErrorState _self;
  final $Res Function(Activity$ErrorState) _then;

/// Create a copy of ActivityState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(Activity$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
