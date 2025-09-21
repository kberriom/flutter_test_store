import 'package:flutter_test_store/data/model/product_api_model.dart';
import 'package:flutter_test_store/data/services/api_client_service.dart';
import 'package:flutter_test_store/domain/product.dart';
import 'package:get_it/get_it.dart';

abstract interface class ProductRepositoryInterface {
  Future<List<Product>> getAllProducts();

  Future<Product?> getProductById(int productId);
}

class ProductRepository implements ProductRepositoryInterface {
  ApiClientService api = GetIt.instance.get<ApiClientService>();

  List<Product>? productsCache;

  @override
  Future<List<Product>> getAllProducts() async {
    List<ProductApiModel> apiProducts = await api.getProducts() ?? [];

    final list = [
      for (var apiProduct in apiProducts)
        Product(
          productId: apiProduct.id,
          title: apiProduct.title,
          price: apiProduct.price.toStringAsFixed(2),
          numPrice: apiProduct.price,
          imageUrl: apiProduct.image,
        ),
    ];

    productsCache = list;

    return list;
  }

  @override
  Future<Product?> getProductById(int productId) async {
    //In a real system this could be potentially bad as products may be updated server side
    //and the current API does not have a way to check if a cache is still valid that is not just getting all products.
    if (productsCache == null) {
      await getAllProducts();
    }
    return productsCache!.firstWhere((element) => element.productId == productId);
  }
}
