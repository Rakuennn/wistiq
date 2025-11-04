import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce_flutter/adapters.dart';

part 'wistiq_class.freezed.dart';
part 'wistiq_class.g.dart';

@freezed
abstract class WistiqClass with _$WistiqClass,HiveObjectMixin{
  WistiqClass._();

  factory WistiqClass({
    int? id,
    required int ownerId,
    required int tags, //Todo change int to object
    required String className,
    required bool visibility
  }) = _WistiqClass;

  factory WistiqClass.fromJson(Map<String, dynamic> json) => _$WistiqClassFromJson(json);
}