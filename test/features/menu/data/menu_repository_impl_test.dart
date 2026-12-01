import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kot_pos/core/database/app_database.dart';
import 'package:kot_pos/core/error/failure.dart';
import 'package:kot_pos/core/error/result.dart';
import 'package:kot_pos/core/money/money.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_local_data_source.dart';
import 'package:kot_pos/features/menu/data/datasources/menu_remote_data_source.dart';
import 'package:kot_pos/features/menu/data/repositories/menu_repository_impl.dart';

import '../../../helpers/menu_replies.dart';
import '../../../helpers/scripted_http_adapter.dart';

void main() {
  late AppDatabase database;
  late ScriptedHttpAdapter adapter;
  late DateTime now;

  MenuRepositoryImpl repositoryReplying(List<ScriptedReply> replies) {
    adapter = ScriptedHttpAdapter(replies);
    final dio = Dio(BaseOptions(baseUrl: 'http://server.test'))
      ..httpClientAdapter = adapter;
    return MenuRepositoryImpl(
      MenuRemoteDataSource(dio),
      MenuLocalDataSource(database),
      freshFor: const Duration(minutes: 30),
      now: () => now,
    );
  }

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 12, 2, 9);
  });

  tearDown(() => database.close());

  test('saves categories in the order the server sent them', () async {
    final repository = repositoryReplying([respondWith(200, categoriesReply)]);

    await repository.refreshCategories();
    final categories = await repository.watchCategories().first;

    expect([for (final category in categories) category.id], [9, 2]);
    expect(categories.last.arabicName, 'عصير');
    expect(categories.first.imageUrl, isNull);
  });

  test('requests the products of a category as documented', () async {
    final repository = repositoryReplying([respondWith(200, productsReply)]);

    await repository.refreshProducts(4);

    final request = adapter.requests.single;
    expect(request.path, '/menu/categories/4/sub-categories/0/products');
    expect(request.queryParameters, {
      'orderTypeId': 2,
      'zoneId': 'Asia/Bahrain',
      'providerOwnStatus': true,
    });
  });

  test('saves product prices as fils with their VAT', () async {
    final repository = repositoryReplying([respondWith(200, productsReply)]);

    await repository.refreshProducts(1);
    final products = await repository.watchProducts(1).first;

    expect(products.first.name, 'Cola');
    expect(products.first.price, const Money.fils(200));
    expect(products.first.vatPercent, 10);
    expect(products.last.isLocked, isTrue);
    expect(products.last.imageUrl, isNull);
  });

  test('searches by English or Arabic name', () async {
    final repository = repositoryReplying([respondWith(200, productsReply)]);
    await repository.refreshProducts(1);

    final byEnglish = await repository.watchProducts(1, query: 'col').first;
    final byArabic = await repository.watchProducts(1, query: 'شاي').first;

    expect(byEnglish.single.name, 'Cola');
    expect(byArabic.single.name, 'Tea');
  });

  test('keeps each category separate', () async {
    final repository = repositoryReplying([respondWith(200, productsReply)]);

    await repository.refreshProducts(1);

    expect(await repository.watchProducts(2).first, isEmpty);
  });

  test('keeps the cached products when a refresh fails', () async {
    final repository = repositoryReplying([
      respondWith(200, productsReply),
      failToConnect(),
    ]);
    await repository.refreshProducts(1);

    final result = await repository.refreshProducts(1, force: true);

    expect((result as Failed<void>).failure, isA<NetworkFailure>());
    expect(await repository.watchProducts(1).first, hasLength(2));
  });

  test('reports a reply it cannot read', () async {
    final repository = repositoryReplying([respondWith(200, '{"data": 1}')]);

    final result = await repository.refreshProducts(1);

    expect((result as Failed<void>).failure, isA<UnexpectedFailure>());
  });

  group('reusing saved data', () {
    test('does not ask the server again for fresh categories', () async {
      final repository = repositoryReplying([
        respondWith(200, categoriesReply),
      ]);
      await repository.refreshCategories();
      now = now.add(const Duration(minutes: 29));

      final result = await repository.refreshCategories();

      expect(result, isA<Success<void>>());
      expect(adapter.requests, hasLength(1));
    });

    test('asks again once the saved categories are old', () async {
      final repository = repositoryReplying([
        respondWith(200, categoriesReply),
      ]);
      await repository.refreshCategories();
      now = now.add(const Duration(minutes: 31));

      await repository.refreshCategories();

      expect(adapter.requests, hasLength(2));
    });

    test('asks again when the user forces a refresh', () async {
      final repository = repositoryReplying([
        respondWith(200, categoriesReply),
      ]);
      await repository.refreshCategories();

      await repository.refreshCategories(force: true);

      expect(adapter.requests, hasLength(2));
    });

    test('does not ask the server again for fresh products', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      await repository.refreshProducts(1);

      await repository.refreshProducts(1);

      expect(adapter.requests, hasLength(1));
    });

    test('keeps the freshness of each category separate', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      await repository.refreshProducts(1);

      await repository.refreshProducts(2);

      expect(adapter.requests, hasLength(2));
    });

    test('does not treat a failed refresh as fresh', () async {
      final repository = repositoryReplying([
        failToConnect(),
        respondWith(200, productsReply),
      ]);
      await repository.refreshProducts(1);

      await repository.refreshProducts(1);

      expect(adapter.requests, hasLength(2));
    });

    test('remembers freshness after the app restarts', () async {
      await repositoryReplying([respondWith(200, productsReply)])
          .refreshProducts(1);
      final restarted = repositoryReplying([respondWith(200, productsReply)]);

      await restarted.refreshProducts(1);

      expect(adapter.requests, isEmpty);
    });
  });

  group('remembering what was shown', () {
    test('has nothing to show before the first visit', () {
      final repository = repositoryReplying([respondWith(200, productsReply)]);

      expect(repository.rememberedCategories(), isNull);
      expect(repository.rememberedProducts(1), isNull);
    });

    test('remembers the products of a category it showed', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      await repository.refreshProducts(1);

      await repository.watchProducts(1).first;

      expect(repository.rememberedProducts(1), hasLength(2));
      expect(repository.rememberedProducts(2), isNull);
    });

    test('remembers the categories it showed', () async {
      final repository = repositoryReplying([
        respondWith(200, categoriesReply),
      ]);
      await repository.refreshCategories();

      await repository.watchCategories().first;

      expect(repository.rememberedCategories(), hasLength(2));
    });

    test('does not remember search results', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      await repository.refreshProducts(1);

      await repository.watchProducts(1, query: 'col').first;

      expect(repository.rememberedProducts(1), isNull);
    });

    test('forgets the category used longest ago', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      for (var categoryId = 1; categoryId <= 11; categoryId++) {
        await repository.refreshProducts(categoryId);
        await repository.watchProducts(categoryId).first;
      }

      expect(repository.rememberedProducts(1), isNull);
      expect(repository.rememberedProducts(2), isNotNull);
      expect(repository.rememberedProducts(11), isNotNull);
    });

    test('keeps a category that was opened again', () async {
      final repository = repositoryReplying([respondWith(200, productsReply)]);
      for (var categoryId = 1; categoryId <= 10; categoryId++) {
        await repository.refreshProducts(categoryId);
        await repository.watchProducts(categoryId).first;
      }
      await repository.watchProducts(1).first;
      await repository.refreshProducts(11);
      await repository.watchProducts(11).first;

      expect(repository.rememberedProducts(1), isNotNull);
      expect(repository.rememberedProducts(2), isNull);
    });
  });

  test('forgets everything it saved when asked', () async {
    final repository = repositoryReplying([respondWith(200, productsReply)]);
    await repository.refreshProducts(1);
    await repository.watchProducts(1).first;

    await repository.forget();

    expect(repository.rememberedProducts(1), isNull);
    expect(await repository.watchProducts(1).first, isEmpty);
    await repository.refreshProducts(1);
    expect(adapter.requests, hasLength(2));
  });
}
