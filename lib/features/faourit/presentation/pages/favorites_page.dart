import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/favourit_item_model.dart';
import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../cubit/favorite_cubit.dart';
import '../../../cart/data/cart_item_model.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: BlocBuilder<FavoritesCubit, List<FavoriteItem>>(
        builder: (context, favorites) {
          if (favorites.isEmpty) {
            return const Center(
              child: Text(
                'No favorites yet',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemCount: favorites.length,
            itemBuilder: (_, i) {
              final item = favorites[i];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).cardColor,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item.thumbnail,
                      width: 70.w,
                      height: 70.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "\$${item.price.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ===> Add to Cart button
                      IconButton(
                        icon: const Icon(Icons.shopping_cart, color: Colors.teal),
                        onPressed: () {
                          final cartItem = CartItem(
                            productId: item.productId,
                            title: item.title,
                            price: item.price,
                            quantity: 1,
                            thumbnail: item.thumbnail,
                          );

                          cartCubit.addToCart(cartItem);
                          context.read<FavoritesCubit>().toggleFavorite(item);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to cart and removed from wishlist')),
                          );
                        },
                      ),

                      // ===> Delete from favorites
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          context.read<FavoritesCubit>().toggleFavorite(item);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
