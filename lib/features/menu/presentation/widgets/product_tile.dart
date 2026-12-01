import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/core/widgets/default_image.dart';
import 'package:kot_pos/core/widgets/money_display.dart';
import 'package:kot_pos/core/widgets/optimized_image.dart';
import 'package:kot_pos/features/cart/domain/entities/cart.dart';
import 'package:kot_pos/features/cart/domain/entities/cart_line.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/cart/presentation/widgets/line_editor_sheet.dart';
import 'package:kot_pos/features/menu/domain/entities/product.dart';
import 'package:kot_pos/features/menu/presentation/widgets/product_tile_footer.dart';
import 'package:material_ui/material_ui.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({required this.product, super.key});

  static const _imageHeight = 112.0;
  static const _textHeight = 44.0;
  static const _spacingHeight = 20.0;

  final Product product;

  static double heightFor(BuildContext context) {
    return _imageHeight +
        _spacingHeight +
        ProductTileFooter.height +
        MediaQuery.textScalerOf(context).scale(_textHeight);
  }

  CartLine? _lineInCart(CartCubit cart) {
    return cart.state.lines
        .where((line) => line.productId == product.id)
        .firstOrNull;
  }

  CartLine get _newLine {
    return CartLine(
      productId: product.id,
      name: product.name,
      price: product.price,
      vatId: product.vatId,
      vatPercent: product.vatPercent,
      quantity: 1,
    );
  }

  Money _priceToShow(Cart cart) {
    final line = cart.lines
        .where((line) => line.productId == product.id)
        .firstOrNull;
    return line?.price ?? product.price;
  }

  Future<void> _addOne(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final existing = _lineInCart(cart);
    if (existing == null && product.needsPrice) {
      return _edit(context);
    }

    unawaited(HapticFeedback.selectionClick());
    await cart.add(existing?.copyWith(quantity: 1) ?? _newLine);
  }

  Future<void> _edit(BuildContext context) async {
    final cart = context.read<CartCubit>();
    final existing = _lineInCart(cart);
    final edited = await showLineEditor(
      context,
      line: existing ?? _newLine,
      actionLabel: existing == null ? 'Add to cart' : 'Update cart',
    );
    if (edited == null) return;

    await (existing == null ? cart.add(edited) : cart.replace(edited));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: product.isLocked ? null : () => _addOne(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  OptimizedImage(
                    url: product.imageUrl,
                    fallback: DefaultImage(
                      DefaultImageKind.product,
                      colorCode: product.colorCode,
                    ),
                  ),
                  if (!product.isLocked)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: theme.colorScheme.surfaceContainer,
                        ),
                        tooltip: 'Change price',
                        onPressed: () => _edit(context),
                        icon: const Icon(Icons.edit_outlined, size: 20),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall,
                  ),
                  BlocSelector<CartCubit, Cart, Money>(
                    selector: _priceToShow,
                    builder: (context, price) => Text(
                      price.isZero ? 'Set price' : price.withCurrency,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: ProductTileFooter(
                product: product,
                onAdd: () => _addOne(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
