import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order_model.dart';

class OrderService {
  final String baseUrl = "https://cspace.net.in/verb_end/alita/tables_overview_api.php?restaurant_id=1"; 

  Future<OrderResponse?> fetchOrders() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl"));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return OrderResponse.fromJson(jsonData);
      } else {
        throw Exception("Failed to load orders");
      }
    } catch (e) {
      print("Error fetching orders: $e");
      return null;
    }
  }
}
