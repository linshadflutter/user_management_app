import 'package:flutter/material.dart';
import 'package:user_management_app/screens/otp_screen.dart';
import 'package:user_management_app/services/otp_services.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController phoneController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 40),

           
              Image.asset("assets/login.png", height: 160),

              SizedBox(height: 40),

              // Title
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Enter Phone Number",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),

              SizedBox(height: 12),

            
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Enter Phone Number *",
                  hintStyle: TextStyle(fontSize: 13),
                  filled: true,
                  fillColor: Color(0xFFF5F5F5),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.shade400),
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Terms text
              Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(fontSize: 11, color: Colors.grey),
                    children: [
                      TextSpan(text: "By Continuing, I agree to TotalX's "),
                      TextSpan(
                        text: "Terms and condition",
                        style: TextStyle(color: Colors.blue),
                      ),
                      TextSpan(text: " & "),
                      TextSpan(
                        text: "privacy policy",
                        style: TextStyle(color: Colors.blue),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),

              // 🔥 Button (exact feel)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    String phone = phoneController.text.trim();

                    if (phone.length != 10) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Enter valid 10 digit number")),
                      );
                      return;
                    }

                    setState(() {
                      isLoading = true;
                    });

                    bool success = await OTPService.sendOTP(phone);

                    setState(() {
                      isLoading = false;
                    });

                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OTPScreen(phone: phone),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Failed to send OTP")),
                      );
                    }
                  },
                  child: isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          "Get OTP",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// Login screen UI completed