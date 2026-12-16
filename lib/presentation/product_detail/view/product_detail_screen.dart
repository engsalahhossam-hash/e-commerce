import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_assets.dart';
import '../../navigation/cubit/navigation_cubit.dart';
import '../cubit/product_cubit.dart';
import '../cubit/product_state.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  final List<Color> colors = const [
    Color(0xFF2E3138),
    Color(0xFF2552E1),
    Color(0xFFE2E4E8),
    Color(0xFFD4B996),
  ];

  final List<String> capacities = const ['64 gb', '256 gb', '512 gb'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E2432)),
          onPressed: () => context.read<NavigationCubit>().changeTab(0),
        ),
        title: const Text(
          'iPhone 11 Pro',
          style: TextStyle(color: Color(0xFF1E2432), fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          BlocBuilder<ProductCubit, ProductState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  child: Text(
                    'Cart: ${state.cartCount}',
                    style: const TextStyle(color: Color(0xFF2552E1), fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8EEFF),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'New',
                          style: TextStyle(color: Color(0xFF2552E1), fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: SizedBox(
                          height: 240,
                          child: Image.asset(
                            AppAssets.iphone11Pro,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => const Icon(Icons.phone_iphone, size: 140, color: Colors.grey),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Color',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E2432)),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: List.generate(colors.length, (index) {
                          final isSelected = state.selectedColorIndex == index;
                          return GestureDetector(
                            onTap: () => context.read<ProductCubit>().selectColor(index),
                            child: Container(
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF2552E1) : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 12,
                                backgroundColor: colors[index],
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Capacity',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E2432)),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: capacities.map((cap) {
                          final isSelected = state.selectedCapacity == cap;
                          return GestureDetector(
                            onTap: () => context.read<ProductCubit>().selectCapacity(cap),
                            child: Container(
                              margin: const EdgeInsets.only(right: 12),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF2552E1) : Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isSelected ? const Color(0xFF2552E1) : Colors.grey[200]!,
                                ),
                              ),
                              child: Text(
                                cap,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<ProductCubit>().addToCart();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Added iPhone 11 Pro (${state.selectedCapacity}) to cart'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2552E1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Add to cart',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}