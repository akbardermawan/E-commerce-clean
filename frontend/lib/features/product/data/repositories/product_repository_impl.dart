import 'package:dartz/dartz.dart';
import 'package:frontend/core/error/failure.dart';
import 'package:frontend/features/product/data/datasources/product_local_datasource.dart';
import 'package:frontend/features/product/data/datasources/product_remote_datasource.dart';
import 'package:frontend/features/product/data/models/product_model.dart';
import 'package:frontend/features/product/domain/dto/create_product_dto.dart';
import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:frontend/features/product/domain/repositories/product_repository.dart';
import 'package:hive/hive.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDatasource productLocalDatasource;
  final ProductRemoteDatasource productRemoteDatasource;
  final Box box;

  ProductRepositoryImpl({
    required this.productLocalDatasource,
    required this.productRemoteDatasource,
    required this.box,
  });

  @override
  Future<Either<Failure, Product>> createProduct(
    CreateProductDto product,
  ) async {
    try {
      Product createdProduct;

      try {
        // 🌐 Coba simpan ke remote API
        print('🌐 Mencoba simpan product ke remote API...');
        createdProduct = await productRemoteDatasource.createProduct(product);

        // Simpan juga ke local storage
        await productLocalDatasource.createProduct(product);

        print('✅ Product berhasil disimpan ke remote dan lokal.');
      } catch (e) {
        // ⚠️ Kalau gagal remote, simpan ke lokal saja
        print('⚠️ Gagal simpan ke remote, menyimpan ke lokal...');
        final localProduct = ProductModel.fromDto(product);
        await productLocalDatasource.createProduct(product);
        createdProduct = localProduct;
      }

      return Right(createdProduct);
    } catch (e) {
      return Left(Failure(message: 'Failed to create product', code: 500));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) {
    // TODO: implement deleteProduct
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Product>> getProductById(String id) {
    // TODO: implement getProductById
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    try {
      List<Product> products;
      print('✅ Product');
      try {
        // Coba ambil dari remote API
        print('🌐 Mencoba fetch data dari remote API...');
        products = await productRemoteDatasource.getProducts();
        print('🌐 sudah dapat data dari remote API...');
        // Simpan ke local datasource
        for (var product in products) {
          final dto = CreateProductDto(
            name: product.name,
            description: product.description,
            image: product.image,
            brand: product.brand,
            quantity: product.quantity,
            price: product.price.toDouble(),
            countInStock: product.countInStock,
            rating: product.rating,
            numReviews: product.numReviews,
          );
          await productLocalDatasource.createProduct(dto);
        }

        print('✅ Data berhasil diambil dari API dan disimpan ke lokal.');
      } catch (e) {
        // Kalau gagal remote, ambil dari lokal
        print('⚠️ Gagal fetch API, ambil data dari lokal...');
        products = await productLocalDatasource.getProducts();
      }

      return Right(products);
    } catch (e) {
      return Left(Failure(message: 'Failed to fetch products', code: 500));
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct(Product product) {
    // TODO: implement updateProduct
    throw UnimplementedError();
  }
}
