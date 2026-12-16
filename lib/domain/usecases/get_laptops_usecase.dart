import '../entities/product_entity.dart';
import '../repositories/store_repository.dart';

class GetLaptopsUseCase {
  final StoreRepository repository;

  const GetLaptopsUseCase(this.repository);

  Future<List<ProductEntity>> call({bool ascending = true}) {
    return repository.getLaptops(ascending: ascending);
  }
}