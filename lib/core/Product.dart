// To parse this JSON data, do
//
//     final product = productFromJson(jsonString);

import 'dart:convert';

Product productFromJson(String str) => Product.fromJson(json.decode(str));

String productToJson(Product data) => json.encode(data.toJson());

class Product {
  final String productName;
  final int money;
  final String imageUrl;

  Product({
    required this.productName,
    required this.money,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    productName: json["productName"],
    money: json["money"],
    imageUrl: json["imageUrl"],
  );

  Map<String, dynamic> toJson() => {
    "productName": productName,
    "money": money,
    "imageUrl": imageUrl,
  };
}

class ProductList {
  List<Product> products = [];

  ProductList.fromJsonList(List<dynamic> value) {
    products = []; // boş liste
    value.forEach((item) {
      products.add(Product.fromJson(item));
    });
  }
}
