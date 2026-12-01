import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/app/router/app_router.dart';
import 'package:kot_pos/app/router/stream_listenable.dart';
import 'package:kot_pos/app/theme/app_theme.dart';
import 'package:kot_pos/core/di/service_locator.dart';
import 'package:kot_pos/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';
import 'package:kot_pos/features/order/presentation/cubit/order_cubit.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';
import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';
import 'package:material_ui/material_ui.dart';

class KotPosApp extends StatefulWidget {
  const KotPosApp({super.key});

  @override
  State<KotPosApp> createState() => _KotPosAppState();
}

class _KotPosAppState extends State<KotPosApp> {
  late final _auth = AuthCubit(locator(), locator());
  late final _authChanges = StreamListenable(_auth.stream);
  late final _router = createRouter(_auth, _authChanges);

  @override
  void dispose() {
    _router.dispose();
    _authChanges.dispose();
    _auth.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<MenuRepository>.value(value: locator()),
        RepositoryProvider<PrinterRepository>.value(value: locator()),
        RepositoryProvider<PrintKot>.value(value: locator()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: _auth),
          BlocProvider(
            lazy: false,
            create: (_) => CartCubit(locator())..restore(),
          ),
          BlocProvider(create: (_) => OrderCubit(locator())),
        ],
        child: MaterialApp.router(
          title: 'KOT POS',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.warmLight,
          routerConfig: _router,
        ),
      ),
    );
  }
}
