import '../../domain/entities/product_entity.dart';

class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.name,
    required super.price,
    required super.image,
    required super.category,
    super.discountTag,
    super.isNew = false,
    super.capacities = const ['64 gb', '256 gb', '512 gb'],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      image: json['image'] as String,
      category: json['category'] as String,
      discountTag: json['discountTag'] as String?,
      isNew: json['isNew'] as bool? ?? false,
      capacities: (json['capacities'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const ['64 gb', '256 gb', '512 gb'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': image,
      'category': category,
      'discountTag': discountTag,
      'isNew': isNew,
      'capacities': capacities,
    };
  }
}