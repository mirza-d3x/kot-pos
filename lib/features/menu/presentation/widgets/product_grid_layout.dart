import 'package:kot_pos/features/menu/presentation/widgets/product_tile.dart';
import 'package:material_ui/material_ui.dart';

const productGridPadding = EdgeInsets.fromLTRB(12, 4, 12, 12);

SliverGridDelegate productGridDelegate(BuildContext context) {
  return SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 220,
    mainAxisExtent: ProductTile.heightFor(context),
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
  );
}
