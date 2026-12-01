import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';

class OptimizedImage extends StatelessWidget {
  const OptimizedImage({required this.url, required this.fallback, super.key});

  static final _cache = CacheManager(
    Config(
      'product_images',
      stalePeriod: const Duration(days: 7),
      maxNrOfCacheObjects: 300,
    ),
  );

  final String? url;
  final Widget fallback;

  @override
  Widget build(BuildContext context) {
    final address = url;
    if (address == null) return fallback;

    return LayoutBuilder(
      builder: (context, constraints) {
        final pixelRatio = MediaQuery.devicePixelRatioOf(context);

        return CachedNetworkImage(
          imageUrl: address,
          cacheManager: _cache,
          memCacheWidth: (constraints.maxWidth * pixelRatio).round(),
          fit: BoxFit.cover,
          fadeInDuration: const Duration(milliseconds: 150),
          placeholder: (context, url) => fallback,
          errorWidget: (context, url, error) => fallback,
        );
      },
    );
  }
}
