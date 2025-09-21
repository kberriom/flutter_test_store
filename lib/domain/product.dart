import 'package:dart_mappable/dart_mappable.dart';

part 'product.mapper.dart';

@MappableClass()
class Product with ProductMappable {
  final int productId;
  final String title;
  final String price;
  final double numPrice;
  final String imageUrl;

  Product({required this.productId, required this.title, required this.price, required this.numPrice, required this.imageUrl});
}
