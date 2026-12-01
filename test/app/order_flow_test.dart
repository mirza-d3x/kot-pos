import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/app/app.dart';
import 'package:kot_pos/core/di/service_locator.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/session/session_manager.dart';
import 'package:kot_pos/core/widgets/default_image.dart';
import 'package:kot_pos/features/auth/domain/repositories/auth_repository.dart';
import 'package:kot_pos/features/cart/domain/repositories/cart_repository.dart';
import 'package:kot_pos/features/menu/domain/repositories/menu_repository.dart';
import 'package:kot_pos/features/order/domain/entities/order_receipt.dart';
import 'package:kot_pos/features/order/domain/usecases/submit_order.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_device.dart';
import 'package:kot_pos/features/printing/domain/entities/printer_settings.dart';
import 'package:kot_pos/features/printing/domain/repositories/printer_repository.dart';
import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fake_auth_repository.dart';
import '../helpers/fake_menu_repository.dart';
import '../helpers/fake_order_repository.dart';
import '../helpers/fake_printer_repository.dart';
import '../helpers/in_memory_cart_repository.dart';
import '../helpers/in_memory_token_storage.dart';
import '../helpers/products.dart';

void main() {
  late InMemoryCartRepository cart;
  late FakeOrderRepository orders;
  late FakePrinterRepository printers;

  Future<void> startApp(
    WidgetTester tester, {
    Size screen = const Size(400, 800),
    Result<OrderReceipt> orderResult = const Success(
      OrderReceipt(message: 'KOT saved', reference: '42'),
    ),
    FakeMenuRepository? menu,
    FakePrinterRepository? printer,
  }) async {
    tester.view
      ..physicalSize = screen
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final session = SessionManager(InMemoryTokenStorage());
    printers = printer ?? FakePrinterRepository();
    cart = InMemoryCartRepository();
    orders = FakeOrderRepository(orderResult);
    locator
      ..registerSingleton<SessionManager>(session)
      ..registerSingleton<AuthRepository>(FakeAuthRepository(session))
      ..registerSingleton<MenuRepository>(menu ?? FakeMenuRepository())
      ..registerSingleton<CartRepository>(cart)
      ..registerSingleton<SubmitOrder>(SubmitOrder(orders))
      ..registerSingleton<PrinterRepository>(printers)
      ..registerSingleton<PrintKot>(PrintKot(printers));

    await tester.pumpWidget(const KotPosApp());
    await tester.pumpAndSettle();
  }

  Future<void> signIn(WidgetTester tester) async {
    await tester.enterText(find.byType(TextFormField).first, 'secret');
    await tester.ensureVisible(find.text('Sign in'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
  }

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> openProducts(WidgetTester tester) async {
    await signIn(tester);
    await tester.ensureVisible(find.text('General'));
    await tapAndSettle(tester, find.text('General'));
  }

  Finder inSheet(Finder finder) {
    return find.descendant(of: find.byType(BottomSheet), matching: finder);
  }

  Future<void> openCart(WidgetTester tester) {
    return tapAndSettle(tester, find.text('View cart'));
  }

  tearDown(locator.reset);

  testWidgets('asks for a password before signing in', (tester) async {
    await startApp(tester);

    await tapAndSettle(tester, find.text('Sign in'));

    expect(find.text('Enter your password'), findsOneWidget);
  });

  testWidgets('takes an order from sign in to the print dialog', (
    tester,
  ) async {
    await startApp(tester);
    await openProducts(tester);

    await tapAndSettle(tester, find.text('Tea'));
    await tapAndSettle(tester, find.byTooltip('Change price'));
    await tapAndSettle(tester, inSheet(find.byIcon(Icons.add)));
    await tester.enterText(inSheet(find.byType(TextFormField)), '2');
    await tester.pumpAndSettle();
    await tapAndSettle(tester, find.textContaining('Update cart'));
    await openCart(tester);

    expect(find.text('BHD 4.000'), findsOneWidget);
    expect(find.text('BHD 0.400'), findsOneWidget);
    expect(find.text('BHD 4.400'), findsNWidgets(2));

    await tapAndSettle(tester, find.text('Send to kitchen'));

    expect(find.text('Order accepted'), findsOneWidget);
    expect(find.text('KOT saved'), findsOneWidget);

    final printed = <String?>[];
    final originalPrint = debugPrint;
    debugPrint = (message, {wrapWidth}) => printed.add(message);
    try {
      await tapAndSettle(tester, find.text('OK'));
    } finally {
      debugPrint = originalPrint;
    }

    expect(printed.single, contains('KITCHEN ORDER'));
    expect(printed.single, contains('  2 Tea'));
    expect(
      find.text('No printer connected. Ticket written to the log.'),
      findsOneWidget,
    );
    expect(find.byType(AlertDialog), findsNothing);

    await tapAndSettle(tester, find.text('View ticket'));

    expect(find.text('No printer connected'), findsOneWidget);
    expect(find.textContaining('  2 Tea'), findsOneWidget);

    await tapAndSettle(tester, find.text('Close'));

    expect(find.text('Categories'), findsOneWidget);
    expect(cart.saved.isEmpty, isTrue);
    expect(orders.submissions, 1);
  });

  testWidgets('lists categories first, then the tapped products', (
    tester,
  ) async {
    await startApp(tester);
    await signIn(tester);

    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Juice'), findsOneWidget);
    expect(find.text('Tea'), findsNothing);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DefaultImage && widget.kind == DefaultImageKind.category,
      ),
      findsNWidgets(2),
    );

    await tapAndSettle(tester, find.text('Juice'));

    expect(find.widgetWithText(AppBar, 'Juice'), findsOneWidget);
    expect(find.text('Tea'), findsOneWidget);
  });

  testWidgets('explains a printer that fails to print', (tester) async {
    await startApp(
      tester,
      printer: FakePrinterRepository(
        settings: const PrinterSettings(
          device: PrinterDevice(id: 'A', name: 'Kitchen'),
        ),
        printResult: const Failed(PrinterFailure('Turn on Bluetooth.')),
      ),
    );
    await openProducts(tester);
    await tapAndSettle(tester, find.text('Tea'));
    await openCart(tester);
    await tapAndSettle(tester, find.text('Send to kitchen'));

    await tapAndSettle(tester, find.text('OK'));

    expect(find.text('Printing failed'), findsOneWidget);
    expect(find.text('Turn on Bluetooth.'), findsOneWidget);
  });

  testWidgets('prints the ticket without waiting for any tap', (tester) async {
    await startApp(tester);
    printers.settings = const PrinterSettings(
      device: PrinterDevice(id: 'A', name: 'Kitchen'),
    );
    await openProducts(tester);
    await tapAndSettle(tester, find.text('Tea'));
    await openCart(tester);

    await tapAndSettle(tester, find.text('Send to kitchen'));

    expect(find.text('Order accepted'), findsOneWidget);
    expect(printers.printedRows, hasLength(1));

    await tapAndSettle(tester, find.text('OK'));

    expect(find.text('Kitchen ticket sent to the printer.'), findsOneWidget);
    expect(find.text('Ticket printed'), findsNothing);
    expect(find.text('Categories'), findsOneWidget);
  });

  testWidgets('keeps the cart when the order is refused', (tester) async {
    await startApp(
      tester,
      screen: const Size(1200, 800),
      orderResult: const Failed(ServerFailure('Day is closed')),
    );
    await openProducts(tester);

    await tapAndSettle(tester, find.text('Tea'));
    await tapAndSettle(tester, find.text('Send to kitchen'));

    expect(find.text('Order not sent'), findsOneWidget);
    expect(find.text('Day is closed'), findsOneWidget);
    expect(cart.saved.totalQuantity, 1);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await startApp(tester, screen: const Size(320, 568));
    await openProducts(tester);

    await tapAndSettle(tester, find.byTooltip('Change price'));
    await tapAndSettle(tester, find.textContaining('Add to cart'));
    await openCart(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('adds a product with one tap', (tester) async {
    await startApp(tester);
    await openProducts(tester);

    await tapAndSettle(tester, find.text('Tea'));

    expect(find.byType(BottomSheet), findsNothing);
    expect(cart.saved.totalQuantity, 1);

    await tapAndSettle(tester, find.byIcon(Icons.add));

    expect(cart.saved.totalQuantity, 2);
  });

  testWidgets('asks for a price when a product has none', (tester) async {
    await startApp(
      tester,
      menu: FakeMenuRepository()..products = [product(fils: 0)],
    );
    await openProducts(tester);

    expect(find.text('Set price'), findsOneWidget);

    await tapAndSettle(tester, find.text('Tea'));

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(cart.saved.isEmpty, isTrue);
  });

  testWidgets('shows the price that was set instead of asking again', (
    tester,
  ) async {
    await startApp(
      tester,
      menu: FakeMenuRepository()..products = [product(fils: 0)],
    );
    await openProducts(tester);

    await tapAndSettle(tester, find.text('Tea'));
    await tester.enterText(inSheet(find.byType(TextFormField)), '2');
    await tester.pumpAndSettle();
    await tapAndSettle(tester, find.textContaining('Add to cart'));

    expect(find.text('Set price'), findsNothing);
    expect(find.text('BHD 2.000'), findsOneWidget);
  });

  testWidgets('asks for the price again once the line is removed', (
    tester,
  ) async {
    await startApp(
      tester,
      menu: FakeMenuRepository()..products = [product(fils: 0)],
    );
    await openProducts(tester);
    await tapAndSettle(tester, find.text('Tea'));
    await tester.enterText(inSheet(find.byType(TextFormField)), '2');
    await tester.pumpAndSettle();
    await tapAndSettle(tester, find.textContaining('Add to cart'));

    await tapAndSettle(tester, find.byIcon(Icons.remove));

    expect(find.text('Set price'), findsOneWidget);
  });

  testWidgets('brings back a line removed by swiping', (tester) async {
    await startApp(tester);
    await openProducts(tester);
    await tapAndSettle(tester, find.text('Tea'));
    await openCart(tester);

    await tester.drag(find.byType(Dismissible), const Offset(-500, 0));
    await tester.pumpAndSettle();

    expect(cart.saved.isEmpty, isTrue);

    await tapAndSettle(tester, find.text('Undo'));

    expect(cart.saved.totalQuantity, 1);
  });

  testWidgets('empties the cart only after confirmation', (tester) async {
    await startApp(tester);
    await openProducts(tester);
    await tapAndSettle(tester, find.text('Tea'));
    await openCart(tester);

    await tapAndSettle(tester, find.text('Clear'));
    await tapAndSettle(tester, find.text('Cancel'));

    expect(cart.saved.totalQuantity, 1);

    await tapAndSettle(tester, find.text('Clear'));
    await tapAndSettle(tester, find.text('Clear cart'));

    expect(cart.saved.isEmpty, isTrue);
  });

  testWidgets('clears the search text', (tester) async {
    await startApp(tester);
    await openProducts(tester);
    final search = find.byType(TextField);

    await tester.enterText(search, 'tea');
    await tester.pump(const Duration(milliseconds: 400));
    await tapAndSettle(tester, find.byTooltip('Clear search'));

    expect(tester.widget<TextField>(search).controller?.text, isEmpty);
  });

  testWidgets('can reveal the password', (tester) async {
    await startApp(tester);

    await tapAndSettle(tester, find.byTooltip('Show password'));

    expect(find.byTooltip('Hide password'), findsOneWidget);
  });

  testWidgets('stays warm and light when the phone is dark', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await startApp(tester);

    final theme = Theme.of(tester.element(find.text('Sign in')));
    expect(theme.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, const Color(0xFFFAF6F1));
  });

  testWidgets('asks before signing out', (tester) async {
    await startApp(tester);
    await signIn(tester);

    await tapAndSettle(tester, find.byTooltip('Sign out'));
    await tapAndSettle(tester, find.text('Cancel'));

    expect(find.text('Sign in'), findsNothing);

    await tapAndSettle(tester, find.byTooltip('Sign out'));
    await tapAndSettle(tester, find.widgetWithText(FilledButton, 'Sign out'));

    expect(find.text('Sign in'), findsOneWidget);
  });
}
