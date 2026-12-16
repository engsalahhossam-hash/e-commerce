import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(const ProductState());

  void selectColor(int index) => emit(state.copyWith(selectedColorIndex: index));

  void selectCapacity(String capacity) => emit(state.copyWith(selectedCapacity: capacity));

  void addToCart() => emit(state.copyWith(cartCount: state.cartCount + 1));
}