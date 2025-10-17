import 'package:flutter/material.dart';
import 'package:flutter_application_2/src/core/error/failures.dart';
import 'package:flutter_application_2/src/core/usecase/usecase.dart';
import 'package:flutter_application_2/src/domain/entities/product.dart';
import 'package:flutter_application_2/src/domain/usecases/create_product.dart';
import 'package:flutter_application_2/src/domain/usecases/delete_product.dart';
import 'package:flutter_application_2/src/domain/usecases/get_all_products.dart';
import 'package:flutter_application_2/src/domain/usecases/search_products.dart';
import 'package:flutter_application_2/src/domain/usecases/update_product.dart';

enum ProductState { initial, loading, loaded, error }

class ProductProvider with ChangeNotifier {
  final GetAllProducts getAllProducts;
  final CreateProduct createProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;
  final SearchProducts searchProducts;

  ProductProvider({
    required this.getAllProducts,
    required this.createProduct,
    required this.updateProduct,
    required this.deleteProduct,
    required this.searchProducts,
  });

  // Estado
  ProductState _state = ProductState.initial;
  List<Product> _products = [];
  String _errorMessage = '';
  Product? _selectedProduct;
  String _searchQuery = '';

  // Getters
  ProductState get state => _state;
  List<Product> get products => _products;
  String get errorMessage => _errorMessage;
  Product? get selectedProduct => _selectedProduct;
  String get searchQuery => _searchQuery;
  bool get isLoading => _state == ProductState.loading;
  bool get hasError => _state == ProductState.error;
  bool get hasProducts => _products.isNotEmpty;

  // Filtros
  List<Product> get filteredProducts {
    if (_searchQuery.isEmpty) {
      return _products;
    }
    
    return _products.where((product) {
      final searchLower = _searchQuery.toLowerCase();
      return product.name.toLowerCase().contains(searchLower) ||
             product.description.toLowerCase().contains(searchLower) ||
             product.category.toLowerCase().contains(searchLower);
    }).toList();
  }

  // Obtener todos los productos
  Future<void> loadAllProducts() async {
    _setState(ProductState.loading);
    
    final result = await getAllProducts(NoParams());
    
    result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _setState(ProductState.error);
      },
      (productsList) {
        _products = productsList;
        _setState(ProductState.loaded);
      },
    );
  }

  // Crear producto
  Future<bool> addProduct(Product product) async {
    _setState(ProductState.loading);
    
    final result = await createProduct(CreateProductParams(product: product));
    
    return result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _setState(ProductState.error);
        return false;
      },
      (newProduct) {
        _products.add(newProduct);
        _setState(ProductState.loaded);
        return true;
      },
    );
  }

  // Actualizar producto
  Future<bool> editProduct(Product product) async {
    _setState(ProductState.loading);
    
    final result = await updateProduct(UpdateProductParams(product: product));
    
    return result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _setState(ProductState.error);
        return false;
      },
      (updatedProduct) {
        final index = _products.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          _products[index] = updatedProduct;
        }
        _setState(ProductState.loaded);
        return true;
      },
    );
  }

  // Eliminar producto
  Future<bool> removeProduct(String productId) async {
    _setState(ProductState.loading);
    
    final result = await deleteProduct(DeleteProductParams(id: productId));
    
    return result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _setState(ProductState.error);
        return false;
      },
      (_) {
        _products.removeWhere((product) => product.id == productId);
        _setState(ProductState.loaded);
        return true;
      },
    );
  }

  // Buscar productos
  Future<void> searchProductsByQuery(String query) async {
    _searchQuery = query;
    
    if (query.trim().isEmpty) {
      notifyListeners();
      return;
    }

    _setState(ProductState.loading);
    
    final result = await searchProducts(SearchProductsParams(query: query));
    
    result.fold(
      (failure) {
        _errorMessage = _mapFailureToMessage(failure);
        _setState(ProductState.error);
      },
      (productsList) {
        _products = productsList;
        _setState(ProductState.loaded);
      },
    );
  }

  // Seleccionar producto
  void selectProduct(Product? product) {
    _selectedProduct = product;
    notifyListeners();
  }

  // Limpiar búsqueda
  void clearSearch() {
    _searchQuery = '';
    loadAllProducts();
  }

  // Limpiar errores
  void clearError() {
    if (_state == ProductState.error) {
      _setState(ProductState.loaded);
    }
  }

  // Filtrar por categoría
  List<Product> getProductsByCategory(String category) {
    return _products.where((product) => product.category == category).toList();
  }

  // Obtener categorías únicas
  List<String> get uniqueCategories {
    return _products.map((product) => product.category).toSet().toList();
  }

  // Estadísticas
  int get totalProducts => _products.length;
  
  double get totalInventoryValue {
    return _products.fold(0.0, (sum, product) => sum + (product.price * product.stock));
  }

  int get totalStock {
    return _products.fold(0, (sum, product) => sum + product.stock);
  }

  // Métodos privados
  void _setState(ProductState newState) {
    _state = newState;
    notifyListeners();
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case const (ValidationFailure):
        return (failure as ValidationFailure).message;
      case const (ServerFailure):
        return 'Error del servidor. Intente nuevamente.';
      case const (CacheFailure):
        return 'Error de almacenamiento. Verifique su conexión.';
      default:
        return 'Error inesperado. Intente nuevamente.';
    }
  }
}