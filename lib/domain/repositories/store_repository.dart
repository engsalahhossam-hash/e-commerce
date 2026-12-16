import '../entities/category_entity.dart';
import '../entities/product_entity.dart';

abstract class StoreRepository {
  Future<List<CategoryEntity>> getCategories();
  Future<List<ProductEntity>> getLaptops({bool ascending = true});
  Future<List<ProductEntity>> getSaleProducts();
  Future<ProductEntity> getFeaturedProduct();
}