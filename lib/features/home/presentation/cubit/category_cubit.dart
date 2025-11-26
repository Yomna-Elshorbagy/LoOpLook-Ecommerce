import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/product_repository.dart';

class CategoryCubit extends Cubit<List<String>> {
  final ProductRepository repo;
  //==> start here with empty
  CategoryCubit(this.repo) : super([]);
  //==> ask reposatory to get all categories
  Future<void> fetchCategories() async {
    try {
      final cats = await repo.getAllCategories();
      //=> emit the repo
      emit(cats);
      //=> if there is wrong emit empty
    } catch (_) { emit([]); }
  }
}
