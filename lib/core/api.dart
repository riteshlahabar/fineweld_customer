class ApiConfig {
  // 🔹 Change only this when server changes
  static const String baseUrl = "https://fineweilds.turnkeyinfotech.live/api";

  /* ================= TICKETS ================= */

  static const String tickets = "$baseUrl/tickets";
  static const String createTicket = "$baseUrl/tickets";
  static const String updateTicket = "$baseUrl/tickets"; // + /{id}
  static const String ticketDetails = "$baseUrl/tickets"; // + /{id}
  static const String sendOtp = "$baseUrl/auth/send-otp";
  static const String verifyOtp = "$baseUrl/auth/verify-otp";
  static const String myProducts = "$baseUrl/products/my-products";

  /* ================= MASTER DATA ================= */

  static String masters(String type) {
    return "$baseUrl/tickets/masters/$type";
  }

  /*
    Examples:
    ApiConfig.masters('priority')
    ApiConfig.masters('status')
    ApiConfig.masters('service_type')
  */
}
