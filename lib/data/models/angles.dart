// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'angles.freezed.dart';
part 'angles.g.dart';

@freezed
abstract class Angles with _$Angles {
  const factory Angles({
    @JsonKey(name: 'shoulder') required double shoulder,
    @JsonKey(name: 'elbow') required double elbow,
    @JsonKey(name: 'wrist') required double wrist,
  }) = _Angles;

  factory Angles.fromJson(Map<String, dynamic> json) => _$AnglesFromJson(json);
}
