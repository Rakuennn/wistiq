import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/entities/class_enrollment/class_enrollment.dart';
import 'package:wistiq_project/database/entities/user/user.dart';
import 'package:wistiq_project/database/entities/wistiq_class/wistiq_class.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<User>(),
  AdapterSpec<ClassEnrollment>(),
  AdapterSpec<WistiqClass>()
])

class HiveAdapters {}