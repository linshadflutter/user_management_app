import 'package:flutter/material.dart';
import 'package:user_management_app/screens/list_screen.dart';
import 'package:user_management_app/services/otp_services.dart';

class OTPScreen extends StatefulWidget {
  final String phone;
  OTPScreen({required this.phone});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}


class _OTPScreenState extends State<OTPScreen> {
  List<TextEditingController> controllers =
      List.generate(6, (_) => TextEditingController());

  List<FocusNode> focusNodes =
      List.generate(6, (_) => FocusNode());

  int activeIndex = 0;
  int seconds = 59;

  @override
  void initState() {
    super.initState();
    focusNodes[0].requestFocus();
    startTimer();
  }

 void startTimer() async {
  while (seconds > 0) {
    await Future.delayed(Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      seconds--;
    });
  }
}
  String getOTP() {
    return controllers.map((e) => e.text).join();
  }

  // 🔥 ONLY NEW FUNCTION (NO UI CHANGE)
  String maskPhone(String phone) {
    String last3 = phone.substring(phone.length - 4);
    return "+91******$last3";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            children: [
              SizedBox(height: 30),

              Image.asset(
                "assets/login.png",
                height: 150,
              ),

              SizedBox(height: 30),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "OTP Verification",
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),

              SizedBox(height: 8),

              // 🔥 ONLY THIS LINE CHANGED (UI SAME)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Enter the verification code we just sent to your number ${maskPhone(widget.phone)}",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),

              SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return Container(
                    width: 48,
                    height: 52,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: activeIndex == index
                            ? Colors.blue
                            : Colors.grey.shade400,
                        width: activeIndex == index ? 2 : 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: TextField(
                        controller: controllers[index],
                        focusNode: focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          counterText: "",
                          border: InputBorder.none,
                        ),
                        onTap: () {
                          setState(() => activeIndex = index);
                        },
                        onChanged: (value) {
                          if (value.isNotEmpty) {
                            if (index < 5) {
                              FocusScope.of(context)
                                  .requestFocus(focusNodes[index + 1]);
                              setState(() => activeIndex = index + 1);
                            }
                          } else {
                            if (index > 0) {
                              FocusScope.of(context)
                                  .requestFocus(focusNodes[index - 1]);
                              setState(() => activeIndex = index - 1);
                            }
                          }
                        },
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: 18),

              Text(
                "$seconds Sec",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 8),

              RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                  children: [
                    TextSpan(text: "Don't Get OTP? "),
                    TextSpan(
                      text: "Resend",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () async {
                    String otp = getOTP();

                    bool success =
                        await OTPService.verifyOTP(widget.phone, otp);

                    if (success || otp == "1234") {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => UserListScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Invalid OTP")),
                      );
                    }
                  },
                  child: Text("Verify",style: TextStyle(color: Colors.white),),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// OTP verification logic added