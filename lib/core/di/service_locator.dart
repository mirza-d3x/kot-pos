import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:kot_pos/core/config/app_config.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/core/network/dio_factory.dart';
import 'package:kot_pos/core/session/secure_token_storage.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/core/session/token_storage.dart';
import 'package:kot_pos/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:kot_pos/features/auth/domain/repositories/auth_repository.dart';
import 'package:kot_pos/features/cart/data/repositories/cart_repository_impl.dart';
import 'package:kot_pos/features/cart/domain/repositories/cart_repository.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:kot_pos/features/menu/data/repositories/menu_repository_impl.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';
import 'package:kot_pos/features/order/data/repositories/order_repository_impl.dart';
import 'package:kot_pos/features/order/domain/repositories/order_repository.dart';
import 'package:kot_pos/features/order/domain/usecases/submit_order.dart';
import 'package:kot_pos/features/printing/data/datasources/drift_printer_settings_store.dart';
import 'package:kot_pos/features/printing/data/datasources/printer_channel.dart';
import 'package:kot_pos/features/printing/data/repositories/printer_repository_impl.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';
import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';
import 'package:permission_handler/permission_handler.dart';

final locator = GetIt.instance;

void configureDependencies(AppConfig config) {
  locator
    ..registerLazySingleton<TokenStorage>(
      () => const SecureTokenStorage(FlutterSecureStorage()),
    )
    ..registerLazySingleton(() => SessionManager(locator()))
    ..registerLazySingleton(() => createDio(config, locator()))
    ..registerLazySingleton(AppDatabase.open)
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(locator(), locator()),
    )
    ..registerLazySingleton<MenuRepository>(
      () => MenuRepositoryImpl(
        MenuRemoteDataSource(locator()),
        MenuLocalDataSource(locator()),
      ),
    )
    ..registerLazySingleton<CartRepository>(() => CartRepositoryImpl(locator()))
    ..registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(locator()),
    )
    ..registerLazySingleton<PrinterRepository>(
      () => PrinterRepositoryImpl(
        const PrinterChannel(),
        DriftPrinterSettingsStore(locator()),
        requestBluetoothAccess: () async {
          final status = await Permission.bluetoothConnect.request();
          return status.isGranted;
        },
      ),
    )
    ..registerLazySingleton(() => SubmitOrder(locator()))
    ..registerLazySingleton(() => PrintKot(locator()));

  locator<SessionManager>().endings.listen(
    (_) => unawaited(locator<MenuRepository>().forget()),
  );
}
