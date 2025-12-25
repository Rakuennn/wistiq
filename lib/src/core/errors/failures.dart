
import 'package:equatable/equatable.dart';

abstract class Failures extends Equatable{
  final String message;
  
  Failures(this.message);

  @override
  List<Object?> get props => [];
}