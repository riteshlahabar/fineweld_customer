import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController {

  static Future<bool> sendOtp(String mobile) async {
    final response = await http.post(
      Uri.parse(ApiConfig.sendOtp),
      body: {"mobile": mobile},
    );

    return response.statusCode == 200;
  }

  static Future<bool> verifyOtp(String mobile, String otp) async {
  final response = await http.post(
    Uri.parse(ApiConfig.verifyOtp),
    body: {
      "mobile": mobile,
      "otp": otp,
    },
  );

  if (response.statusCode == 200) {
    final data = json.decode(response.body)['data'];

    final int partyId = int.parse(data['party_id'].toString());
    final String companyName = data['company_name'];

    final prefs = await SharedPreferences.getInstance();

    // ✅ SAVE AS INT (IMPORTANT)
    await prefs.setInt('party_id', partyId);

    // (optional but fine)
    await prefs.setString('company_name', companyName);

    return true;
  }

  return false;
}

}
