import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:cubit_and_bloc/model/cart_item.dart';
import 'package:cubit_and_bloc/model/product_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  void addToCart(ProductModel product) {
    final exists = state.items.any((i) => i.product.id == product.id);
    if (exists) {
      increase(product.id); // increase quantity if already in cart
      return;
    }
    emit(
      state.copyWith(
        items: [
          ...state.items,
          CartItem(product: product),
        ],
      ),
    );
  }

  void removeFromCart(String productId) {
    emit(
      state.copyWith(
        items: state.items.where((i) => i.product.id != productId).toList(),
      ),
    );
  }

  void increase(String productId) {
    emit(
      state.copyWith(
        items: state.items
            .map(
              (i) => i.product.id == productId
                  ? i.copyWith(quantity: i.quantity + 1)
                  : i,
            )
            .toList(),
      ),
    );
  }

  void decrease(String productId) {
    final item = state.items
        .where((i) => i.product.id == productId)
        .firstOrNull;
    if (item == null) return;
    if (item.quantity <= 1) {
      removeFromCart(productId); // remove item if quantity is 1 or less
            return;
    }
    emit(
      state.copyWith(
        items: state.items
            .map(
              (i) => i.product.id == productId
                  ? i.copyWith(quantity: i.quantity - 1)
                  : i,
            )
            .toList(),
      ),
    );
  }
}
