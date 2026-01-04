
//build runner file name case sensitive
import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/src/core/models/enum/card_status.dart';
import 'package:wistiq_project/src/core/models/enum/visibility_level.dart';
import 'package:wistiq_project/src/core/models/_models.dart';
import 'package:wistiq_project/src/data/service/local/hive/hive_boxes/_hive_models.dart';

part 'hive_adapters.g.dart';

@GenerateAdapters([
  AdapterSpec<UserHiveBox>(),
  AdapterSpec<WistiqClassHiveBox>(),
  AdapterSpec<DeckHiveBox>(),
  AdapterSpec<TagHiveBox>(),
  AdapterSpec<CardHiveBox>(),
  AdapterSpec<CardStatus>(),
  AdapterSpec<VisibilityLevel>(),
  AdapterSpec<ClassEnrollmentModel>(),
  AdapterSpec<DeckEnrollmentModel>(),
  AdapterSpec<DeckCardModel>(),
])
class HiveAdapters {}
