import 'package:equatable/equatable.dart';

abstract class AllProductEvent extends Equatable {
  const AllProductEvent();

  @override
  List<Object?> get props => [];
}

class FetchAllProducts extends AllProductEvent {
  const FetchAllProducts();
}
