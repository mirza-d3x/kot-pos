import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kot_pos/app/router/app_routes.dart';
import 'package:kot_pos/app/router/stream_listenable.dart';
import 'package:kot_pos/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:kot_pos/features/auth/presentation/pages/login_page.dart';
import 'package:kot_pos/features/cart/presentation/pages/cart_page.dart';
import 'package:kot_pos/features/menu/presentation/cubit/categories_cubit.dart';
import 'package:kot_pos/features/menu/presentation/pages/categories_page.dart';
import 'package:kot_pos/features/menu/presentation/pages/products_page.dart';
import 'package:kot_pos/features/order/presentation/widgets/order_result_listener.dart';
import 'package:kot_pos/features/printing/presentation/cubit/printer_cubit.dart';
import 'package:kot_pos/features/printing/presentation/pages/printer_settings_page.dart';

GoRouter createRouter(AuthCubit auth, StreamListenable authChanges) {
  return GoRouter(
    refreshListenable: authChanges,
    redirect: (context, state) {
      final isAtLogin = state.matchedLocation == AppRoutes.login;
      if (auth.state is! AuthSignedIn) {
        return isAtLogin ? null : AppRoutes.login;
      }
      return isAtLogin ? AppRoutes.categories : null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),
      ShellRoute(
        builder: (context, state, child) => BlocProvider(
          create: (context) => CategoriesCubit(context.read())..load(),
          child: OrderResultListener(child: child),
        ),
        routes: [
          GoRoute(
            path: AppRoutes.categories,
            builder: (context, state) => const CategoriesPage(),
            routes: [
              GoRoute(
                path: AppRoutes.products.substring(1),
                builder: (context, state) => const ProductsPage(),
              ),
              GoRoute(
                path: AppRoutes.cart.substring(1),
                builder: (context, state) => const CartPage(),
              ),
              GoRoute(
                path: AppRoutes.printer.substring(1),
                builder: (context, state) => BlocProvider(
                  create: (context) => PrinterCubit(context.read())..load(),
                  child: const PrinterSettingsPage(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
