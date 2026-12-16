import 'package:equatable/equatable.dart';
import '../../../domain/entities/product_entity.dart';

class LaptopState extends Equatable {
  final List<ProductEntity> laptops;
  final bool ascending;
  final bool isLoading;

  const LaptopState({
    this.laptops = const [],
    this.ascending = true,
    this.isLoading = false,
  });

  LaptopState copyWith({
    List<ProductEntity>? laptops,
    bool? ascending,
    bool? isLoading,
  }) {
    return LaptopState(
      laptops: laptops ?? this.laptops,
      ascending: ascending ?? this.ascending,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [laptops, ascending, isLoading];
}