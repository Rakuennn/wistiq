import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/models/class_enrollments/class_enrollment.dart';
import 'package:wistiq_project/database/models/user.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<User>(),
  AdapterSpec<ClassEnrollment>()
])

class HiveAdapters {}