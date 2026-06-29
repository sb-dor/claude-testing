// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Settings$IdleState value)?  idle,TResult Function( Settings$InProgressState value)?  inProgress,TResult Function( Settings$CompletedState value)?  completed,TResult Function( Settings$ErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Settings$IdleState() when idle != null:
return idle(_that);case Settings$InProgressState() when inProgress != null:
return inProgress(_that);case Settings$CompletedState() when completed != null:
return completed(_that);case Settings$ErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Settings$IdleState value)  idle,required TResult Function( Settings$InProgressState value)  inProgress,required TResult Function( Settings$CompletedState value)  completed,required TResult Function( Settings$ErrorState value)  error,}){
final _that = this;
switch (_that) {
case Settings$IdleState():
return idle(_that);case Settings$InProgressState():
return inProgress(_that);case Settings$CompletedState():
return completed(_that);case Settings$ErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Settings$IdleState value)?  idle,TResult? Function( Settings$InProgressState value)?  inProgress,TResult? Function( Settings$CompletedState value)?  completed,TResult? Function( Settings$ErrorState value)?  error,}){
final _that = this;
switch (_that) {
case Settings$IdleState() when idle != null:
return idle(_that);case Settings$InProgressState() when inProgress != null:
return inProgress(_that);case Settings$CompletedState() when completed != null:
return completed(_that);case Settings$ErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  inProgress,TResult Function( ThemeMode themeMode,  AppLocale locale)?  completed,TResult Function( Object? error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Settings$IdleState() when idle != null:
return idle();case Settings$InProgressState() when inProgress != null:
return inProgress();case Settings$CompletedState() when completed != null:
return completed(_that.themeMode,_that.locale);case Settings$ErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  inProgress,required TResult Function( ThemeMode themeMode,  AppLocale locale)  completed,required TResult Function( Object? error)  error,}) {final _that = this;
switch (_that) {
case Settings$IdleState():
return idle();case Settings$InProgressState():
return inProgress();case Settings$CompletedState():
return completed(_that.themeMode,_that.locale);case Settings$ErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  inProgress,TResult? Function( ThemeMode themeMode,  AppLocale locale)?  completed,TResult? Function( Object? error)?  error,}) {final _that = this;
switch (_that) {
case Settings$IdleState() when idle != null:
return idle();case Settings$InProgressState() when inProgress != null:
return inProgress();case Settings$CompletedState() when completed != null:
return completed(_that.themeMode,_that.locale);case Settings$ErrorState() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Settings$IdleState implements SettingsState {
  const Settings$IdleState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Settings$IdleState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState.idle()';
}


}




/// @nodoc


class Settings$InProgressState implements SettingsState {
  const Settings$InProgressState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Settings$InProgressState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsState.inProgress()';
}


}




/// @nodoc


class Settings$CompletedState implements SettingsState {
  const Settings$CompletedState({required this.themeMode, required this.locale});
  

 final  ThemeMode themeMode;
 final  AppLocale locale;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Settings$CompletedStateCopyWith<Settings$CompletedState> get copyWith => _$Settings$CompletedStateCopyWithImpl<Settings$CompletedState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Settings$CompletedState&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode,locale);

@override
String toString() {
  return 'SettingsState.completed(themeMode: $themeMode, locale: $locale)';
}


}

/// @nodoc
abstract mixin class $Settings$CompletedStateCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $Settings$CompletedStateCopyWith(Settings$CompletedState value, $Res Function(Settings$CompletedState) _then) = _$Settings$CompletedStateCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode, AppLocale locale
});




}
/// @nodoc
class _$Settings$CompletedStateCopyWithImpl<$Res>
    implements $Settings$CompletedStateCopyWith<$Res> {
  _$Settings$CompletedStateCopyWithImpl(this._self, this._then);

  final Settings$CompletedState _self;
  final $Res Function(Settings$CompletedState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? locale = null,}) {
  return _then(Settings$CompletedState(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as AppLocale,
  ));
}


}

/// @nodoc


class Settings$ErrorState implements SettingsState {
  const Settings$ErrorState({this.error});
  

 final  Object? error;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$Settings$ErrorStateCopyWith<Settings$ErrorState> get copyWith => _$Settings$ErrorStateCopyWithImpl<Settings$ErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Settings$ErrorState&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'SettingsState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $Settings$ErrorStateCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $Settings$ErrorStateCopyWith(Settings$ErrorState value, $Res Function(Settings$ErrorState) _then) = _$Settings$ErrorStateCopyWithImpl;
@useResult
$Res call({
 Object? error
});




}
/// @nodoc
class _$Settings$ErrorStateCopyWithImpl<$Res>
    implements $Settings$ErrorStateCopyWith<$Res> {
  _$Settings$ErrorStateCopyWithImpl(this._self, this._then);

  final Settings$ErrorState _self;
  final $Res Function(Settings$ErrorState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = freezed,}) {
  return _then(Settings$ErrorState(
error: freezed == error ? _self.error : error ,
  ));
}


}

// dart format on
