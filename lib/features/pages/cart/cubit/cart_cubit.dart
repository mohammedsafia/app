import 'package:app/features/pages/cart/models/cart_item_model.dart';
import 'package:app/features/pages/home/models/product_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  final List<CartItemModel> _cartItems = [];

  List<CartItemModel> get cartItems => _cartItems;

  double get totalPrice {
    double total = 0.0;
    for (var item in _cartItems) {
      total += (item.product.price * item.quantity);
    }
    return total;
  }

  void addToCart(ProductModel product) {
    int index = _cartItems.indexWhere((element) => element.product.id == product.id);

    if (index != -1) {
      _cartItems[index].quantity++;
    } else {
      _cartItems.add(CartItemModel(product: product));
    }

    _emitCart();
  }

  void removeFromCart(ProductModel product) {
    int index = _cartItems.indexWhere((element) => element.product.id == product.id);

    if (index != -1) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
    }

    _emitCart();
  }

  void deleteItemCompletely(int productId) {
    _cartItems.removeWhere((item) => item.product.id == productId);
    _emitCart();
  }

  void _emitCart() {
    emit(CartUpdatedState(
      items: List.from(_cartItems),
      totalPrice: totalPrice
    ));
  }
}