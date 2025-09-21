import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_test_store/data/repository/product_repository.dart';
import 'package:flutter_test_store/domain/product.dart';
import 'package:get_it/get_it.dart';
import 'package:meta/meta.dart';

part 'product_list_event.dart';
part 'product_list_state.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  late final ProductRepositoryInterface _productRepository;

  ProductListBloc() : _productRepository = GetIt.instance.get<ProductRepository>(), super(ProductListInitial()) {
    on<ProductListStarted>(_onStarted);
  }

  Future<void> _onStarted(ProductListStarted event, Emitter emit) async {
    emit(ProductListLoadInProgress());
    try {
      final productList = await _productRepository.getAllProducts();
      emit(ProductListSuccess(productList));
    } catch (e) {
      emit(ProductListFailure("An error has occurred, please try latter"));
    }
  }
}
