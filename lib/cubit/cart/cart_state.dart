part of 'cart_cubit.dart';

@immutable
class CartState {
  final List<CartItem> items;

  const CartState({this.items = const []});

  double get totalPrice => items.fold(0, (sum, item) => sum + item.totalPrice);

  int get totalCount => items.fold(0, (sum, item) => sum + item.quantity);

  CartState copyWith({List<CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }
}
