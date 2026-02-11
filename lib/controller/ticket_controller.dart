import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api.dart';

class TicketController {

  /* ================= MASTER LIST ================= */

  static Future<List<dynamic>> fetchMasters(String type) async {
    final response = await http.get(
      Uri.parse(ApiConfig.masters(type)),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load $type");
    }
  }

  /* ================= TICKETS ================= */

  // Get all tickets
  static Future<List<dynamic>> fetchTickets() async {
    final response = await http.get(
      Uri.parse(ApiConfig.tickets),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load tickets");
    }
  }

  // Get single ticket
  static Future<Map<String, dynamic>> fetchTicketDetails(int id) async {
    final response = await http.get(
      Uri.parse("${ApiConfig.ticketDetails}/$id"),
      headers: {
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Failed to load ticket details");
    }
  }

  // Create ticket
  static Future<bool> createTicket(Map<String, dynamic> data) async {
  final response = await http.post(
    Uri.parse(ApiConfig.createTicket),
    headers: {
      "Accept": "application/json",
      "Content-Type": "application/json",   // ✅ ADD THIS
    },
    body: jsonEncode(data),                 // ✅ JSON ENCODE
  );

  return response.statusCode == 200 || response.statusCode == 201;
}



  // Update ticket
  static Future<bool> updateTicket(
      int id, Map<String, dynamic> data) async {

    final response = await http.put(
      Uri.parse("${ApiConfig.updateTicket}/$id"),
      headers: {
        "Accept": "application/json",
      },
      body: data,
    );

    return response.statusCode == 200;
  }
}
