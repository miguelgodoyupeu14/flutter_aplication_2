import 'package:flutter_application_2/src/data/datasources/product_local_data_source.dart';
import 'package:flutter_application_2/src/data/repositories/product_repository_impl.dart';
import 'package:flutter_application_2/src/domain/repositories/product_repository.dart';
import 'package:flutter_application_2/src/domain/usecases/create_product.dart';
import 'package:flutter_application_2/src/domain/usecases/delete_product.dart';
import 'package:flutter_application_2/src/domain/usecases/get_all_products.dart';
import 'package:flutter_application_2/src/domain/usecases/search_products.dart';
import 'package:flutter_application_2/src/domain/usecases/update_product.dart';
import 'package:flutter_application_2/src/presentation/products/providers/product_provider.dart';

class ServiceLocator {
  static late ProductLocalDataSource _productLocalDataSource;
  static late ProductRepository _productRepository;
  static late GetAllProducts _getAllProducts;
  static late CreateProduct _createProduct;
  static late UpdateProduct _updateProduct;
  static late DeleteProduct _deleteProduct;
  static late SearchProducts _searchProducts;
  static late ProductProvider _productProvider;

  static void init() {
    // Data Sources
    _productLocalDataSource = ProductLocalDataSourceImpl();

    // Repositories
    _productRepository = ProductRepositoryImpl(
      localDataSource: _productLocalDataSource,
    );

    // Use Cases
    _getAllProducts = GetAllProducts(_productRepository);
    _createProduct = CreateProduct(_productRepository);
    _updateProduct = UpdateProduct(_productRepository);
    _deleteProduct = DeleteProduct(_productRepository);
    _searchProducts = SearchProducts(_productRepository);

    // Providers
    _productProvider = ProductProvider(
      getAllProducts: _getAllProducts,
      createProduct: _createProduct,
      updateProduct: _updateProduct,
      deleteProduct: _deleteProduct,
      searchProducts: _searchProducts,
    );
  }

  // Getters
  static ProductProvider get productProvider => _productProvider;
}