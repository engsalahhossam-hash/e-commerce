import 'package:equatable/equatable.dart';

abstract class LaptopEvent extends Equatable {
  const LaptopEvent();

  @override
  List<Object?> get props => [];
}

class LoadLaptopsEvent extends LaptopEvent {
  const LoadLaptopsEvent();
}

class ToggleSortOrderEvent extends LaptopEvent {
  const ToggleSortOrderEvent();
}