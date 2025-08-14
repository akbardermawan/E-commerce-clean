import 'package:dartz/dartz.dart';
import 'package:frontend/core/error/failure.dart';
import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:frontend/features/product/domain/repositories/product_repository.dart';

class UseGetAllProduct {
  final ProductRepository productRepository;

  UseGetAllProduct(this.productRepository);

  Future<Either<Failure, List<Product>>> call() async {
    return await productRepository.getProducts();
  }
}
