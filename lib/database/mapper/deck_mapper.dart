import 'package:wistiq_project/database/hive_models/_hive_models.dart';
import 'package:wistiq_project/database/mapper/tag_mapper.dart';
import 'package:wistiq_project/domain/models/deck_model.dart';

extension DeckMapper on DeckModel {
  DeckHiveModel toHiveModel() {
    return DeckHiveModel(
      ownerId: ownerId,
      tags: tags.toHiveModel(),
      deckName: deckName,
      visibility: visibility,
    );
  }
}

extension HiveDeckMapper on DeckHiveModel {
  DeckModel toDomainModel() {
    return DeckModel(
      id: key as int,
      ownerId: ownerId,
      tags: tags.toDomainModel(),
      deckName: deckName,
      visibility: visibility,
    );
  }
}