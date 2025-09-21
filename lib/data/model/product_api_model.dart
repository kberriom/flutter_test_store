import 'package:dart_mappable/dart_mappable.dart';

part 'product_api_model.mapper.dart';

@MappableClass()
class ProductApiModel with ProductApiModelMappable {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;

  ProductApiModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });
}
