import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeApi {
  static const baseUrl = "https://meddata-backend.onrender.com";

  Future<List<String>> getStates() async {
    final res = await http.get(Uri.parse("$baseUrl/states"));
    if (res.statusCode == 200) {
      return List<String>.from(jsonDecode(res.body));
    }
    throw Exception("Failed to load states");
  }

  Future<List<String>> getCities(String state) async {
    final res = await http.get(Uri.parse("$baseUrl/cities/$state"));
    if (res.statusCode == 200) {
      return List<String>.from(jsonDecode(res.body));
    }
    throw Exception("Failed to load cities");
  }

  Future<List<dynamic>> getSearchResults(String state, String city) async {
    final res = await http.get(
      Uri.parse("$baseUrl/data?state=$state&city=$city"),
    );
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }
    throw Exception("Search failed");
  }
}
