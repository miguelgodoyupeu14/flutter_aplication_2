import 'package:dartz/dartz.dart';
import 'package:flutter_application_2/src/core/error/failures.dart';

class ValueObjects {
  static Either<ValidationFailure, String> validateProductName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return const Left(ValidationFailure('El nombre del producto es requerido'));
    }
    
    if (name.trim().length < 3) {
      return const Left(ValidationFailure('El nombre debe tener al menos 3 caracteres'));
    }
    
    if (name.trim().length > 50) {
      return const Left(ValidationFailure('El nombre no puede exceder 50 caracteres'));
    }
    
    return Right(name.trim());
  }

  static Either<ValidationFailure, String> validateProductDescription(String? description) {
    if (description == null || description.trim().isEmpty) {
      return const Left(ValidationFailure('La descripción del producto es requerida'));
    }
    
    if (description.trim().length < 10) {
      return const Left(ValidationFailure('La descripción debe tener al menos 10 caracteres'));
    }
    
    if (description.trim().length > 200) {
      return const Left(ValidationFailure('La descripción no puede exceder 200 caracteres'));
    }
    
    return Right(description.trim());
  }

  static Either<ValidationFailure, double> validateProductPrice(String? priceStr) {
    if (priceStr == null || priceStr.trim().isEmpty) {
      return const Left(ValidationFailure('El precio del producto es requerido'));
    }
    
    final price = double.tryParse(priceStr.trim());
    
    if (price == null) {
      return const Left(ValidationFailure('Ingrese un precio válido'));
    }
    
    if (price <= 0) {
      return const Left(ValidationFailure('El precio debe ser mayor a 0'));
    }
    
    if (price > 999999.99) {
      return const Left(ValidationFailure('El precio no puede exceder 999,999.99'));
    }
    
    return Right(price);
  }

  static Either<ValidationFailure, int> validateProductStock(String? stockStr) {
    if (stockStr == null || stockStr.trim().isEmpty) {
      return const Left(ValidationFailure('El stock del producto es requerido'));
    }
    
    final stock = int.tryParse(stockStr.trim());
    
    if (stock == null) {
      return const Left(ValidationFailure('Ingrese un stock válido'));
    }
    
    if (stock < 0) {
      return const Left(ValidationFailure('El stock no puede ser negativo'));
    }
    
    if (stock > 9999) {
      return const Left(ValidationFailure('El stock no puede exceder 9999 unidades'));
    }
    
    return Right(stock);
  }

  static Either<ValidationFailure, String> validateProductCategory(String? category) {
    if (category == null || category.trim().isEmpty) {
      return const Left(ValidationFailure('La categoría del producto es requerida'));
    }
    
    final validCategories = [
      'Electrónicos',
      'Ropa',
      'Hogar',
      'Deportes',
      'Libros',
      'Juguetes',
      'Salud y Belleza',
      'Alimentos',
      'Otros'
    ];
    
    if (!validCategories.contains(category)) {
      return const Left(ValidationFailure('Seleccione una categoría válida'));
    }
    
    return Right(category);
  }
}