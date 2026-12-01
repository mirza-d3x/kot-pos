import 'package:kot_pos/core/config/pos_defaults.dart';
import 'package:kot_pos/core/money/money.dart';

extension MoneyDisplay on Money {
  String get withCurrency => '${PosDefaults.currency} ${format()}';
}
