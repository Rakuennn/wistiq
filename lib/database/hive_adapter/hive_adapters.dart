import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/hive_models/user/user.dart';
import 'package:wistiq_project/database/hive_models/wistiq_class/wistiq_class.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<UserHiveModel>(),
  AdapterSpec<ClassEnrollmentHiveModel>(),
  AdapterSpec<WistiqClassHiveModel>()
])

class HiveAdapters {}