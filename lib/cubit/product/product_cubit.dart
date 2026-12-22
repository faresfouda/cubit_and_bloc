import 'package:bloc/bloc.dart';
import 'package:cubit_and_bloc/cubit/product/product_state.dart';
import 'package:cubit_and_bloc/service/product_services.dart';

class ProductCubit extends Cubit<ProductsState> {
  ProductCubit() : super(ProductsInitial());

  Future<void> loadProducts() async {
    emit(ProductsLoading());
    try {
      final products = await ProductServices().getProducts();
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }
}
