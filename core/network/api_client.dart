
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = "https://your-csharp-api.com/api";
  
  Future<dynamic> getRequest(String endpoint) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint'));
    if (response.statusCode == 200) return jsonDecode(response.body);
    throw Exception("خطأ في الاتصال بالسيرفر");
  }
}
