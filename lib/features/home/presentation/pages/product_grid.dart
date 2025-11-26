import 'package:ecommerce/features/home/presentation/pages/widgets/product_card.dart';
import 'package:ecommerce/features/home/presentation/pages/widgets/product_list_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/product_model.dart';
import '../../presentation/cubit/product_cubit.dart';
import '../cubit/product_state.dart';

class ProductGrid extends StatefulWidget {
  final String? category;
  const ProductGrid({this.category, super.key});

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  bool isGrid = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ===>  toolbar: Grid/List toggle & Refresh
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              //==> here is the switching between grid and list
              IconButton(
                icon: Icon(isGrid ? Icons.grid_view : Icons.view_list),
                onPressed: () => setState(() => isGrid = !isGrid),
              ),
              SizedBox(width: 8),
              Text(
                'View: ${isGrid ? 'Grid' : 'List'}',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              Spacer(),
              IconButton(
                //==> here refresh button
                onPressed: () => context.read<ProductCubit>().fetchProducts(),
                icon: Icon(Icons.refresh),
              ),
            ],
          ),
        ),

        // ===> BlocBuilder for Products cubit
        Expanded(
          child: BlocBuilder<ProductCubit, ProductState>(
            builder: (context, state) {
              if (state is ProductLoading) {
                return Center(child: CircularProgressIndicator());
              }

              if (state is ProductLoaded) {
                final allProducts = state.products;
                //product filtering for category
                // if category is selected  filter
                final filtered = widget.category == null
                    ? allProducts
                    : allProducts
                    .where((p) =>
                p.category?.toLowerCase() ==
                    widget.category?.toLowerCase())
                    .toList();

                if (filtered.isEmpty) {
                  return Center(child: Text('No products found.'));
                }

                return isGrid
                    ? _buildGrid(filtered)
                    : _buildList(filtered);
              }

              if (state is ProductError) {
                return Center(child: Text(state.message));
              }

              return SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }

  // ===>  grid View
  Widget _buildGrid(List<ProductModel> items) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => ProductCardSimple(product: items[i]),
    );
  }

  //  ===> List View
  Widget _buildList(List<ProductModel> items) {
    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (_, i) => ProductListItem(product: items[i]),
    );
  }
}
