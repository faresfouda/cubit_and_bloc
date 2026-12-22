import 'package:cubit_and_bloc/cubit/cart/cart_cubit.dart';
import 'package:cubit_and_bloc/cubit/product/product_cubit.dart';
import 'package:cubit_and_bloc/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductCubit()..loadProducts()),
        BlocProvider(create: (_) => CartCubit()),
      ],
      child: MaterialApp(home: const MainScreen()),
    );
  }
}
