import 'package:frontend/features/product/domain/entities/product.dart';
import 'package:hive/hive.dart';

class ProductAdapter extends TypeAdapter<Product> {
  @override
  final int typeId = 0; // Pastikan unik di seluruh app

  @override
  Product read(BinaryReader reader) {
    return Product(
      id: reader.readString(),
      createdAt: reader.readString(),
      name: reader.readString(),
      image: reader.readString(),
      brand: reader.readString(),
      quantity: reader.read(), // num
      description: reader.readString(),
      price: reader.read(), // num
      countInStock: reader.read(), // num
      rating: reader.readString(),
      numReviews: reader.read(), // num
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.createdAt);
    writer.writeString(obj.name);
    writer.writeString(obj.image);
    writer.writeString(obj.brand);
    writer.write(obj.quantity);
    writer.writeString(obj.description);
    writer.write(obj.price);
    writer.write(obj.countInStock);
    writer.writeString(obj.rating);
    writer.write(obj.numReviews);
  }
}
