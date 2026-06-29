// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notes_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotesState()';
}


}

/// @nodoc
class $NotesStateCopyWith<$Res>  {
$NotesStateCopyWith(NotesState _, $Res Function(NotesState) __);
}


/// Adds pattern-matching-related methods to [NotesState].
extension NotesStatePatterns on NotesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Notes$IdleState value)?  idle,TResult Function( Notes$InProgressState value)?  inProgress,TResult Function( Notes$CompletedState value)?  completed,TResult Function( Notes$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Notes$IdleState() when idle != null:
return idle(_that);case Notes$InProgressState() when inProgress != null:
return inProgress(_that);case Notes$CompletedState() when completed != null:
return completed(_that);case Notes$ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Notes$IdleState value)  idle,required TResult Function( Notes$InProgressState value)  inProgress,required TResult Function( Notes$CompletedState value)  completed,required TResult Function( Notes$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case Notes$IdleState():
return idle(_that);case Notes$InProgressState():
return inProgress(_that);case Notes$CompletedState():
return completed(_that);case Notes$ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Notes$IdleState value)?  idle,TResult? Function( Notes$InProgressState value)?  inProgress,TResult? Function( Notes$CompletedState value)?  completed,TResult? Function( Notes$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case Notes$IdleState() when idle != null:
return idle(_that);case Notes$InProgressState() when inProgress != null:
return inProgress(_that);case Notes$CompletedState() when completed != null:
return completed(_that);case Notes$ErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function( List<Note> notes)?  completed,TResult Function( Object? error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Notes$IdleState() when idle != null:
return idle();case Notes$InProgressState() when inProgress != null:
return inProgress();case Notes$CompletedState() when completed != null:
return completed(_that.notes);case Notes$ErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function( List<Note> notes)  completed,required TResult Function( Object? error)  error,}) {final _that = this;
switch (_that) {
case Notes$IdleState():
return idle();case Notes$InProgressState():
return inProgress();case Notes$CompletedState():
return completed(_that.notes);case Notes$ErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function( List<Note> notes)?  completed,TResult? Function( Object? error)?  error,}) {final _that = this;
switch (_that) {
case Notes$IdleState() when idle != null:
return idle();case Notes$InProgressState() when inProgress != null:
return inProgress();case Notes$CompletedState() when completed != null:
return completed(_that.notes);case Notes$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Notes$IdleState implements NotesState {
  const Notes$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notes$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotesState.idle()';
}


}




/// @nodoc


class Notes$InProgressState implements NotesState {
  const Notes$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notes$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotesState.inProgress()';
}


}




/// @nodoc


class Notes$CompletedState implements NotesState {
  const Notes$CompletedState({required final  List<Note> notes}): _notes = notes;
  

 final  List<Note> _notes;
 List<Note> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}


/// Create a copy of NotesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Notes$CompletedStateCopyWith<Notes$CompletedState> get copyWith => _$Notes$CompletedStateCopyWithImpl<Notes$CompletedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notes$CompletedState&&const DeepCollectionEquality().equals(other._notes, _notes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_notes));

@override
String toString() {
  return 'NotesState.completed(notes: $notes)';
}


}

/// @nodoc
abstract mixin class $Notes$CompletedStateCopyWith<$Res> implements $NotesStateCopyWith<$Res> {
  factory $Notes$CompletedStateCopyWith(Notes$CompletedState value, $Res Function(Notes$CompletedState) _then) = _$Notes$CompletedStateCopyWithImpl;
@useResult
$Res call({
 List<Note> notes
});




}
/// @nodoc
class _$Notes$CompletedStateCopyWithImpl<$Res>
    implements $Notes$CompletedStateCopyWith<$Res> {
  _$Notes$CompletedStateCopyWithImpl(this._self, this._then);

  final Notes$CompletedState _self;
  final $Res Function(Notes$CompletedState) _then;

/// Create a copy of NotesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notes = null,}) {
  return _then(Notes$CompletedState(
notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<Note>,
  ));
}


}

/// @nodoc


class Notes$ErrorState implements NotesState {
  const Notes$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of NotesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Notes$ErrorStateCopyWith<Notes$ErrorState> get copyWith => _$Notes$ErrorStateCopyWithImpl<Notes$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Notes$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'NotesState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $Notes$ErrorStateCopyWith<$Res> implements $NotesStateCopyWith<$Res> {
  factory $Notes$ErrorStateCopyWith(Notes$ErrorState value, $Res Function(Notes$ErrorState) _then) = _$Notes$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$Notes$ErrorStateCopyWithImpl<$Res>
    implements $Notes$ErrorStateCopyWith<$Res> {
  _$Notes$ErrorStateCopyWithImpl(this._self, this._then);

  final Notes$ErrorState _self;
  final $Res Function(Notes$ErrorState) _then;

/// Create a copy of NotesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(Notes$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
