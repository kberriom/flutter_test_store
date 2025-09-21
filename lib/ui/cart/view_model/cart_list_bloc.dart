import 'dart:collection';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';

import '../../../data/repository/product_repository.dart';
import '../../../domain/product.dart';

part 'cart_list_event.dart';
part 'cart_list_state.dart';

class CartListBloc extends Bloc<CartListEvent, CartListState> {
  late final ProductRepositoryInterface _productRepository;

  CartListBloc() : _productRepository = GetIt.instance.get<ProductRepository>(), super(CartListInitial()) {
    on<CartListStarted>(_onStarted);
  }

  Future<void> _onStarted(CartListStarted event, Emitter emit) async {
    emit(CartListLoadInProgress());
    try {
      List<Product> productList = [];
      for (final int productId in event.productsId) {
        var product = await _productRepository.getProductById(productId);
        productList.add(product!);
      }
      emit(CartListSuccess(productList));
    } catch (e) {
      emit(CartListFailure("An error has occurred, please try latter"));
    }
  }
}
