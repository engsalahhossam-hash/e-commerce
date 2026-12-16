import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/store_local_datasource.dart';
import 'data/repositories/store_repository_impl.dart';
import 'domain/usecases/get_laptops_usecase.dart';
import 'presentation/laptops/bloc/laptop_bloc.dart';
import 'presentation/laptops/bloc/laptop_event.dart';
import 'presentation/navigation/cubit/navigation_cubit.dart';
import 'presentation/navigation/view/main_navigation_screen.dart';
import 'presentation/product_detail/cubit/product_cubit.dart';

void main() {
  final localDataSource = StoreLocalDataSourceImpl();
  final storeRepository = StoreRepositoryImpl(localDataSource);
  final getLaptopsUseCase = GetLaptopsUseCase(storeRepository);

  runApp(
    MyApp(getLaptopsUseCase: getLaptopsUseCase),
  );
}

class MyApp extends StatelessWidget {
  final GetLaptopsUseCase getLaptopsUseCase;

  const MyApp({super.key, required this.getLaptopsUseCase});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NavigationCubit()),
        BlocProvider(
          create: (_) => LaptopBloc(getLaptopsUseCase: getLaptopsUseCase)
            ..add(const LoadLaptopsEvent()),
        ),
        BlocProvider(create: (_) => ProductCubit()),
      ],
      child: MaterialApp(
        title: 'E-Commerce Clean BLoC App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const MainNavigationScreen(),
      ),
    );
  }
}