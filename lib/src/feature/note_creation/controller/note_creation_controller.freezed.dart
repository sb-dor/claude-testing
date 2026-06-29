// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_creation_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteCreationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCreationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteCreationState()';
}


}

/// @nodoc
class $NoteCreationStateCopyWith<$Res>  {
$NoteCreationStateCopyWith(NoteCreationState _, $Res Function(NoteCreationState) __);
}


/// Adds pattern-matching-related methods to [NoteCreationState].
extension NoteCreationStatePatterns on NoteCreationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoteCreation$IdleState value)?  idle,TResult Function( NoteCreation$InProgressState value)?  inProgress,TResult Function( NoteCreation$CompletedState value)?  completed,TResult Function( NoteCreation$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoteCreation$IdleState() when idle != null:
return idle(_that);case NoteCreation$InProgressState() when inProgress != null:
return inProgress(_that);case NoteCreation$CompletedState() when completed != null:
return completed(_that);case NoteCreation$ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoteCreation$IdleState value)  idle,required TResult Function( NoteCreation$InProgressState value)  inProgress,required TResult Function( NoteCreation$CompletedState value)  completed,required TResult Function( NoteCreation$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case NoteCreation$IdleState():
return idle(_that);case NoteCreation$InProgressState():
return inProgress(_that);case NoteCreation$CompletedState():
return completed(_that);case NoteCreation$ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoteCreation$IdleState value)?  idle,TResult? Function( NoteCreation$InProgressState value)?  inProgress,TResult? Function( NoteCreation$CompletedState value)?  completed,TResult? Function( NoteCreation$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case NoteCreation$IdleState() when idle != null:
return idle(_that);case NoteCreation$InProgressState() when inProgress != null:
return inProgress(_that);case NoteCreation$CompletedState() when completed != null:
return completed(_that);case NoteCreation$ErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function( Note note)?  completed,TResult Function( Object? error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoteCreation$IdleState() when idle != null:
return idle();case NoteCreation$InProgressState() when inProgress != null:
return inProgress();case NoteCreation$CompletedState() when completed != null:
return completed(_that.note);case NoteCreation$ErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function( Note note)  completed,required TResult Function( Object? error)  error,}) {final _that = this;
switch (_that) {
case NoteCreation$IdleState():
return idle();case NoteCreation$InProgressState():
return inProgress();case NoteCreation$CompletedState():
return completed(_that.note);case NoteCreation$ErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function( Note note)?  completed,TResult? Function( Object? error)?  error,}) {final _that = this;
switch (_that) {
case NoteCreation$IdleState() when idle != null:
return idle();case NoteCreation$InProgressState() when inProgress != null:
return inProgress();case NoteCreation$CompletedState() when completed != null:
return completed(_that.note);case NoteCreation$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class NoteCreation$IdleState implements NoteCreationState {
  const NoteCreation$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCreation$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteCreationState.idle()';
}


}




/// @nodoc


class NoteCreation$InProgressState implements NoteCreationState {
  const NoteCreation$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCreation$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteCreationState.inProgress()';
}


}




/// @nodoc


class NoteCreation$CompletedState implements NoteCreationState {
  const NoteCreation$CompletedState({required this.note});
  

 final  Note note;

/// Create a copy of NoteCreationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteCreation$CompletedStateCopyWith<NoteCreation$CompletedState> get copyWith => _$NoteCreation$CompletedStateCopyWithImpl<NoteCreation$CompletedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCreation$CompletedState&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'NoteCreationState.completed(note: $note)';
}


}

/// @nodoc
abstract mixin class $NoteCreation$CompletedStateCopyWith<$Res> implements $NoteCreationStateCopyWith<$Res> {
  factory $NoteCreation$CompletedStateCopyWith(NoteCreation$CompletedState value, $Res Function(NoteCreation$CompletedState) _then) = _$NoteCreation$CompletedStateCopyWithImpl;
@useResult
$Res call({
 Note note
});




}
/// @nodoc
class _$NoteCreation$CompletedStateCopyWithImpl<$Res>
    implements $NoteCreation$CompletedStateCopyWith<$Res> {
  _$NoteCreation$CompletedStateCopyWithImpl(this._self, this._then);

  final NoteCreation$CompletedState _self;
  final $Res Function(NoteCreation$CompletedState) _then;

/// Create a copy of NoteCreationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(NoteCreation$CompletedState(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as Note,
  ));
}


}

/// @nodoc


class NoteCreation$ErrorState implements NoteCreationState {
  const NoteCreation$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of NoteCreationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteCreation$ErrorStateCopyWith<NoteCreation$ErrorState> get copyWith => _$NoteCreation$ErrorStateCopyWithImpl<NoteCreation$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCreation$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'NoteCreationState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $NoteCreation$ErrorStateCopyWith<$Res> implements $NoteCreationStateCopyWith<$Res> {
  factory $NoteCreation$ErrorStateCopyWith(NoteCreation$ErrorState value, $Res Function(NoteCreation$ErrorState) _then) = _$NoteCreation$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$NoteCreation$ErrorStateCopyWithImpl<$Res>
    implements $NoteCreation$ErrorStateCopyWith<$Res> {
  _$NoteCreation$ErrorStateCopyWithImpl(this._self, this._then);

  final NoteCreation$ErrorState _self;
  final $Res Function(NoteCreation$ErrorState) _then;

/// Create a copy of NoteCreationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(NoteCreation$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
