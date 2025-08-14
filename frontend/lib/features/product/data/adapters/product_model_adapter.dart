import 'package:frontend/features/product/data/models/product_model.dart';
import 'package:hive/hive.dart';

class ProductModelAdapter extends TypeAdapter<ProductModel> {
  @override
  final int typeId = 1; // Pastikan unik di seluruh Hive adapter

  @override
  ProductModel read(BinaryReader reader) {
    return ProductModel(
      id: reader.readString(),
      createdAt: reader.readString(),
      name: reader.readString(),
      image: reader.readString(),
      brand: reader.readString(),
      quantity: reader.read(), // num
      description: reader.readString(),
      price: reader.read(), // num (bisa int/double)
      countInStock: reader.read(), // num
      rating: reader.readString(),
      numReviews: reader.read(), // num
    );
  }

  @override
  void write(BinaryWriter writer, ProductModel obj) {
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
