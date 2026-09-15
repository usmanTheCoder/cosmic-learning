import 'dart:convert';
import 'package:http/http.dart' as http;

class SettingsRepository {
  final String baseUrl;

  SettingsRepository({required this.baseUrl});

  Future<bool> togglePushNotifications(int userId) async {
    final response = await http.patch(Uri.parse('$baseUrl/api/users/push/$userId'));
    return response.statusCode == 200;
  }

  Future<bool> toggleDoNotDisturb(int userId) async {
    final response = await http.patch(Uri.parse('$baseUrl/api/users/dnd/$userId'));
    return response.statusCode == 200;
  }

  Future<bool> deleteAccount(int userId) async {
    final response = await http.delete(Uri.parse('$baseUrl/delete/$userId'));
    return response.statusCode == 200;
  }

  Future<Map<String, dynamic>?> getUser(int userId) async {
    final response = await http.get(Uri.parse('$baseUrl/api/users/$userId'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }
}