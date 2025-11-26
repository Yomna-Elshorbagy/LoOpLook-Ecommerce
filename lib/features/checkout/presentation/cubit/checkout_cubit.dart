import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cart/presentation/cubit/cart_cubit.dart';
import '../../../cart/presentation/cubit/cart_state.dart';

//==> all checkout states
abstract class CheckoutState {}

class CheckoutInitial extends CheckoutState {}
class CheckoutProcessing extends CheckoutState {}
class CheckoutSuccess extends CheckoutState {
  final double total; //hold final amount
  CheckoutSuccess(this.total);
}

class CheckoutError extends CheckoutState {
  final String message;
  CheckoutError(this.message);
}

class CheckoutCubit extends Cubit<CheckoutState> {
  //==> inject cart cubit
  final CartCubit cartCubit;

  CheckoutCubit(this.cartCubit) : super(CheckoutInitial());

  Future<void> placeOrder() async {
    //==> check if cart loaded
    if (cartCubit.state is! CartLoaded) {
      emit(CheckoutError('Cart not loaded'));
      return;
    }
    //==> get all cart items
    final cartItems = (cartCubit.state as CartLoaded).items;

    //==> validate that items not empty
    if (cartItems.isEmpty) {
      emit(CheckoutError('Cart is empty'));
      return;
    }
    //==> emit loading to ui
    emit(CheckoutProcessing());

    //===> simulate delay for processing
    await Future.delayed(const Duration(seconds: 2));

    //===> calculate total
    final total = cartCubit.total;

    //===> clear cart after successful checkout
    await cartCubit.clearCart();

    emit(CheckoutSuccess(total));
  }
}
