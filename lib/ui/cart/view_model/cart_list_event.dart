part of 'cart_list_bloc.dart';

sealed class CartListEvent extends Equatable {
  const CartListEvent();
}

final class CartListStarted extends CartListEvent {
  final LinkedHashSet<int> productsId;

  const CartListStarted({required this.productsId});

  @override
  List<Object?> get props => [productsId.hashCode];
}
