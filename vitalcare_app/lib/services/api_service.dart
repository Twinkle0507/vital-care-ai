import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  // 🔥 BASE URL (एक ही जगह बदलना पड़े)
  static const String baseUrl = "http://10.167.135.128:8000";

  //////////////////////////////////////////////////////
  // 💬 CHAT API
  //////////////////////////////////////////////////////
  static Future<String> sendMessage(String message) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/api/chat/"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"message": message}),
      );

      final data = jsonDecode(res.body);
      return data["reply"];

    } catch (e) {
      print("❌ CHAT ERROR: $e");
      return "Error";
    }
  }

  //////////////////////////////////////////////////////
  // 📊 LATEST IOT DATA
  //////////////////////////////////////////////////////
  static Future<Map<String, dynamic>> getLatestData() async {
    try {
      final res = await http.get(
        Uri.parse("$baseUrl/api/latest/")
      );

      return jsonDecode(res.body);

    } catch (e) {
      print("❌ LATEST DATA ERROR: $e");
      return {"temperature": 0, "heart_rate": 0};
    }
  }

  //////////////////////////////////////////////////////
  // ➕ ADD MEMBER
  //////////////////////////////////////////////////////
  static Future<bool> addMember({
    required String name,
    required String phone,
    required int tempLimit,
    required int hrLimit,
    required bool call,
    required bool sms,
  }) async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/api/add-member/"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": name,
          "phone": phone,
          "temp_limit": tempLimit,
          "hr_limit": hrLimit,
          "call": call,
          "sms": sms,
        }),
      );

      print("STATUS: ${res.statusCode}");
      print("BODY: ${res.body}");

      return res.statusCode == 200;

    } catch (e) {
      print("❌ ADD MEMBER ERROR: $e");
      return false;
    }
  }
static Future<List<dynamic>> getReports() async {
  final res = await http.get(
    Uri.parse("http://10.167.135.128:8000/api/reports/")
  );

  return jsonDecode(res.body);
}
  //////////////////////////////////////////////////////
  // 📥 GET MEMBERS (🔥 NEW)
  //////////////////////////////////////////////////////
  static Future<List<dynamic>> getMembers() async {
    try {
      final res = await http.get(
        Uri.parse("$baseUrl/api/members/")
      );

      return jsonDecode(res.body);

    } catch (e) {
      print("❌ GET MEMBERS ERROR: $e");
      return [];
    }
  }

  
  static Future<String> sendChat(String message) async {
    final res = await http.post(
      Uri.parse("http://10.167.135.128:8000/api/ai-chat/"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"message": message}),
    );

    print("STATUS: ${res.statusCode}");
    print("BODY: ${res.body}");

    final data = jsonDecode(res.body);
    return data["reply"] ?? "No reply";
  }
}