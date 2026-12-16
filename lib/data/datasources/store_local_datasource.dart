import '../../core/constants/app_assets.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

abstract class StoreLocalDataSource {
  Future<List<CategoryModel>> getCategories();
  Future<List<ProductModel>> getLaptops();
  Future<List<ProductModel>> getSaleProducts();
  Future<ProductModel> getFeaturedProduct();
}

class StoreLocalDataSourceImpl implements StoreLocalDataSource {
  @override
  Future<List<CategoryModel>> getCategories() async {
    return const [
      CategoryModel(id: '1', title: 'All', image: ''),
      CategoryModel(id: '2', title: 'Computers', image: AppAssets.laptopSurface),
      CategoryModel(id: '3', title: 'Accessories', image: ''),
      CategoryModel(id: '4', title: 'Smartphones', image: AppAssets.iphone11Pro),
      CategoryModel(id: '5', title: 'Smart objects', image: AppAssets.speaker),
      CategoryModel(id: '6', title: 'Speakers', image: AppAssets.speaker),
      CategoryModel(id: '7', title: 'Audio & Wearables', image: ''),
    ];
  }

  @override
  Future<List<ProductModel>> getLaptops() async {
    return const [
      ProductModel(
        id: 'l1',
        name: 'Surface Laptop 3',
        price: 45000,
        image: AppAssets.laptopSurface,
        category: 'Laptop',
      ),
      ProductModel(
        id: 'l2',
        name: 'XPS Laptop 13',
        price: 25000,
        image: AppAssets.laptopXps,
        category: 'Laptop',
      ),
      ProductModel(
        id: 'l3',
        name: 'LG Gram 17',
        price: 25000,
        image: AppAssets.laptopLg,
        category: 'Laptop',
      ),
      ProductModel(
        id: 'l4',
        name: 'MacBook Pro 13',
        price: 75000,
        image: AppAssets.laptopMacbook,
        category: 'Laptop',
      ),
    ];
  }

  @override
  Future<List<ProductModel>> getSaleProducts() async {
    return const [
      ProductModel(
        id: 's1',
        name: 'Smartphones',
        price: 35000,
        image: AppAssets.phoneBanner,
        category: 'Smartphones',
        discountTag: '-50%',
      ),
      ProductModel(
        id: 's2',
        name: 'Monitors',
        price: 25000,
        image: AppAssets.monitor,
        category: 'Monitors',
        discountTag: '-50%',
      ),
    ];
  }

  @override
  Future<ProductModel> getFeaturedProduct() async {
    return const ProductModel(
      id: 'p1',
      name: 'iPhone 11 Pro',
      price: 15000,
      image: AppAssets.iphone11Pro,
      category: 'Smartphones',
      isNew: true,
      capacities: ['64 gb', '256 gb', '512 gb'],
    );
  }
}