import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/widgets/default_image.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final kind in DefaultImageKind.values) {
    testWidgets('shows the ${kind.name} image decoded at its display size', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: 200,
              height: 100,
              child: DefaultImage(kind, colorCode: 'red'),
            ),
          ),
        ),
      );

      final image = tester.widget<Image>(find.byType(Image)).image;
      final resized = image as ResizeImage;
      expect((resized.imageProvider as AssetImage).assetName, kind.asset);
      expect(resized.height, lessThanOrEqualTo(200));
    });

    test('ships the ${kind.name} image with the app', () async {
      TestWidgetsFlutterBinding.ensureInitialized();

      final bytes = await rootBundle.load(kind.asset);

      expect(bytes.lengthInBytes, greaterThan(0));
    });
  }
}
