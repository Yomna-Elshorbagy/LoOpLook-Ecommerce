import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ecommerce/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce/features/faourit/presentation/pages/favorites_page.dart';
import 'package:ecommerce/features/home/presentation/pages/product_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../presentation/cubit/category_cubit.dart';
import '../../presentation/cubit/product_cubit.dart';
import '../../../../core/presentation/cubit/theme_cubit.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  String? selectedCategory;
  int selectedIndex = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    context.read<CategoryCubit>().fetchCategories();
    context.read<ProductCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final categoryCubit = context.watch<CategoryCubit>();
    final categories = categoryCubit.state;

    final productPage = Column(
      children: [
        if (categories.isNotEmpty)
          Padding(
            padding: EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: selectedCategory,
              hint: Text('select_category'.tr()),
              isExpanded: true,
              items: [
                //==> changes selected category ==> updates ProductGrid.
                DropdownMenuItem(
                  value: null,
                  child: Text('all_categories'.tr()),
                ),
                ...categories.map(
                      (c) => DropdownMenuItem(
                    value: c,
                    child: Text(c),
                  ),
                ),
              ],
              onChanged: (val) => setState(() => selectedCategory = val),
            ),
          )
        else
           Padding(
            padding: EdgeInsets.all(8.0),
            child: CircularProgressIndicator(),
          ),
        Expanded(child: ProductGrid(category: selectedCategory)),
      ],
    );

    //==> swipe between them via bottom navigation bar.
    final pages = [
      productPage,
       CartPage(),
       WishlistPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedIndex == 0
              ? 'products'.tr()
              : selectedIndex == 1
              ? 'cart'.tr()
              : 'wishlist'.tr(),
        ),
        centerTitle: true,
        actions: [
          // ==> Language toggle
          IconButton(
            icon: Icon(Icons.language),
            onPressed: () {
              final newLocale = context.locale.languageCode == 'en'
                  ? Locale('ar')
                  : Locale('en');
              context.setLocale(newLocale);
            },
          ),

          // ==> Theme toggle
          IconButton(
            icon: Icon(Icons.brightness_6),
            onPressed: () => context.read<ThemeCubit>().toggleTheme(),
          ),
        ],
      ),

      body: pages[selectedIndex],

      //=> When user taps icon => update selectedIndex.
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavKey,
        index: selectedIndex,
        backgroundColor: Colors.transparent,
        color: Colors.teal.shade100,
        buttonBackgroundColor: Colors.white,
        animationDuration: Duration(milliseconds: 300),
        height: 60,
        items: [
          Icon(Icons.store, size: 28, color: Colors.black),
          Icon(Icons.shopping_cart, size: 28, color: Colors.black),
          Icon(Icons.favorite, size: 28, color: Colors.black),
        ],
        onTap: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}
