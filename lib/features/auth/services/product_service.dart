import 'dart:convert';
import 'package:http/http.dart' as http;

/// Provides product data from a mock API.
class ProductService {
  /// Fetches products from https://fakestoreapi.com/products.
  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }
}
