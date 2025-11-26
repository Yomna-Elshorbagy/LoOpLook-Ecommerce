import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../cubit/checkout_cubit.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    //==> creates a checkoutCubit and injects the existing cartCubit.
    return BlocProvider(
      create: (_) => CheckoutCubit(context.read<CartCubit>()),
      child: Scaffold(
        appBar: AppBar(title: Text('Checkout')),
        //==>here listens for state changes
        body: BlocConsumer<CheckoutCubit, CheckoutState>(
          listener: (context, state) {
            if (state is CheckoutError) {
              //==> here it shows snack bar when checkout fails
              ScaffoldMessenger.of(context)
                  .showSnackBar(
                  SnackBar(
                      content: Text(state.message)
                  ));
            } else if (
            state is CheckoutSuccess
            ) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(
                        'Order placed! Total: \$${state.total.toStringAsFixed(2)}'
                    )),
              );
            }
          },
          builder: (context, state) {
            //==>here if processing => show loader
            if (state is CheckoutProcessing) {
              //=> show loader
              return Center(child: CircularProgressIndicator());
              //==> If success => show success message
            } else if (state is CheckoutSuccess) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 80
                    ),
                     SizedBox(height: 16),
                    Text('Order placed successfully! Total: \$${state.total.toStringAsFixed(2)}'),
                  ],
                ),
              );
            }

            //==> default: show checkout button
            final cartCubit = context.read<CartCubit>();
            final total = cartCubit.total;

            return Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    //==> here i shows each product in checkout summary
                    child: ListView(
                      children: cartCubit.cartBox.values
                          .map((item) => ListTile(
                        title: Text(item.title),
                        subtitle: Text('Quantity: ${item.quantity}'),
                        trailing: Text('\$${(item.price * item.quantity).toStringAsFixed(2)}'),
                      ))
                          .toList(),
                    ),
                  ),
                  Text(
                      'Total: \$${total.toStringAsFixed(2)}',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold
                      )),
                  SizedBox(height: 16),
                  //==> here i place order
                  ElevatedButton(
                    onPressed: () => context.read<CheckoutCubit>().placeOrder(),
                    child: Text('Place Order'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
