import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product_model.dart';

class ApiService {
  static const String baseUrl = "https://crud-api-ostad-live.onrender.com/api/v1";

  // Fetch all products
  static Future<List<ProductModel>> getProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/ReadProduct'));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      if (data['status'] == 'success' && data['data'] != null) {
        return (data['data'] as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
      }
    }
    throw Exception('Failed to load products');
  }

  // Create product
  static Future<bool> createProduct(ProductModel product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/CreateProduct'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return data['status'] == 'success';
    }
    return false;
  }

  // Update product (POST request according to Postman collection)
  static Future<bool> updateProduct(String id, ProductModel product) async {
    final response = await http.post(
      Uri.parse('$baseUrl/UpdateProduct/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(product.toJson()),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return data['status'] == 'success';
    }
    return false;
  }

  // Delete product (GET request according to Postman collection)
  static Future<bool> deleteProduct(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/DeleteProduct/$id'));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return data['status'] == 'success';
    }
    return false;
  }
}
