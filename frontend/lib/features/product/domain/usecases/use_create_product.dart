import 'package:dartz/dartz.dart';
import 'package:frontend/core/error/failure.dart';
import 'package:frontend/features/product/domain/dto/create_product_dto.dart';
import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:frontend/features/product/domain/repositories/product_repository.dart';

class UseCreateProduct {
  final ProductRepository repository;

  UseCreateProduct(this.repository);

  Future<Either<Failure, Product>> call(CreateProductDto productDto) {
    return repository.createProduct(productDto);
  }
}
