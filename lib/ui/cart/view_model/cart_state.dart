part of 'cart_bloc.dart';

sealed class CartState extends Equatable {}

final class CartInitial extends CartState {
  @override
  List<Object?> get props => [];
}

final class CartLoadInProgress extends CartState {
  @override
  List<Object?> get props => [];
}

final class CartUpdated extends CartState {
  final LinkedHashSet<CartProductItem> cartSnapshotList;

  CartUpdated({required this.cartSnapshotList});

  @override
  List<Object?> get props => [cartSnapshotList.hashCode];
}

final class CartUpdateFailure extends CartState {
  final String errorMessage;

  CartUpdateFailure(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
