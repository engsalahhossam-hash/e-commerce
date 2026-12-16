import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_assets.dart';
import '../../../domain/entities/category_entity.dart';
import '../../navigation/cubit/navigation_cubit.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  final List<CategoryEntity> categories = const [
    CategoryEntity(id: '1', title: 'All', image: ''),
    CategoryEntity(id: '2', title: 'Computers', image: AppAssets.laptopSurface),
    CategoryEntity(id: '3', title: 'Accessories', image: ''),
    CategoryEntity(id: '4', title: 'Smartphones', image: AppAssets.iphone11Pro),
    CategoryEntity(id: '5', title: 'Smart objects', image: AppAssets.speaker),
    CategoryEntity(id: '6', title: 'Speakers', image: AppAssets.speaker),
    CategoryEntity(id: '7', title: 'Audio & Wearables', image: ''),
  ];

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
          'Categories',
          style: TextStyle(color: Color(0xFF1E2432), fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = categories[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2)),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              title: Text(
                item.title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1E2432)),
              ),
              trailing: item.image.isNotEmpty
                  ? SizedBox(
                      width: 44,
                      height: 44,
                      child: Image.asset(
                        item.image,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),
                    )
                  : Icon(Icons.chevron_right, color: Colors.grey[400]),
              onTap: () {
                if (item.title == 'Computers') {
                  context.read<NavigationCubit>().changeTab(2);
                }
              },
            ),
          );
        },
      ),
    );
  }
}