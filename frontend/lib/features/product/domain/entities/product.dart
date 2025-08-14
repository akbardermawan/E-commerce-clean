import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String createdAt;
  final String name;
  final String image;
  final String brand;
  final num quantity;
  final String description;
  final num price;
  final num countInStock;
  final String rating;
  final num numReviews;

  const Product({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.image,
    required this.brand,
    required this.quantity,
    required this.description,
    required this.price,
    required this.countInStock,
    required this.rating,
    required this.numReviews,
  });

  @override
  List<Object> get props => [
    id,
    createdAt,
    name,
    image,
    brand,
    quantity,
    description,
    price,
    countInStock,
    rating,
    numReviews,
  ];
}
