import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/config.dart';
import '../model/product_model.dart';

class ProductService {
  Future<List<Product>> FetchProduct() async {
    var url = Uri.https(Config().baseUrl, Config().product);
    var response = await http.get(url);
    if (response.statusCode == 200) {
      List<Product> lstProduct = productFromJson(response.body);
      return lstProduct;
    } else {
      return [];
    }
  }

  Future<Product?> FetchProductById(int? id) async {
    var url = Uri.https(Config().baseUrl, Config().product + "/${id}");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var jsonMap = jsonDecode(response.body);
      Product product = Product.fromJson(jsonMap);
      return product;
    } else {
      return null;
    }
  }
}
