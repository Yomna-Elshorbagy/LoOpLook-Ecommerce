
import '../../data/cart_item_model.dart';

//==> base class for all states
abstract class CartState {}

class CartInitial extends CartState {}

//==> State that holds loaded list of items
class CartLoaded extends CartState {
  List<CartItem> items;

  CartLoaded(this.items);

  double get total =>
      items.fold(0.0, (sum, item) => sum + item.price * item.quantity);
}
