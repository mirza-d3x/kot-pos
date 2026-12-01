import 'dart:math';

import 'package:kot_pos/core/widgets/color_code.dart';
import 'package:material_ui/material_ui.dart';

enum DefaultImageKind {
  product('assets/images/default_product.webp'),
  category('assets/images/default_category.webp');

  const DefaultImageKind(this.asset);

  final String asset;
}

class DefaultImage extends StatelessWidget {
  const DefaultImage(this.kind, {required this.colorCode, super.key});

  static const _tintStrength = 0.06;
  static const _paddingShare = 0.1;

  final DefaultImageKind kind;
  final String colorCode;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final accent = parseColorCode(colorCode) ?? colors.primary;
    final base = switch (kind) {
      DefaultImageKind.product => colors.surfaceContainerHighest,
      DefaultImageKind.category => colors.primaryContainer,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.biggest.shortestSide;
        final padding = shortestSide * _paddingShare;
        final decodedHeight =
            (shortestSide - padding * 2) *
            MediaQuery.devicePixelRatioOf(context);

        return ColoredBox(
          color: Color.alphaBlend(
            accent.withValues(alpha: _tintStrength),
            base,
          ),
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Image.asset(
              kind.asset,
              cacheHeight: max(1, decodedHeight.round()),
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
          ),
        );
      },
    );
  }
}
