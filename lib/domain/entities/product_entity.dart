import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final String image;
  final String category;
  final String? discountTag;
  final bool isNew;
  final List<String> capacities;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    this.discountTag,
    this.isNew = false,
    this.capacities = const ['64 gb', '256 gb', '512 gb'],
  });

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        image,
        category,
        discountTag,
        isNew,
        capacities,
      ];
}