//build runner file name case sensitive
import 'package:hive_ce/hive_ce.dart';
import 'package:wistiq_project/src/data/service/hive/hive_boxes/user_hb.dart';

@GenerateAdapters([AdapterSpec<UserHiveBox>()])
part 'hive_adapters.g.dart';