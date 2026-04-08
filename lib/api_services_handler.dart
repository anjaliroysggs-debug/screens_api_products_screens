import 'dart:convert';
import 'package:http/http.dart' as http;
import 'model_screen.dart';

class ApiService {

  /// 🔹 Get All Products
  Future<List<ProductModel>> getProducts() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  /// 🔹 Get Product By ID
  Future<ProductModel> getProductById(int id) async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/$id"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return ProductModel.fromJson(data);
    } else {
      throw Exception("Failed to load product details");
    }
  }

  /// 🔹 Get All Categories
  Future<List<String>> getCategories() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products/categories"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => e.toString()).toList();
    } else {
      throw Exception("Failed to load categories");
    }
  }

  /// 🔹 Get Products By Category
  Future<List<ProductModel>> getCategoryProducts(String category) async {
    final response = await http.get(
      Uri.parse(
          "https://fakestoreapi.com/products/category/$category"),
    );

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load category products");
    }
  }
}
