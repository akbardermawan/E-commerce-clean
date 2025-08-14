class CreateProductDto {
  final String name;
  final String image;
  final String brand;
  final num quantity;
  final String description;
  final double price;
  final num countInStock;
  final String rating;
  final num numReviews;

  CreateProductDto({
    required this.name,
    required this.description,
    required this.image,
    required this.brand,
    required this.quantity,
    required this.price,
    required this.countInStock,
    required this.rating,
    required this.numReviews,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'brand': brand,
      'quantity': quantity,
      'countInStock': countInStock,
      'rating': rating,
      'numReviews': numReviews,
    };
  }
}
