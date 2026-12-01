import 'dart:async';

import 'package:flutter/services.dart';
import 'package:kot_pos/app/app.dart';
import 'package:kot_pos/core/config/app_config.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/core/di/service_locator.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:material_ui/material_ui.dart';

const _decodedImageCacheBytes = 60 * 1024 * 1024;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  PaintingBinding.instance.imageCache.maximumSizeBytes =
      _decodedImageCacheBytes;
  configureDependencies(AppConfig.fromFlavor(appFlavor));
  unawaited(locator<AppDatabase>().customSelect('SELECT 1').get());
  await locator<SessionManager>().restore();
  runApp(const KotPosApp());
}
