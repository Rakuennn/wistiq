abstract class ErrorCode {
  // Validation - Collection
  static const collectionNameEmpty = 'error.validation.collection_name_empty';
  static const collectionNameTooLong = 'error.validation.collection_name_too_long';

  // Validation - Deck
  static const deckNameEmpty = 'error.validation.deck_name_empty';
  static const deckNameTooLong = 'error.validation.deck_name_too_long';

  // Validation - Card
  static const cardFrontEmpty = 'error.validation.card_front_empty';
  static const cardFrontTooLong = 'error.validation.card_front_too_long';
  static const cardBackEmpty = 'error.validation.card_back_empty';
  static const cardBackTooLong = 'error.validation.card_back_too_long';

  // Database
  static const databaseError = 'error.database.general';

  // Not Found
  static const userNotFound = 'error.not_found.user';
  static const collectionNotFound = 'error.not_found.collection';
  static const deckNotFound = 'error.not_found.deck';
  static const cardNotFound = 'error.not_found.card';

  // Unexpected
  static const unexpected = 'error.unexpected';
}
