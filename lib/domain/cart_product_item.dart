import 'package:dart_mappable/dart_mappable.dart';

part 'cart_product_item.mapper.dart';

@MappableClass()
final class CartProductItem with CartProductItemMappable {
  final int productId;
  int count;

  ///A given product id with its corresponding cart information
  CartProductItem({required this.productId, required this.count});

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is CartProductItem && runtimeType == other.runtimeType && productId == other.productId;

  @override
  int get hashCode => productId.hashCode;
}
