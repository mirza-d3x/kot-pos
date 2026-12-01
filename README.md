# KOT POS

Restaurant kitchen order (KOT) application built with Flutter for Android.

## Features

- POS sign in with an encrypted session token
- Categories and products, saved locally so screens open at once and work offline for browsing
- Product search in English or Arabic
- Flow: sign in, category list, product list, cart, review, send, server reply, automatic print
- Cart with quantity and price changes, total, VAT and net amount; hold + or − to repeat
- Tap a product to add it, change its quantity on the tile, or use the pencil to change its price
- Swipe a cart line to remove it, with undo
- A warm light theme, readable on a busy counter
- Bundled default images for categories and products whose image is missing or fails to load
- Order submission with the server reply shown in a dialog
- Kitchen ticket printed automatically on success, to ESC/POS thermal printers over Bluetooth

## Requirements

- Flutter 3.50.1 (Dart 3.14)
- Android 7.0 (API 24) or newer

## Run

```bash
flutter pub get
flutter run
```

`dev` is the default flavor. Others:

```bash
flutter run --flavor staging
flutter run --flavor prod
```

| Flavor | Application id | Network logs |
|---|---|---|
| dev | `com.mohammedmirsa.kotpos.dev` | Yes |
| staging | `com.mohammedmirsa.kotpos.staging` | No |
| prod | `com.mohammedmirsa.kotpos` | No |

All flavors use the one server that was provided. Change it in `lib/core/config/app_config.dart`.

## Build the APK

One APK for any device:

```bash
flutter build apk --release --flavor prod --obfuscate --split-debug-info=symbols
```

Smaller APKs, one per processor type:

```bash
flutter build apk --release --flavor prod --split-per-abi --obfuscate --split-debug-info=symbols
```

Release builds are signed with your key when `android/key.properties` exists, and with the debug key otherwise:

```properties
storeFile=/absolute/path/to/release.jks
storePassword=your-store-password
keyAlias=your-key-alias
keyPassword=your-key-password
```

## Test

```bash
flutter analyze
flutter test
```

After changing a database table:

```bash
dart run build_runner build
```

## Architecture

Feature-first clean architecture. Presentation depends on domain, and data implements domain contracts.

```
lib/
  app/              app widget, router, theme
  core/             config, database, dependency setup, errors, money, network, session, widgets
  features/
    auth/
    menu/
    cart/
    order/
    printing/
      data/         data sources, models, repository implementations
      domain/       entities, repository contracts, use cases
      presentation/ blocs, cubits, pages, widgets
android/.../printing/   Bluetooth printer access in Kotlin
```

Use cases exist only where there is a business decision (`SubmitOrder`, `PrintKot`). Plain reads and writes go straight to a repository.

## Technical choices

| Choice | Reason |
|---|---|
| Cubit, with Bloc for products | `restartable` drops stale searches and `droppable` ignores repeated refreshes |
| Drift (SQLite) | Queries run on a background isolate; the screen reads from the database |
| Money as integer fils | Bahraini Dinar has three decimals and `double` rounds wrongly |
| Sealed `Result` and `Failure` | The compiler requires every outcome to be handled |
| Own printer channel | Bluetooth Classic with standard Android APIs, with a connection that stays open |

## Performance

- Lazy lists and grids, adapting to screen width
- A quantity change rebuilds only the badge of that product
- Images decoded at display size, with bounded memory and disk caches
- Network replies over 50 KB are decoded in a background isolate
- Code shrinking and per-processor APKs

## Reliability

- GET requests retry twice on timeouts, connection errors and 502, 503 or 504, with growing delays
- Orders are never retried automatically; after a timeout the app warns that the order may exist
- The send button is disabled while an order is in progress
- The cart survives app restarts and is cleared only after the server accepts the order

## Notes on the API

- The server is reachable over HTTP only, so cleartext traffic is allowed for that single address.
- Products carry no unit id, so `unitId` is sent as 1, as in the documented sample.
- `mapId` is sent as the line number within the order.
- `vatExclAmount` is sent as the order amount before VAT. The documented sample shows 0.
- Prices are treated as excluding VAT, matching the documented sample.
- Promotion prices and product alternatives are not applied; the provided APIs return no alternative list.
- The API has no paging. A large catalogue would need cursor paging on the server.

## Printing

Bluetooth ESC/POS thermal printers.

1. Pair the printer in Android Bluetooth settings.
2. Open the printer button and tap the printer to connect. The app stays connected and reuses the connection.
3. Tap another device to change printer, or **Disconnect** to remove it.

When no printer was ever chosen and exactly one paired device reports itself as a printer, it is used automatically. After **Disconnect**, nothing is chosen automatically until you pick a printer again.

The ticket prints automatically when the server accepts an order. Without a printer the app writes the ticket to the log and shows a snackbar with **View ticket**.

```bash
adb logcat -s flutter
```

The list shows devices that report themselves as printers, followed by devices that report no type, because many low-cost thermal printers do not. Other identified types are hidden until **Show all paired devices** is turned on.

The ticket layout and ESC/POS bytes are covered by tests. Printing has not been verified on physical hardware. Characters outside basic Latin print as `?`.
