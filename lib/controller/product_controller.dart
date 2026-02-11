import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api.dart';

class ProductController {

  /// Fetch products for logged-in customer
  static Future<List<dynamic>> myProducts(int partyId) async {
    final response = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/products/my-products?party_id=$partyId"),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return jsonData['data'] ?? [];
    } else {
      return [];
    }
  }
}
