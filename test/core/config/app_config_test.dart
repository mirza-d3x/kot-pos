import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/config/app_config.dart';

void main() {
  test('selects the configuration that matches the Android flavor', () {
    expect(AppConfig.fromFlavor('staging').flavor, Flavor.staging);
    expect(AppConfig.fromFlavor('prod').flavor, Flavor.prod);
  });

  test('uses dev when no flavor is given', () {
    expect(AppConfig.fromFlavor(null).flavor, Flavor.dev);
  });

  test('never logs network traffic in production', () {
    expect(AppConfig.fromFlavor('prod').logNetwork, isFalse);
    expect(AppConfig.fromFlavor('dev').logNetwork, isTrue);
  });
}
