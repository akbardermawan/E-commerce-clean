import 'package:frontend/features/product/domain/dto/create_product_dto.dart';
import 'package:frontend/features/product/domain/entities/product.dart';

/// ProductModel is a Hive type that represents a product in the local database

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.createdAt,
    required super.name,
    required super.image,
    required super.brand,
    required super.quantity,
    required super.description,
    required super.price,
    required super.countInStock,
    required super.rating,
    required super.numReviews,
  });

  // Converts a ProductModel instance to a Product entity
  // mengubah JSON menjadi Product
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      createdAt: json['createdAt'] as String,
      name: json['name'] as String,
      image: json['image'] as String,
      brand: json['brand'] as String,
      quantity: json['quantity'] as num,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      countInStock: json['countInStock'] as num,
      rating: (json['rating'] as num).toString(),
      numReviews: json['numReviews'] as num,
    );
  }
  // Converts json list to a list product model
  // mengubah JSON menjadi List<ProductModel>
  static List<ProductModel> fromJsonList(List<dynamic> jsonList) {
    if (jsonList.isEmpty) {
      return [];
    }
    return jsonList.map((json) {
      return ProductModel.fromJson(json as Map<String, dynamic>);
    }).toList();
  }

  /// Factory untuk membuat ProductModel dari CreateProductDto
  factory ProductModel.fromDto(CreateProductDto dto) {
    return ProductModel(
      id: DateTime.now().millisecondsSinceEpoch
          .toString(), // sementara id unik lokal
      name: dto.name,
      image: dto.image,
      brand: dto.brand,
      quantity: dto.quantity,
      description: dto.description,
      price: dto.price.toDouble(),
      countInStock: dto.countInStock,
      rating: dto.rating,
      numReviews: dto.numReviews,
      createdAt: DateTime.now().toIso8601String(), // set waktu saat ini
    );
  }

  // Converts a Product entity to a ProductModel instance
  // mengubah Product menjadi JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt,
      'name': name,
      'image': image,
      'brand': brand,
      'quantity': quantity,
      'description': description,
      'price': price.toDouble(),
      'countInStock': countInStock,
      'rating': rating,
      'numReviews': numReviews,
    };
  }

  // Kode yang kamu tulis itu adalah implementasi operator equality (==) dan hashCode di Dart, biasanya digunakan ketika kamu ingin membandingkan dua objek berdasarkan isi/properti, bukan hanya berdasarkan referensi memori.
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProductModel &&
            runtimeType == other.runtimeType &&
            id == other.id &&
            name == other.name &&
            createdAt == other.createdAt &&
            image == other.image &&
            brand == other.brand &&
            quantity == other.quantity &&
            description == other.description &&
            price == other.price &&
            countInStock == other.countInStock &&
            rating == other.rating &&
            numReviews == other.numReviews;
  }

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      createdAt.hashCode ^
      image.hashCode ^
      brand.hashCode ^
      quantity.hashCode ^
      description.hashCode ^
      price.hashCode ^
      countInStock.hashCode ^
      rating.hashCode ^
      numReviews.hashCode;
}
