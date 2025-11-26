import 'package:ecommerce/features/cart/data/cart_item_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../auth/presentation/view/auth_screen.dart';
import '../../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../../faourit/data/favourit_item_model.dart';
import '../../../../faourit/presentation/cubit/favorite_cubit.dart';
import '../../../data/models/product_model.dart';
import '../product_detail_page.dart';

class ProductCardSimple extends StatelessWidget {
  final ProductModel product;

  const ProductCardSimple({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, List<FavoriteItem>>(
      builder: (context, favorites) {
        final isFavorite =
        context.read<FavoritesCubit>().isFavorite(product.id ?? 0);

        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailPage(product: product),
            ),
          ),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.r),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ==>image
                Expanded(
                  child: Stack(
                    children: [
                      Hero(
                        tag: 'product_${product.id}',
                        child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          imageUrl: product.thumbnail ?? "",
                          imageBuilder: (context, image) => Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: image,
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                          ),
                          placeholder: (context, url) =>
                              Container(color: Color(0xFFF2F0F3)),
                          errorWidget: (context, url, error) => Image.asset(
                            "assets/images/Add to Cart-amico.png",
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                      ),
                      // ==> favourite icon
                      Positioned(
                        top: 8,
                        right: 8,
                        child: GestureDetector(
                          onTap: () {

                            final user = FirebaseAuth.instance.currentUser;
                            if(user == null){
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Please login first"),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              Future.delayed(Duration(seconds: 2), () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => AuthScreen()),
                                );
                              });
                              return;
                            }

                            final favItem = FavoriteItem(
                              productId: product.id ?? 0,
                              title: product.title ?? '',
                              thumbnail: product.thumbnail ?? '',
                              price: product.price ?? 0,
                              rating: product.rating ?? 0,
                            );
                            context
                                .read<FavoritesCubit>()
                                .toggleFavorite(favItem);
                          },
                          child: CircleAvatar(
                            radius: 16.r,
                            backgroundColor: Colors.white,
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite ? Colors.red : Colors.grey,
                              size: 20.sp,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                //==> title
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Text(
                    product.title ?? "",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
                // ==> rating and pricing
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 14.sp),
                      SizedBox(width: 4.w),
                      Text('${product.rating}', style: TextStyle(fontSize: 12.sp)),
                      Spacer(),
                      Text(
                        '\$${product.price?.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                          fontSize: 13.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                // ==> stock
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Row(
                    children: [
                      Icon(
                        (product.stock ?? 0) > 0
                            ? Icons.check_circle
                            : Icons.remove_circle,
                        color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                        size: 14.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        (product.stock ?? 0) > 0
                            ? 'In stock (${product.stock})'
                            : 'Out of stock',
                        style: TextStyle(
                          color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                // ==> add to cart button
                ElevatedButton.icon(
                  onPressed: (product.stock ?? 0) > 0
                      ? () {
                    final user = FirebaseAuth.instance.currentUser;
                    if(user == null){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please login first"),
                          duration: Duration(seconds: 2),
                        ),
                      );


                      Future.delayed(Duration(seconds: 2), () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => AuthScreen()),
                        );
                      });

                      return;
                    }

                    context.read<CartCubit>().addToCart(
                      CartItem(
                        productId: product.id ?? 1,
                        title: product.title ?? "",
                        price: product.price ?? 0.0,
                        quantity: 1,
                        thumbnail: product.thumbnail ?? "",
                      ),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content: Text('Added to cart',
                            style: TextStyle(color: Colors.white)),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  }
                      : null,
                  icon: Icon(Icons.add_shopping_cart, size: 14.sp),
                  label: Text('Add to Cart', style: TextStyle(fontSize: 12.sp)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Colors.teal,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    minimumSize: Size(double.infinity, 36.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                ),

              ],
            ),
          ),
        );
      },
    );
  }
}
