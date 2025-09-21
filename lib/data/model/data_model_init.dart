import 'package:flutter_test_store/data/model/product_api_model.dart';
import 'package:flutter_test_store/data/model/product_rating_api_model.dart';

void initDataMappers(){
  ProductApiModelMapper.ensureInitialized();
  ProductRatingApiModelMapper.ensureInitialized();
}
