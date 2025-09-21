import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_test_store/data/model/data_model_init.dart';
import 'package:flutter_test_store/domain/cart_product_item.dart';
import 'package:flutter_test_store/domain/domain_mapper_init.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_bloc.dart';
import 'package:get_it/get_it.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CartBloc', () {
    setUp(() {
      initDomainMappers();
      initDataMappers();
      FlutterSecureStorage.setMockInitialValues({});
      GetIt.instance.registerSingleton<FlutterSecureStorage>(
        FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
      );
    });

    blocTest('emits [] when nothing is added', build: () => CartBloc(), expect: () => []);

    blocTest(
      'emits empty cart when no previous cart is stored',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc.add(CartStarted());
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
      ],
    );

    blocTest(
      'emits cart with one item when no previous cart is stored and product is added',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
      ],
    );

    blocTest(
      'emits cart with 3 items when no previous cart is stored and 2 items of same id are added and 1 other item is added',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 2));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
          CartProductItem(productId: 2, count: 1),
        }),
      ],
    );

    blocTest(
      'emits cart with 2 items when no previous cart is stored and 2 items of same id are added and 1 other item is added and one item is removed',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 2))
          ..add(CartProductModified(action: CartAction.remove, productId: 1));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
          CartProductItem(productId: 2, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
          CartProductItem(productId: 2, count: 1),
        }),
      ],
    );

    blocTest(
      'emits cart with 1 items when no previous cart is stored and 2 items of same id are added and 1 other item is added and 2 items is removed',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 2))
          ..add(CartProductModified(action: CartAction.remove, productId: 1))
          ..add(CartProductModified(action: CartAction.remove, productId: 1));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
          CartProductItem(productId: 2, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
          CartProductItem(productId: 2, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 2, count: 1),
        }),
      ],
    );

    blocTest(
      'emits empty cart when products are added and then all cart is cleared',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.clear));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
      ],
    );

    blocTest(
      'emits empty cart when products are added and remaining product is removed',
      setUp: () => FlutterSecureStorage.setMockInitialValues({}),
      build: () => CartBloc(),
      act: (bloc) {
        bloc
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.removeAllOf, productId: 1));
      },
      wait: const Duration(milliseconds: 5),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 1),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{
          CartProductItem(productId: 1, count: 2),
        }),
        isA<CartUpdated>().having((state) => state.cartSnapshotList, 'Cart list', <CartProductItem>{}),
      ],
    );

    tearDown(() async {
      await GetIt.instance.reset();
    });
  });

  group('CartStorage', () {
    setUp(() {
      initDomainMappers();
      initDataMappers();
      FlutterSecureStorage.setMockInitialValues({});
      GetIt.instance.registerSingleton<FlutterSecureStorage>(
        FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
      );
    });

    blocTest(
      'emits cart with 1 item of id 1 when products were added to storage',
      build: () => CartBloc(),
      setUp: () {
        CartBloc()
          ..add(CartStarted())
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.add, productId: 2))
          ..add(CartProductModified(action: CartAction.add, productId: 1))
          ..add(CartProductModified(action: CartAction.removeAllOf, productId: 2))
          ..add(CartProductModified(action: CartAction.remove, productId: 1))
          ..close();
      },
      act: (bloc) {
        bloc.add(CartStarted());
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<CartLoadInProgress>(),
        isA<CartUpdated>()
            .having((state) => state.cartSnapshotList.first.productId, 'Product id', 1)
            .having((state) => state.cartSnapshotList.length, 'Cart size', 1)
            .having((state) => state.cartSnapshotList.first.count, 'Product count', 1),
      ],
    );
    tearDown(() async {
      await GetIt.instance.reset();
    });
  });
}
