import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../checkout/presentation/pages/checkout_screen.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import 'widget/cart_item_tile.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  //==> first load cart Hive
  @override
  void initState() {
    super.initState();
    // ===> force reload the cart each time the screen opens
    Future.microtask(() {
      context.read<CartCubit>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //==> page listens to CartCubit state changes
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartInitial) {
              //==> show spinner
              return Center(child: CircularProgressIndicator());
              //==> Show ==> Cart is empty ==> if no items.
            } else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return Center(child: Text('Cart is empty'));
              }

              return Column(
                children: [
                  Expanded(
                    //==> listen to cart item
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                      itemCount: state.items.length,
                      //==> displays each cart item using CartItemTile
                      itemBuilder: (_, i) => CartItemTile(item: state.items[i]),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          offset: Offset(0, -2),
                          blurRadius: 6.r,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total:',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '\$${state.total.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.white12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            Expanded(
                              //==> navigates to checkout screen.
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => CheckoutPage()),
                                  );
                                },
                                icon: Icon(Icons.payment, size: 18.sp),
                                label: Text(
                                    'Checkout',
                                    style: TextStyle(fontSize: 14.sp,color: Colors.white)
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  padding: EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              //==> clear cart item
                              child: OutlinedButton.icon(
                                onPressed: () => context.read<CartCubit>().clearCart(),
                                icon: Icon(
                                    Icons.delete_forever,
                                    size: 18.sp
                                ),
                                label: Text('Clear Cart',
                                    style: TextStyle(
                                        fontSize: 14.sp
                                    )),
                                style: OutlinedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                      ],
                    ),
                  ),
                ],
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
