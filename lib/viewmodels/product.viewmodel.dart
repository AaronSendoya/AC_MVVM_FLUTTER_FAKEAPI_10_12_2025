import 'package:flutter/foundation.dart';
import '../models/product.model.dart';
import '../services/product.service.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _productService = ProductService();
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _setLoading(true);
    try {
      _products = await _productService.getAllProducts();
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching products: $e');
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addProduct(Product product) async {
    _setLoading(true);
    try {
      final newProduct = await _productService.createProduct(product);
      // Since the API is fake and doesn't persist, we add it to our local list manually
      // We might need to adjust the ID if the API returns a fixed ID (often 21 for fakestoreapi)
      // For simulation, we'll just add what the API returned or the input product
      _products.add(newProduct); 
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error adding product: $e');
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> editProduct(int id, Product product) async {
    _setLoading(true);
    try {
      await _productService.updateProduct(id, product);
      // Simulate update locally
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = product;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error updating product: $e');
      }
    } finally {
      _setLoading(false);
    }
  }

  Future<void> removeProduct(int id) async {
    _setLoading(true);
    try {
      await _productService.deleteProduct(id);
      // Simulate delete locally
      _products.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error deleting product: $e');
      }
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
