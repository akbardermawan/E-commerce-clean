import 'package:equatable/equatable.dart';
import 'package:frontend/features/product/domain/entities/product.dart';

abstract class AllProductState extends Equatable {
  const AllProductState();

  @override
  List<Object?> get props => [];
}

class AllProductEmpty extends AllProductState {}

class AllProductLoading extends AllProductState {}

class AllProductError extends AllProductState {
  final String message;
  const AllProductError(this.message);

  @override
  List<Object> get props => [message];
}

class AllProductLoaded extends AllProductState {
  final List<Product > products;
  const AllProductLoaded(this.products);

  @override
  List<Object> get props => [products];
}