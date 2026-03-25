import 'package:aajiva_project/module/auth/views/otp_screen.dart';
import 'package:aajiva_project/module/bottom_navBar/bottom_nav_bar.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView( // ✅ allows scrolling when keyboard opens
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Image.asset("assets/images/logo1.png", height: 200),
                  SizedBox(height: 20),
                  Text(
                    "Create Account",
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Sign up and improve your mental health today",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Padding(
              padding: const EdgeInsets.only(right: 240),
              child: Text("Mobile Number", style: TextStyle(fontSize: 15)),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: 355,
              child: TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 13,
                decoration: InputDecoration(
                  hintText: "+91 95683 58606",
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  counterText: "",
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => OtpScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Color(0xFF1A1111), 
              ),
              child: Text("Send OTP",),
            ),
          ],
        ),
      ),
    );
  }
}