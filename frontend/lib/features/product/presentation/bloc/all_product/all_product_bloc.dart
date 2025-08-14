import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/features/product/domain/usecases/use_get_all_product.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_event.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_state.dart';

class AllProductBloc extends Bloc<AllProductEvent, AllProductState> {
  //gunakan usecase untuk mendapatkan semua produk
  final UseGetAllProduct useGetAllProduct;
  AllProductBloc({required this.useGetAllProduct}) : super(AllProductEmpty()) {
    on<FetchAllProducts>((event, emit) async {
      emit(AllProductLoading());
      final result = await useGetAllProduct();
      result.fold(
        (failure) => emit(AllProductError(failure.message)),
        (products) => emit(AllProductLoaded(products)),
      );
    });
  }
}
