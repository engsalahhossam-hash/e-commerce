import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/store_repository.dart';
import '../datasources/store_local_datasource.dart';

class StoreRepositoryImpl implements StoreRepository {
  final StoreLocalDataSource localDataSource;

  const StoreRepositoryImpl(this.localDataSource);

  @override
  Future<List<CategoryEntity>> getCategories() {
    return localDataSource.getCategories();
  }

  @override
  Future<List<ProductEntity>> getLaptops({bool ascending = true}) async {
    final items = await localDataSource.getLaptops();
    final sorted = List<ProductEntity>.from(items)
      ..sort((a, b) => ascending ? a.price.compareTo(b.price) : b.price.compareTo(a.price));
    return sorted;
  }

  @override
  Future<List<ProductEntity>> getSaleProducts() {
    return localDataSource.getSaleProducts();
  }

  @override
  Future<ProductEntity> getFeaturedProduct() {
    return localDataSource.getFeaturedProduct();
  }
}