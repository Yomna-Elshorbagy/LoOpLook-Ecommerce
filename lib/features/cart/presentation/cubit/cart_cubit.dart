import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../data/cart_item_model.dart';
import 'cart_state.dart';

//==> manages all cart logic
class CartCubit extends Cubit<CartState> {
  //==> refrance to cartItem hive
  final Box<CartItem> cartBox;
  //==> constructor recives a hive box and imidiatly load cart
  CartCubit(this.cartBox) : super(CartInitial()) {

    loadCart();
  }

  //===> load all cart items initially from hive abd emits cartLoaded with list of items
  Future<void> loadCart() async {
    await Future.delayed(const Duration(seconds: 1)).then((e){
      var items = cartBox.values.toList();
      emit(CartLoaded(items));
    });

  }
  Future<void> updateQuantity(int productId, int quantity) async {

    //==> load ==> update quantity ==> save to hive
    if (!cartBox.containsKey(productId)) return;
    final item = cartBox.get(productId)!;
    item.quantity = quantity;
    await item.save();
    //=> reload list and emit new state
    final items = cartBox.values.toList();
    emit(CartLoaded(items));
  }
  //===> add or update an item in the cart
  Future<void> addToCart(CartItem item) async {
    //=> show loading state temporarily.
    emit(CartInitial());
    if (cartBox.containsKey(item.productId)) {
      //==> 1- update existing && if item already exist
      final existing = cartBox.get(item.productId)!;
      existing.quantity += item.quantity;
      await existing.save();
    } else {
      //==> 2- add new item to hive
      await cartBox.put(item.productId, item);
    }

    // ==> 3- force rebuild by reloading list to ui
    final items = cartBox.values.toList();
    emit(CartLoaded(items));
  }

  // ==> 4- remove one item
  Future<void> removeFromCart(int productId) async {
    await cartBox.delete(productId);
    emit(CartLoaded(cartBox.values.toList()));
  }

  // ==> 5- clear all items
  Future<void> clearCart() async {
    await cartBox.clear();
    emit(CartLoaded([]));
  }

  // ==> 6- refresh manually if needed
  void refresh() {
    emit(CartLoaded(cartBox.values.toList()));
  }

  //==> 7- get current total by calculation
  double get total {
    return cartBox.values.fold(
      0,
          (sum, item) => sum + (item.price * item.quantity),
    );
  }
}
