// ignore_for_file: constant_identifier_names

enum CardStatus {
  ToLearn(0),
  Learned(1),
  Mastered(2);

  final int value;

  const CardStatus(this.value);
}
