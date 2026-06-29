// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_by_id_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteByIdState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteByIdState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteByIdState()';
}


}

/// @nodoc
class $NoteByIdStateCopyWith<$Res>  {
$NoteByIdStateCopyWith(NoteByIdState _, $Res Function(NoteByIdState) __);
}


/// Adds pattern-matching-related methods to [NoteByIdState].
extension NoteByIdStatePatterns on NoteByIdState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoteById$IdleState value)?  idle,TResult Function( NoteById$InProgressState value)?  inProgress,TResult Function( NoteById$CompletedState value)?  completed,TResult Function( NoteById$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoteById$IdleState() when idle != null:
return idle(_that);case NoteById$InProgressState() when inProgress != null:
return inProgress(_that);case NoteById$CompletedState() when completed != null:
return completed(_that);case NoteById$ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoteById$IdleState value)  idle,required TResult Function( NoteById$InProgressState value)  inProgress,required TResult Function( NoteById$CompletedState value)  completed,required TResult Function( NoteById$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case NoteById$IdleState():
return idle(_that);case NoteById$InProgressState():
return inProgress(_that);case NoteById$CompletedState():
return completed(_that);case NoteById$ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoteById$IdleState value)?  idle,TResult? Function( NoteById$InProgressState value)?  inProgress,TResult? Function( NoteById$CompletedState value)?  completed,TResult? Function( NoteById$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case NoteById$IdleState() when idle != null:
return idle(_that);case NoteById$InProgressState() when inProgress != null:
return inProgress(_that);case NoteById$CompletedState() when completed != null:
return completed(_that);case NoteById$ErrorState() when error != null:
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
case NoteById$IdleState() when idle != null:
return idle();case NoteById$InProgressState() when inProgress != null:
return inProgress();case NoteById$CompletedState() when completed != null:
return completed(_that.note);case NoteById$ErrorState() when error != null:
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
case NoteById$IdleState():
return idle();case NoteById$InProgressState():
return inProgress();case NoteById$CompletedState():
return completed(_that.note);case NoteById$ErrorState():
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
case NoteById$IdleState() when idle != null:
return idle();case NoteById$InProgressState() when inProgress != null:
return inProgress();case NoteById$CompletedState() when completed != null:
return completed(_that.note);case NoteById$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class NoteById$IdleState implements NoteByIdState {
  const NoteById$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteById$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteByIdState.idle()';
}


}




/// @nodoc


class NoteById$InProgressState implements NoteByIdState {
  const NoteById$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteById$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NoteByIdState.inProgress()';
}


}




/// @nodoc


class NoteById$CompletedState implements NoteByIdState {
  const NoteById$CompletedState({required this.note});
  

 final  Note note;

/// Create a copy of NoteByIdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteById$CompletedStateCopyWith<NoteById$CompletedState> get copyWith => _$NoteById$CompletedStateCopyWithImpl<NoteById$CompletedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteById$CompletedState&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,note);

@override
String toString() {
  return 'NoteByIdState.completed(note: $note)';
}


}

/// @nodoc
abstract mixin class $NoteById$CompletedStateCopyWith<$Res> implements $NoteByIdStateCopyWith<$Res> {
  factory $NoteById$CompletedStateCopyWith(NoteById$CompletedState value, $Res Function(NoteById$CompletedState) _then) = _$NoteById$CompletedStateCopyWithImpl;
@useResult
$Res call({
 Note note
});




}
/// @nodoc
class _$NoteById$CompletedStateCopyWithImpl<$Res>
    implements $NoteById$CompletedStateCopyWith<$Res> {
  _$NoteById$CompletedStateCopyWithImpl(this._self, this._then);

  final NoteById$CompletedState _self;
  final $Res Function(NoteById$CompletedState) _then;

/// Create a copy of NoteByIdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? note = null,}) {
  return _then(NoteById$CompletedState(
note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as Note,
  ));
}


}

/// @nodoc


class NoteById$ErrorState implements NoteByIdState {
  const NoteById$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of NoteByIdState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteById$ErrorStateCopyWith<NoteById$ErrorState> get copyWith => _$NoteById$ErrorStateCopyWithImpl<NoteById$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteById$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'NoteByIdState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $NoteById$ErrorStateCopyWith<$Res> implements $NoteByIdStateCopyWith<$Res> {
  factory $NoteById$ErrorStateCopyWith(NoteById$ErrorState value, $Res Function(NoteById$ErrorState) _then) = _$NoteById$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$NoteById$ErrorStateCopyWithImpl<$Res>
    implements $NoteById$ErrorStateCopyWith<$Res> {
  _$NoteById$ErrorStateCopyWithImpl(this._self, this._then);

  final NoteById$ErrorState _self;
  final $Res Function(NoteById$ErrorState) _then;

/// Create a copy of NoteByIdState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(NoteById$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
