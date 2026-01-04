// ignore_for_file: constant_identifier_names

enum CardStatus {
  NEW(0),
  LEARNING(1),
  REVIEWED(2);

  final int value;

  const CardStatus(this.value);
}
