part of 'product_list_bloc.dart';

sealed class ProductListState extends Equatable {
  const ProductListState();
}

final class ProductListInitial extends ProductListState {
  @override
  List<Object?> get props => [];
}

final class ProductListLoadInProgress extends ProductListState {
  @override
  List<Object?> get props => [];
}

final class ProductListSuccess extends ProductListState with EquatableMixin {
  final List<Product> productList;

  ProductListSuccess(this.productList);

  @override
  List<Object?> get props => [productList];
}

final class ProductListFailure extends ProductListState with EquatableMixin {
  final String error;

  ProductListFailure(this.error);

  @override
  List<Object?> get props => [error];
}
