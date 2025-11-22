import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_app/store/model/list_product_model.dart';
import 'package:my_app/store/model/product_data_model.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() {
    return _instance;
  }
  ApiService._internal();

  final String _baseUrl = 'https://thrifty-pseudofeverishly-maud.ngrok-free.dev';

  Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(Uri.parse("$_baseUrl/products"));
      if (response.statusCode == 200) {
        final ListProductModel deserielizeData =
            ListProductModel.fromListJson(response.body);
        return deserielizeData.products;
      } else {
        throw Exception(
            "Failed to load products. Status Code ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to load products.");
    }
  }

  // Updates the stock count of a specific product on the server.
  Future<void> updateProductStock(String productId, int newStock) async {
    try {
      final response = await http
          .patch(
            Uri.parse('$_baseUrl/products/$productId'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'stock': newStock}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception(
          'Failed to update product stock. Status code: ${response.statusCode}',
        );
      }
    } on TimeoutException {
      throw Exception('Network request timed out.');
    } catch (e) {
      throw Exception('Failed to update product stock: $e');
    }
  }
}