import 'dart:collection';
import 'dart:convert';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test_store/domain/cart_product_item.dart';
import 'package:get_it/get_it.dart';
import 'package:meta/meta.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  LinkedHashSet<CartProductItem> _cart = LinkedHashSet<CartProductItem>();
  late final FlutterSecureStorage _storage;

  CartBloc() : _storage = GetIt.instance.get<FlutterSecureStorage>(), super(CartInitial()) {
    on<CartStarted>((event, emit) async {
      emit(CartLoadInProgress());
      if (await _storage.containsKey(key: 'cart')) {
        String json = await _storage.read(key: 'cart') ?? '';
        final listOfCartProductItemJson = JsonDecoder().convert(json);
        for (final str in listOfCartProductItemJson) {
          _cart.add(CartProductItemMapper.fromJson(str));
        }
      }
      emit(CartUpdated(cartSnapshotList: LinkedHashSet<CartProductItem>.of(_cart)));
    });

    on<CartProductModified>((event, emit) async {
      switch (event.action) {
        case CartAction.add:
          if (event.productId != null) {
            CartProductItem item = _cart.firstWhere(
              (element) => element.productId == event.productId,
              orElse: () {
                final cartProductItem = CartProductItem(productId: event.productId!, count: 0);
                _cart.add(cartProductItem);
                return cartProductItem;
              },
            );
            item.count += 1;
          }
          break;
        case CartAction.remove:
          if (event.productId != null) {
            CartProductItem item = _cart.firstWhere((element) => element.productId == event.productId);
            item.count -= 1;
            if (item.count <= 0) {
              _cart.removeWhere((element) => element.productId == event.productId);
            }
          }
          break;
        case CartAction.removeAllOf:
          if (event.productId != null) {
            _cart.removeWhere((element) => element.productId == event.productId);
          }
          break;
        case CartAction.clear:
          _cart = LinkedHashSet<CartProductItem>();
      }
      final Iterable<String> convertedToJson = _cart.map((e) => e.toJson());
      await _storage.write(key: 'cart', value: JsonEncoder().convert([...convertedToJson]));
      emit(CartUpdated(cartSnapshotList: LinkedHashSet<CartProductItem>.of(_cart)));
    }, transformer: sequential());
  }
}
