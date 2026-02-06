import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_clean_architecture_app/features/products/data/repo/repo_imp.dart';
import 'package:store_clean_architecture_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:store_clean_architecture_app/features/products/presentation/pages/product_page.dart';

import 'features/products/data/datasource/product_remote_data_source.dart';
import 'features/products/domain/usecase/get_all_products_usecase.dart';

void main() async {
  final productRemoteDataSource= ProductRemoteImpWithDio();
  final productRepository= RepoImp(remote:productRemoteDataSource );
  final getAllProductsUsecase= GetAllProductsUsecase(repo: productRepository);

  WidgetsFlutterBinding.ensureInitialized();

  final remote = ProductRemoteImpWithDio();
  try {
    final products = await remote.getAllProduct();
    print(' TOTAL PRODUCTS: ${products.length}');
  } catch (e) {
    print(' ERROR: $e');
  }
  runApp( MyApp(
    getAllProductsUsecase: getAllProductsUsecase,
  ));
}

class MyApp extends StatelessWidget {
  final GetAllProductsUsecase getAllProductsUsecase;

  const MyApp({super.key, required this.getAllProductsUsecase});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => ProductCubit(getAllProductsUsecase)..fetchProduct(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const ProductPage(),
      ),
    );
  }
}
