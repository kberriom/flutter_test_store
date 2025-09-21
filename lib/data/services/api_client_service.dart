import 'dart:convert';
import 'dart:io';

import 'package:flutter_test_store/data/model/product_api_model.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

class ApiClientService {
  final _jsonDecoder = const JsonDecoder();

  http.Client _getHttpClient() {
    if (GetIt.instance.isRegistered<http.Client>(instanceName: 'ApiClientService_HttpClient')) {
      return GetIt.instance.get<http.Client>(instanceName: 'ApiClientService_HttpClient');
    } else {
      return http.Client();
    }
  }

  Future<List<ProductApiModel>?> getProducts() async {
    ProductApiModelMapper.ensureInitialized();
    final httpClient = _getHttpClient();
    final response = await httpClient.get(Uri.parse('https://fakestoreapi.com/products')).whenComplete(() => httpClient.close());

    if (response.statusCode == HttpStatus.ok) {
      dynamic responseMap = _jsonDecoder.convert(utf8.decode(response.bodyBytes));

      List<ProductApiModel> responseList = [];

      if (response.body.isNotEmpty) {
        for (final productApiModelMap in responseMap) {
          responseList.add(ProductApiModelMapper.fromMap(productApiModelMap));
        }
      }

      return responseList;
    } else {
      throw http.ClientException(response.statusCode.toString());
    }
  }
}
