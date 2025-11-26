import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../auth/presentation/view/auth_screen.dart';
import '../../../../faourit/data/favourit_item_model.dart';
import '../../../../faourit/presentation/cubit/favorite_cubit.dart';
import '../../../data/models/product_model.dart';
import '../product_detail_page.dart';

class ProductListItem extends StatelessWidget {
  final ProductModel product;

  const ProductListItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, List<FavoriteItem>>(
      builder: (context, favorites) {
        final isFavorite =
        context.read<FavoritesCubit>().isFavorite(product.id ?? 0);

        return InkWell(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProductDetailPage(product: product)),
          ),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            child: Padding(
              padding: EdgeInsets.all(8.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===> thumbnail
                  Hero(
                    tag: 'product_${product.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: CachedNetworkImage(
                        imageUrl: product.thumbnail ?? "",
                        width: 90.w,
                        height: 90.h,
                        fit: BoxFit.cover,
                        placeholder: (context, _) => Container(
                          width: 90.w,
                          height: 90.h,
                          color: Color(0xFFEAEAEA),
                          child: Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          width: 90.w,
                          height: 90.h,
                          color: Color(0xFFE0E0E0),
                          child: Icon(Icons.image_not_supported, size: 30),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 10.w),

                  // ===> product Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15.sp,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          product.description ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              color: Colors.grey[600], fontSize: 13.sp),
                        ),
                        SizedBox(height: 6.h),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 14.sp),
                            SizedBox(width: 4.w),
                            Text(
                              '${product.rating ?? 0.0}',
                              style: TextStyle(fontSize: 12.sp),
                            ),
                            Spacer(),
                            Text(
                              '\$${product.price?.toStringAsFixed(2) ?? "0.00"}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.teal,
                                fontSize: 13.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ===> Favorite Icon
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ),


                    onPressed: () {
                      //==> authentication on user to logged in first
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
                      context.read<FavoritesCubit>().toggleFavorite(favItem);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
