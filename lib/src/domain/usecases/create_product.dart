import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application_2/src/core/error/failures.dart';
import 'package:flutter_application_2/src/core/usecase/usecase.dart';
import 'package:flutter_application_2/src/domain/entities/product.dart';
import 'package:flutter_application_2/src/domain/repositories/product_repository.dart';

class CreateProduct implements UseCase<Product, CreateProductParams> {
  final ProductRepository repository;

  CreateProduct(this.repository);

  @override
  Future<Either<Failure, Product>> call(CreateProductParams params) async {
    return await repository.createProduct(params.product);
  }
}

class CreateProductParams extends Equatable {
  final Product product;

  const CreateProductParams({required this.product});

  @override
  List<Object> get props => [product];
}