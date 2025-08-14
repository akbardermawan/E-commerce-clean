import 'package:frontend/features/product/presentation/pages/all_product_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  GoRouter get router => GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: AllProductPage()),
      ),
    ],
  );
}
