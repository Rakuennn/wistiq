import 'package:freezed_annotation/freezed_annotation.dart';

part 'wistiq_class.freezed.dart';
part 'wistiq_class.g.dart';

@freezed
abstract class WistiqClass with _$WistiqClass {
  factory WistiqClass({
    required int id,
    required String ownerId,
    required int tags, //Todo change int to object
    required String className,
    required bool visibility
  }) = _WistiqClass;

  factory WistiqClass.fromJson(Map<String, dynamic> json) => _$WistiqClassFromJson(json);
}