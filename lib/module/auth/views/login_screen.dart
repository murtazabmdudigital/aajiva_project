import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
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
                  "Sign up and improve your mental health today ",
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
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "+91 95683 58606",
                filled: true,
                fillColor: Color(0XFF4D4C4C57),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 18,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {},
            child: Text("Send OTP"),
            style: OutlinedButton.styleFrom(foregroundColor: Color(0XFF1A1111)),
          ),
        ],
      ),
    );
  }
}
