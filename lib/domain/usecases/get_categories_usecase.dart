import '../entities/category_entity.dart';
import '../repositories/store_repository.dart';

class GetCategoriesUseCase {
  final StoreRepository repository;

  const GetCategoriesUseCase(this.repository);

  Future<List<CategoryEntity>> call() {
    return repository.getCategories();
  }
}