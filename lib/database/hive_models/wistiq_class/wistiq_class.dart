import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce_flutter/adapters.dart';

part 'wistiq_class.freezed.dart';
part 'wistiq_class.g.dart';

@freezed
abstract class WistiqClassHiveModel with _$WistiqClassHiveModel,HiveObjectMixin{
  WistiqClassHiveModel._();

  factory WistiqClassHiveModel({
    required int ownerId,
    required int tags, //Todo change int to object
    required String className,
    required bool visibility
  }) = _WistiqClassHiveModel;

  factory WistiqClassHiveModel.fromJson(Map<String, dynamic> json) => _$WistiqClassHiveModelFromJson(json);
}