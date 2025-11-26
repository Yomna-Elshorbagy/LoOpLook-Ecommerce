import 'package:ecommerce/core/data/datasource/api_service.dart';
import 'package:ecommerce/features/home/presentation/pages/products_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/product_remote_data_source.dart';
import '../../data/repositories/product_repository.dart';
import '../../presentation/cubit/product_cubit.dart';
import '../../presentation/cubit/category_cubit.dart';


class ProductsPageWrapper extends StatelessWidget {
  const ProductsPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    //==> apiService => makes HTTP requests
    final api = ApiService();
    //==> here to calls API endpoints
    final remote = ProductRemoteDataSource(api);
    //==> provides clean data to cubits
    final repo = ProductRepository(remote);

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductCubit(repo)..fetchProducts()),
        BlocProvider(create: (_) => CategoryCubit(repo)..fetchCategories()),
      ],
      child: SafeArea(child: ProductsPage()),
    );
  }
}
