import 'package:dart_mappable/dart_mappable.dart';

part 'product_rating_api_model.mapper.dart';

@MappableClass()
class ProductRatingApiModel with ProductRatingApiModelMappable {
  double rate;
  int count;

  ProductRatingApiModel({required this.rate, required this.count});

  static const fromJson = ProductRatingApiModelMapper.fromJson;
}
