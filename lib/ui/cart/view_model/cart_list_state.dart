part of 'cart_list_bloc.dart';

sealed class CartListState extends Equatable {
  const CartListState();
}

final class CartListInitial extends CartListState {
  @override
  List<Object> get props => [];
}

final class CartListLoadInProgress extends CartListState {
  @override
  List<Object?> get props => [];
}

final class CartListSuccess extends CartListState  {
  final List<Product> productList;

  CartListSuccess(this.productList);

  @override
  List<Object?> get props => [productList];
}

final class CartListFailure extends CartListState {
  final String error;

  CartListFailure(this.error);

  @override
  List<Object?> get props => [error];
}