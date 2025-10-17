import 'package:dartz/dartz.dart';
import 'package:flutter_application_2/src/core/error/failures.dart';
import 'package:flutter_application_2/src/data/datasources/product_local_data_source.dart';
import 'package:flutter_application_2/src/data/models/product_model.dart';
import 'package:flutter_application_2/src/domain/entities/product.dart';
import 'package:flutter_application_2/src/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Product>>> getAllProducts() async {
    try {
      final products = await localDataSource.getAllProducts();
      return Right(products);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Product>> getProduct(String id) async {
    try {
      final product = await localDataSource.getProduct(id);
      return Right(product);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Product>> createProduct(Product product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      final createdProduct = await localDataSource.createProduct(productModel);
      return Right(createdProduct);
    } catch (e) {
      if (e.toString().contains('Ya existe un producto')) {
        return Left(ValidationFailure(e.toString()));
      }
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct(Product product) async {
    try {
      final productModel = ProductModel.fromEntity(product);
      final updatedProduct = await localDataSource.updateProduct(productModel);
      return Right(updatedProduct);
    } catch (e) {
      if (e.toString().contains('Ya existe otro producto')) {
        return Left(ValidationFailure(e.toString()));
      }
      if (e.toString().contains('no encontrado')) {
        return Left(ValidationFailure('Producto no encontrado'));
      }
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    try {
      await localDataSource.deleteProduct(id);
      return const Right(null);
    } catch (e) {
      if (e.toString().contains('no encontrado')) {
        return Left(ValidationFailure('Producto no encontrado'));
      }
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Product>>> searchProducts(String query) async {
    try {
      final products = await localDataSource.searchProducts(query);
      return Right(products);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProductsByCategory(String category) async {
    try {
      final products = await localDataSource.getProductsByCategory(category);
      return Right(products);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}