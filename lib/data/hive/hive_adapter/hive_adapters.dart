import 'package:hive_ce/hive.dart';
import 'package:wistiq_project/core/constants/Enum/card_status.dart';
import 'package:wistiq_project/core/constants/Enum/visibility_level.dart';
import 'package:wistiq_project/core/models/_models.dart';
import 'package:wistiq_project/data/hive/hive_boxes/_hive_models.dart';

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