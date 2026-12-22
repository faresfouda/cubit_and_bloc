import '../model/product_model.dart';

/// Fake product service that returns hard-coded data instead of calling an API.
class ProductServices {
  Future<List<ProductModel>> getProducts() async {
    // Simulates network latency.
    await Future.delayed(const Duration(seconds: 4));

    return const [
      ProductModel(id: '1', name: 'Laptop', price: 999.99),
      ProductModel(id: '2', name: 'Smartphone', price: 699.99),
      ProductModel(id: '3', name: 'Headphones', price: 149.99),
      ProductModel(id: '4', name: 'Smart Watch', price: 199.99),
      ProductModel(id: '5', name: 'Tablet', price: 449.99),
      ProductModel(id: '6', name: 'Keyboard', price: 79.99),
      ProductModel(id: '7', name: 'Mouse', price: 39.99),
      ProductModel(id: '8', name: 'Monitor', price: 299.99),
      ProductModel(id: '9', name: 'Speaker', price: 89.99),
      ProductModel(id: '10', name: 'Webcam', price: 59.99),
    ];
  }
}
