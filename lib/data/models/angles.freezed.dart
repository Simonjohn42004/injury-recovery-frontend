// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'angles.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Angles {

@JsonKey(name: 'shoulder') double get shoulder;@JsonKey(name: 'elbow') double get elbow;@JsonKey(name: 'wrist') double get wrist;
/// Create a copy of Angles
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnglesCopyWith<Angles> get copyWith => _$AnglesCopyWithImpl<Angles>(this as Angles, _$identity);

  /// Serializes this Angles to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Angles&&(identical(other.shoulder, shoulder) || other.shoulder == shoulder)&&(identical(other.elbow, elbow) || other.elbow == elbow)&&(identical(other.wrist, wrist) || other.wrist == wrist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shoulder,elbow,wrist);

@override
String toString() {
  return 'Angles(shoulder: $shoulder, elbow: $elbow, wrist: $wrist)';
}


}

/// @nodoc
abstract mixin class $AnglesCopyWith<$Res>  {
  factory $AnglesCopyWith(Angles value, $Res Function(Angles) _then) = _$AnglesCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'shoulder') double shoulder,@JsonKey(name: 'elbow') double elbow,@JsonKey(name: 'wrist') double wrist
});




}
/// @nodoc
class _$AnglesCopyWithImpl<$Res>
    implements $AnglesCopyWith<$Res> {
  _$AnglesCopyWithImpl(this._self, this._then);

  final Angles _self;
  final $Res Function(Angles) _then;

/// Create a copy of Angles
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shoulder = null,Object? elbow = null,Object? wrist = null,}) {
  return _then(_self.copyWith(
shoulder: null == shoulder ? _self.shoulder : shoulder // ignore: cast_nullable_to_non_nullable
as double,elbow: null == elbow ? _self.elbow : elbow // ignore: cast_nullable_to_non_nullable
as double,wrist: null == wrist ? _self.wrist : wrist // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Angles].
extension AnglesPatterns on Angles {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Angles value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Angles() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Angles value)  $default,){
final _that = this;
switch (_that) {
case _Angles():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Angles value)?  $default,){
final _that = this;
switch (_that) {
case _Angles() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'shoulder')  double shoulder, @JsonKey(name: 'elbow')  double elbow, @JsonKey(name: 'wrist')  double wrist)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Angles() when $default != null:
return $default(_that.shoulder,_that.elbow,_that.wrist);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'shoulder')  double shoulder, @JsonKey(name: 'elbow')  double elbow, @JsonKey(name: 'wrist')  double wrist)  $default,) {final _that = this;
switch (_that) {
case _Angles():
return $default(_that.shoulder,_that.elbow,_that.wrist);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'shoulder')  double shoulder, @JsonKey(name: 'elbow')  double elbow, @JsonKey(name: 'wrist')  double wrist)?  $default,) {final _that = this;
switch (_that) {
case _Angles() when $default != null:
return $default(_that.shoulder,_that.elbow,_that.wrist);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Angles implements Angles {
  const _Angles({@JsonKey(name: 'shoulder') required this.shoulder, @JsonKey(name: 'elbow') required this.elbow, @JsonKey(name: 'wrist') required this.wrist});
  factory _Angles.fromJson(Map<String, dynamic> json) => _$AnglesFromJson(json);

@override@JsonKey(name: 'shoulder') final  double shoulder;
@override@JsonKey(name: 'elbow') final  double elbow;
@override@JsonKey(name: 'wrist') final  double wrist;

/// Create a copy of Angles
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnglesCopyWith<_Angles> get copyWith => __$AnglesCopyWithImpl<_Angles>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnglesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Angles&&(identical(other.shoulder, shoulder) || other.shoulder == shoulder)&&(identical(other.elbow, elbow) || other.elbow == elbow)&&(identical(other.wrist, wrist) || other.wrist == wrist));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,shoulder,elbow,wrist);

@override
String toString() {
  return 'Angles(shoulder: $shoulder, elbow: $elbow, wrist: $wrist)';
}


}

/// @nodoc
abstract mixin class _$AnglesCopyWith<$Res> implements $AnglesCopyWith<$Res> {
  factory _$AnglesCopyWith(_Angles value, $Res Function(_Angles) _then) = __$AnglesCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'shoulder') double shoulder,@JsonKey(name: 'elbow') double elbow,@JsonKey(name: 'wrist') double wrist
});




}
/// @nodoc
class __$AnglesCopyWithImpl<$Res>
    implements _$AnglesCopyWith<$Res> {
  __$AnglesCopyWithImpl(this._self, this._then);

  final _Angles _self;
  final $Res Function(_Angles) _then;

/// Create a copy of Angles
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shoulder = null,Object? elbow = null,Object? wrist = null,}) {
  return _then(_Angles(
shoulder: null == shoulder ? _self.shoulder : shoulder // ignore: cast_nullable_to_non_nullable
as double,elbow: null == elbow ? _self.elbow : elbow // ignore: cast_nullable_to_non_nullable
as double,wrist: null == wrist ? _self.wrist : wrist // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
