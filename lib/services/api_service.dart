import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:5000"; //for web simulator
  //static const String baseUrl = "http://10.0.2.2:5000"; //for android emulator

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final url = Uri.parse('$baseUrl/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'Failed to login [${response.statusCode}]: ${response.body.isNotEmpty ? response.body : "No error message"}',
      );
    }
  }

  static Future<Map<String, dynamic>> createOrder({
    required String title,
    required String description,
    required double pickupLat,
    required double pickupLng,
    required double deliveryLat,
    required double deliveryLng,
  }) async {
    final url = Uri.parse('$baseUrl/orders');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
        'pickup': {'lat': pickupLat, 'lng': pickupLng},
        'delivery': {'lat': deliveryLat, 'lng': deliveryLng},
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
        'Failed to create order [${response.statusCode}]: ${response.body.isNotEmpty ? response.body : "No error message"}',
      );
    }
  }

  static Future<List<Map<String, dynamic>>> getOrders({
    required int page,
    required int limit,
    String? keyword,
  }) async {
    final url = Uri.parse('$baseUrl/orders');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'page': page,
        'limit': limit,
        if (keyword != null && keyword.isNotEmpty) 'keyword': keyword,
      }),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.cast<Map<String, dynamic>>();
    } else {
      throw Exception(
        'Failed to fetch orders [${response.statusCode}]: ${response.body.isNotEmpty ? response.body : "No error message"}',
      );
    }
  }
}
