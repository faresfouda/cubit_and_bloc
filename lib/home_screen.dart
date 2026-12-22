import 'package:cubit_and_bloc/cubit/cart/cart_cubit.dart';
import 'package:cubit_and_bloc/cubit/product/product_cubit.dart';
import 'package:cubit_and_bloc/cubit/product/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: BlocBuilder<ProductCubit, ProductsState>(
        builder: (context, state) {
          return switch (state) {
            ProductsInitial() || ProductsLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            ProductsError(:final message) => Center(child: Text(message)),
            ProductsLoaded(:final products) => ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final p = products[index];
                return ListTile(
                  title: Text(p.name),
                  subtitle: BlocBuilder<CartCubit, CartState>(
                    builder: (context, cartState) {
                      final quantity =
                          cartState.items
                              .where((i) => i.product.id == p.id)
                              .firstOrNull
                              ?.quantity ??
                          0;

                      if (quantity == 0) {
                        return Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.add_shopping_cart),
                            label: const Text('Add to cart'),
                            onPressed: () =>
                                context.read<CartCubit>().addToCart(p),
                          ),
                        );
                      }

                      return Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove),
                            onPressed: () =>
                                context.read<CartCubit>().decrease(p.id),
                          ),
                          Text('$quantity'),
                          IconButton(
                            icon: const Icon(Icons.add),
                            onPressed: () =>
                                context.read<CartCubit>().increase(p.id),
                          ),
                        ],
                      );
                    },
                  ),
                  trailing: Text('\$${p.price.toStringAsFixed(2)}'),
                );
              },
            ),
          };
        },
      ),
    );
  }
}
