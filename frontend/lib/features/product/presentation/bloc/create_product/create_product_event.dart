import 'package:equatable/equatable.dart';
import 'package:frontend/features/product/domain/dto/create_product_dto.dart';

/// Event dasar untuk create product
abstract class CreateProductEvent extends Equatable {
  const CreateProductEvent();

  @override
  List<Object?> get props => [];
}

/// Event yang dikirim saat user ingin membuat produk baru
class CreateProductRequested extends CreateProductEvent {
  final CreateProductDto product;

  const CreateProductRequested(this.product);

  @override
  List<Object?> get props => [product];
}
