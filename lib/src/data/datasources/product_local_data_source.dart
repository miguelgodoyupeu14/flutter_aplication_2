import 'package:flutter_application_2/src/data/models/product_model.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<ProductModel> getProduct(String id);
  Future<ProductModel> createProduct(ProductModel product);
  Future<ProductModel> updateProduct(ProductModel product);
  Future<void> deleteProduct(String id);
  Future<List<ProductModel>> searchProducts(String query);
  Future<List<ProductModel>> getProductsByCategory(String category);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  // Simulamos una base de datos en memoria
  static final List<ProductModel> _products = [];

  @override
  Future<List<ProductModel>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simular delay de red
    return List.from(_products);
  }

  @override
  Future<ProductModel> getProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final product = _products.firstWhere(
      (p) => p.id == id,
      orElse: () => throw Exception('Producto no encontrado'),
    );
    
    return product;
  }

  @override
  Future<ProductModel> createProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Verificar que no exista un producto con el mismo nombre
    final existingProduct = _products.where((p) => p.name.toLowerCase() == product.name.toLowerCase()).firstOrNull;
    
    if (existingProduct != null) {
      throw Exception('Ya existe un producto con este nombre');
    }
    
    _products.add(product);
    return product;
  }

  @override
  Future<ProductModel> updateProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final index = _products.indexWhere((p) => p.id == product.id);
    
    if (index == -1) {
      throw Exception('Producto no encontrado');
    }
    
    // Verificar que no exista otro producto con el mismo nombre
    final existingProduct = _products.where(
      (p) => p.name.toLowerCase() == product.name.toLowerCase() && p.id != product.id
    ).firstOrNull;
    
    if (existingProduct != null) {
      throw Exception('Ya existe otro producto con este nombre');
    }
    
    _products[index] = product;
    return product;
  }

  @override
  Future<void> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _products.indexWhere((p) => p.id == id);
    
    if (index == -1) {
      throw Exception('Producto no encontrado');
    }
    
    _products.removeAt(index);
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    if (query.trim().isEmpty) {
      return getAllProducts();
    }
    
    final lowercaseQuery = query.toLowerCase();
    
    return _products.where((product) =>
      product.name.toLowerCase().contains(lowercaseQuery) ||
      product.description.toLowerCase().contains(lowercaseQuery) ||
      product.category.toLowerCase().contains(lowercaseQuery)
    ).toList();
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 400));
    
    return _products.where((product) => 
      product.category.toLowerCase() == category.toLowerCase()
    ).toList();
  }
}