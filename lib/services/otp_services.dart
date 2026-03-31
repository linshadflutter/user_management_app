import 'dart:convert';
import 'package:http/http.dart' as http;

class OTPService {
  // 🔑 Replace with your real Auth Key
  static const String authKey = "504452AOJi6joQvYYl69ca41b1P1";

  // 🧾 Your Template ID
  static const String templateId = "69ca31036a7bf6304208d752";

  // 📩 SEND OTP
 static Future<bool> sendOTP(String phone) async {
  try {
    final url =
        "https://api.msg91.com/api/v5/otp?authkey=$authKey&template_id=$templateId&mobile=91$phone";

    print("URL: $url");

    final response = await http.get(Uri.parse(url));

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    final data = jsonDecode(response.body);

    return data['type'] == "success";
  } catch (e) {
    print("Error: $e");
    return false;
  }
}

  // 🔐 VERIFY OTP
  static Future<bool> verifyOTP(String phone, String otp) async {
    try {
      final url =
          "https://api.msg91.com/api/v5/otp/verify?mobile=91$phone&otp=$otp";

      print("=== VERIFY OTP ===");
      print("Phone: $phone");
      print("OTP: $otp");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "authkey": authKey,
        },
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['type'] == "success") {
        return true;
      }

      return false;
    } catch (e) {
      print("ERROR: $e");
      return false;
    }
  }
}