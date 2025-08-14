import 'dart:convert';

import 'package:frontend/core/error/exception.dart';
import 'package:frontend/features/product/data/models/product_model.dart';
import 'package:frontend/features/product/domain/dto/create_product_dto.dart';
import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:http/http.dart' as http;

abstract class ProductRemoteDatasource {
  Future<List<Product>> getProducts();
  Future<Product> getProductById(String id);
  Future<Product> createProduct(CreateProductDto product);
  Future<Product> updateProduct(Product product);
  Future<void> deleteProduct(String id);
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  final http.Client client;

  // Constructor to initialize the HTTP client
  ProductRemoteDatasourceImpl({required this.client});

  @override
  Future<Product> createProduct(CreateProductDto product) async {
    try {
      final uri = Uri.parse('http://192.168.1.2:8080/api/product');
      final response = await client.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(product.toJson()),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return ProductModel.fromJson(
          data,
        ); // pastikan ProductModel extends Product
      } else {
        throw ServerException(message: 'Failed to create product');
      }
    } catch (e) {
      throw Exception('Failed to create product');
    }
  }

  @override
  Future<void> deleteProduct(String id) {
    // TODO: implement deleteProduct
    throw UnimplementedError();
  }

  @override
  Future<Product> getProductById(String id) {
    // TODO: implement getProductById
    throw UnimplementedError();
  }

  @override
  Future<List<Product>> getProducts() async {
    try {
      final uri = Uri.parse("http://192.168.1.2:8080/api/product");
      final response = await client.get(uri);
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);

        print("✅ Fetch success. Total items: ${jsonList.length}");

        return jsonList
            .map<Product>(
              (json) => ProductModel.fromJson(json as Map<String, dynamic>),
            )
            .toList();
      } else if (response.statusCode == 404) {
        throw EmptyException(message: 'No products found');
      } else {
        throw ServerException(message: 'Server error occurred');
      }
    } on EmptyException {
      rethrow;
    } on ServerException {
      rethrow;
    } catch (e) {
      throw Exception('Failed to fetch products');
    }
  }

  @override
  Future<Product> updateProduct(Product product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }
}
