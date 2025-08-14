import 'package:frontend/features/product/data/models/product_model.dart';
import 'package:frontend/features/product/domain/dto/create_product_dto.dart';
import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:hive/hive.dart';

abstract class ProductLocalDatasource {
  Future<List<Product>> getProducts();
  Future<Product> getProductById(String id);
  Future<Product> createProduct(CreateProductDto product);
  Future<Product> updateProduct(Product product);
  Future<void> deleteProduct(String id);
}

class ProductLocalDatasourceImpl implements ProductLocalDatasource {
  final Box box;

  ProductLocalDatasourceImpl({required this.box});

  //Menyimpan produk baru ke dalam Hive
  @override
  Future<Product> createProduct(CreateProductDto product) {
    final productModel = ProductModel.fromDto(product);
    box.add(productModel);
    return Future.value(productModel); // Assuming ProductModel extends Product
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
  Future<List<Product>> getProducts() {
    final data = box.get('products', defaultValue: []);
    if (data is List<Product>) {
      return Future.value(data);
    } else {
      return Future.error('No products found');
    }
  }

  @override
  Future<Product> updateProduct(Product product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }
}
