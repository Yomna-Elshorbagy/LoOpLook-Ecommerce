import 'package:ecommerce/features/home/presentation/cubit/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/product_repository.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repo;
  //=> called repo to get initial
  ProductCubit(this.repo) : super(ProductInitial());

  //==> here to fetch and get all products
  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      final list = await repo.getAllProducts();

      emit(ProductLoaded(list));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
