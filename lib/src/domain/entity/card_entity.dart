import 'package:equatable/equatable.dart';
import 'package:wistiq_project/src/core/enum/card_status.dart';

class CardEntity extends Equatable {
  final String id;
  final String front;
  final String back;
  final String hint;
  final CardStatus status;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isDeleted;

  const CardEntity({
    required this.id,
    required this.front,
    required this.back,
    required this.hint,
    required this.status,
    required this.isFavorite,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  CardEntity copyWith({
    String? id,
    String? front,
    String? back,
    String? hint,
    CardStatus? status,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isDeleted,
  }) {
    return CardEntity(
      id: id ?? this.id,
      front: front ?? this.front,
      back: back ?? this.back,
      hint: hint ?? this.hint,
      status: status ?? this.status,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isDeleted: isDeleted ?? this.isDeleted,
    );
  }

  @override
  List<Object?> get props => [
    id,
    front,
    back,
    hint,
    status,
    isFavorite,
    createdAt,
    updatedAt,
    isDeleted,
  ];
}
