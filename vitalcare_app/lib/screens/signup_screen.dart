import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool otpSent = false;
  bool otpVerified = false;

  void handleOtp() {
    if (!otpSent) {
      setState(() {
        otpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("OTP Sent (use 1234)")),
      );
    } else {
      if (otpController.text == "1234") {
        setState(() {
          otpVerified = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("OTP Verified")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Invalid OTP")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              SizedBox(height: 20),

              // 🤖 LOGO
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.3,
                child: Center(
                  child: Transform.scale(
                    scale: 1.3,
                    child: Image.asset("assets/images/logo.png"),
                  ),
                ),
              ),

              SizedBox(height: 10),

              // 🟢 SIGNUP BOX
              Container(
                margin: EdgeInsets.all(15),
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5F0),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 15),

                    // 📩 Email
                    buildField("Email / Phone", emailController),

                    SizedBox(height: 12),

                    // 🔢 OTP FIELD (FIXED SIZE)
                    TextField(
                      controller: otpController,
                      decoration: InputDecoration(
                        hintText: "Enter OTP",
                        filled: true,
                        fillColor: Color(0xFFB8D3C7),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),

                        suffixIcon: Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: TextButton(
                            onPressed: handleOtp,
                            child: Text(
                              otpSent ? "Verify" : "Send",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // 🔐 Password (disabled until OTP verified)
                    buildField("Password", passwordController, true, otpVerified),

                    SizedBox(height: 12),

                    // 🔐 Confirm Password
                    buildField("Confirm Password", confirmPasswordController, true, otpVerified),

                    SizedBox(height: 25),

                    // 🔵 SIGNUP BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3E7F65),
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          if (!otpVerified) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Verify OTP first")),
                            );
                          } else if (passwordController.text != confirmPasswordController.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Passwords do not match")),
                            );
                          } else {
                            Navigator.pushNamed(context, '/form');
                          }
                        },
                        child: Text("Sign Up"),
                      ),
                    ),

                    SizedBox(height: 20),

                    // 🔙 LOGIN LINK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text(
                          "Already have an account? ",
                          style: TextStyle(color: Colors.black),
                        ),

                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔧 REUSABLE FIELD
  Widget buildField(
    String hint,
    TextEditingController controller, [
    bool isPassword = false,
    bool enabled = true,
  ]) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      enabled: enabled,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: enabled ? Color(0xFFB8D3C7) : Colors.grey[300],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}