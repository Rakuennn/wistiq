import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/database/hive_models/_hive_models.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<UserHiveModel>(),
  AdapterSpec<ClassEnrollmentHiveModel>(),
  AdapterSpec<WistiqClassHiveModel>(),
  AdapterSpec<DeckEnrollmentHiveModel>(),
  AdapterSpec<DeckHiveModel>(),
  AdapterSpec<TagHiveModel>(),
])

class HiveAdapters {}