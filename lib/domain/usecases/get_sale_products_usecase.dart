import '../entities/product_entity.dart';
import '../repositories/store_repository.dart';

class GetSaleProductsUseCase {
  final StoreRepository repository;

  const GetSaleProductsUseCase(this.repository);

  Future<List<ProductEntity>> call() {
    return repository.getSaleProducts();
  }
}