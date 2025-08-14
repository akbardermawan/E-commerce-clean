import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:frontend/core/routes/router.dart';
import 'package:frontend/features/product/presentation/bloc/all_product/all_product_bloc.dart';

import 'package:frontend/injection.dart';
import 'package:frontend/observer.dart';

//Hive.initFlutter()
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  // Initialize hive flutter
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  //Injection Depedenti
  await init();

  //Inisialisasi Observer
  Bloc.observer = AppObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => appInjection<AllProductBloc>())],
      child: MaterialApp.router(
        routerConfig: AppRouter().router,
        title: 'E-Commerce App',
        theme: ThemeData(primarySwatch: Colors.blue),
      ),
    );
  }
}
