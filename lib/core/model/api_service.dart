import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:logger/web.dart';
import 'package:to_do_app/core/Product.dart';

class ApiService {
  String _baseUrl = "";

  static ApiService _instance = ApiService._privateConstructor();

  ApiService._privateConstructor() {
    _baseUrl = "https://todoapp-74a0d-default-rtdb.firebaseio.com/";
  }

  static ApiService getInstance() {
    if (_instance == null) {
      return ApiService._privateConstructor();
    }
    return _instance;
  }

  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse("$_baseUrl/products.json"));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<Product> products = [];
      data.forEach((key, value) {
        products.add(Product.fromJson(value));
        // istersen key'i de Product içine ekleyebilirsin
      });
      return products;
    } else {
      throw Exception("Failed to load products");
    }
  }
}
