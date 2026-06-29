// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_deletion_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteDeletionState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDeletionState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDeletionState()';
}


}

/// @nodoc
class $NoteDeletionStateCopyWith<$Res>  {
$NoteDeletionStateCopyWith(NoteDeletionState _, $Res Function(NoteDeletionState) __);
}


/// Adds pattern-matching-related methods to [NoteDeletionState].
extension NoteDeletionStatePatterns on NoteDeletionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoteDeletion$IdleState value)?  idle,TResult Function( NoteDeletion$InProgressState value)?  inProgress,TResult Function( NoteDeletion$CompletedState value)?  completed,TResult Function( NoteDeletion$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoteDeletion$IdleState() when idle != null:
return idle(_that);case NoteDeletion$InProgressState() when inProgress != null:
return inProgress(_that);case NoteDeletion$CompletedState() when completed != null:
return completed(_that);case NoteDeletion$ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoteDeletion$IdleState value)  idle,required TResult Function( NoteDeletion$InProgressState value)  inProgress,required TResult Function( NoteDeletion$CompletedState value)  completed,required TResult Function( NoteDeletion$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case NoteDeletion$IdleState():
return idle(_that);case NoteDeletion$InProgressState():
return inProgress(_that);case NoteDeletion$CompletedState():
return completed(_that);case NoteDeletion$ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoteDeletion$IdleState value)?  idle,TResult? Function( NoteDeletion$InProgressState value)?  inProgress,TResult? Function( NoteDeletion$CompletedState value)?  completed,TResult? Function( NoteDeletion$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case NoteDeletion$IdleState() when idle != null:
return idle(_that);case NoteDeletion$InProgressState() when inProgress != null:
return inProgress(_that);case NoteDeletion$CompletedState() when completed != null:
return completed(_that);case NoteDeletion$ErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function()?  completed,TResult Function( Object? error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoteDeletion$IdleState() when idle != null:
return idle();case NoteDeletion$InProgressState() when inProgress != null:
return inProgress();case NoteDeletion$CompletedState() when completed != null:
return completed();case NoteDeletion$ErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function()  completed,required TResult Function( Object? error)  error,}) {final _that = this;
switch (_that) {
case NoteDeletion$IdleState():
return idle();case NoteDeletion$InProgressState():
return inProgress();case NoteDeletion$CompletedState():
return completed();case NoteDeletion$ErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function()?  completed,TResult? Function( Object? error)?  error,}) {final _that = this;
switch (_that) {
case NoteDeletion$IdleState() when idle != null:
return idle();case NoteDeletion$InProgressState() when inProgress != null:
return inProgress();case NoteDeletion$CompletedState() when completed != null:
return completed();case NoteDeletion$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class NoteDeletion$IdleState implements NoteDeletionState {
  const NoteDeletion$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDeletion$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDeletionState.idle()';
}


}




/// @nodoc


class NoteDeletion$InProgressState implements NoteDeletionState {
  const NoteDeletion$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDeletion$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDeletionState.inProgress()';
}


}




/// @nodoc


class NoteDeletion$CompletedState implements NoteDeletionState {
  const NoteDeletion$CompletedState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDeletion$CompletedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteDeletionState.completed()';
}


}




/// @nodoc


class NoteDeletion$ErrorState implements NoteDeletionState {
  const NoteDeletion$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of NoteDeletionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteDeletion$ErrorStateCopyWith<NoteDeletion$ErrorState> get copyWith => _$NoteDeletion$ErrorStateCopyWithImpl<NoteDeletion$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDeletion$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'NoteDeletionState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $NoteDeletion$ErrorStateCopyWith<$Res> implements $NoteDeletionStateCopyWith<$Res> {
  factory $NoteDeletion$ErrorStateCopyWith(NoteDeletion$ErrorState value, $Res Function(NoteDeletion$ErrorState) _then) = _$NoteDeletion$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$NoteDeletion$ErrorStateCopyWithImpl<$Res>
    implements $NoteDeletion$ErrorStateCopyWith<$Res> {
  _$NoteDeletion$ErrorStateCopyWithImpl(this._self, this._then);

  final NoteDeletion$ErrorState _self;
  final $Res Function(NoteDeletion$ErrorState) _then;

/// Create a copy of NoteDeletionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(NoteDeletion$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
