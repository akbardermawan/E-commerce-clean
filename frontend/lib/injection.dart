import 'package:frontend/features/product/data/adapters/product_adapter.dart';
import 'package:frontend/features/product/data/adapters/product_model_adapter.dart';
import 'package:frontend/features/product/data/datasources/product_local_datasource.dart';
import 'package:frontend/features/product/data/datasources/product_remote_datasource.dart';
import 'package:frontend/features/product/data/repositories/product_repository_impl.dart';
import 'package:frontend/features/product/domain/repositories/product_repository.dart';
import 'package:frontend/features/product/domain/usecases/use_create_product.dart';
import 'package:frontend/features/product/domain/usecases/use_get_all_product.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_bloc.dart';
//GetIt
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';

//http.Client
import 'package:http/http.dart' as http;

var appInjection = GetIt.instance;

Future<void> init() async {
  //Genareal Dependency

  //Adapter
  //Product
  Hive.registerAdapter(ProductAdapter());
  Hive.registerAdapter(ProductModelAdapter());

  //Openbox
  var box = await Hive.openBox("box");
  appInjection.registerSingleton<Box>(box);

  //HTTP
  //Product
  appInjection.registerSingleton<http.Client>(http.Client());

  //DATASOURCE
  //Product
  appInjection.registerLazySingleton<ProductLocalDatasource>(
    () => ProductLocalDatasourceImpl(box: appInjection()),
  );
  appInjection.registerLazySingleton<ProductRemoteDatasource>(
    () => ProductRemoteDatasourceImpl(client: appInjection()),
  );

  //REPOSITORY
  //Product
  appInjection.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      productLocalDatasource: appInjection(),
      productRemoteDatasource: appInjection(),
      box: box,
    ),
  );

  //USECASE
  //Product
  appInjection.registerLazySingleton(() => UseGetAllProduct(appInjection()));
  appInjection.registerLazySingleton(() => UseCreateProduct(appInjection()));

  //BLOC
  //Product
  //all_product_bloc.dart
  appInjection.registerFactory(
    () => AllProductBloc(useGetAllProduct: appInjection()),
  );
}
