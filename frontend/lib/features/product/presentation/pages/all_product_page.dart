import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_bloc.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_event.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_state.dart';
import 'package:frontend/injection.dart';

class AllProductPage extends StatelessWidget {
  const AllProductPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          appInjection<AllProductBloc>()..add(const FetchAllProducts()),
      child: Scaffold(
        appBar: AppBar(title: const Text('All Products')),
        body: BlocBuilder<AllProductBloc, AllProductState>(
          builder: (context, state) {
            if (state is AllProductLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AllProductLoaded) {
              return ListView.builder(
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  final product = state.products[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Gambar
                          if (product.image.isNotEmpty)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                product.image,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      Icons.image_not_supported,
                                      size: 50,
                                    ),
                              ),
                            ),
                          const SizedBox(height: 8),

                          // Nama produk
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          // Brand
                          Text("Brand: ${product.brand}"),

                          // Harga
                          Text("Harga: \$${product.price}"),

                          // Quantity & stock
                          Text("Quantity: ${product.quantity}"),
                          Text("Stok: ${product.countInStock}"),

                          // Rating & Reviews
                          Text("Rating: ${product.rating}"),
                          Text("Reviews: ${product.numReviews}"),

                          // Deskripsi
                          const SizedBox(height: 6),
                          Text(
                            product.description,
                            style: const TextStyle(color: Colors.grey),
                          ),

                          // Tanggal dibuat
                          const SizedBox(height: 6),
                          Text(
                            "Dibuat: ${product.createdAt}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.blueGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is AllProductError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text('No products found'));
          },
        ),
      ),
    );
  }
}
