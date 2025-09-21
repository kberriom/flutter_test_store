part of 'cart_bloc.dart';

@Immutable()
sealed class CartEvent {}

enum CartAction { add, remove, removeAllOf,  clear }

final class CartStarted extends CartEvent {}

final class CartProductModified extends CartEvent {
  final int? productId;
  final CartAction action;

  CartProductModified({this.productId, required this.action});
}
