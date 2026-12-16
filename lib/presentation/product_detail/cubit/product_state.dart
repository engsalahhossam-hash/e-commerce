import 'package:equatable/equatable.dart';

class ProductState extends Equatable {
  final int selectedColorIndex;
  final String selectedCapacity;
  final int cartCount;

  const ProductState({
    this.selectedColorIndex = 1,
    this.selectedCapacity = '64 gb',
    this.cartCount = 0,
  });

  ProductState copyWith({
    int? selectedColorIndex,
    String? selectedCapacity,
    int? cartCount,
  }) {
    return ProductState(
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      selectedCapacity: selectedCapacity ?? this.selectedCapacity,
      cartCount: cartCount ?? this.cartCount,
    );
  }

  @override
  List<Object?> get props => [selectedColorIndex, selectedCapacity, cartCount];
}