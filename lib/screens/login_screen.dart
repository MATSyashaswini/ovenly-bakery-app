import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import 'loading_screen.dart';
import '../widgets/bakery_background.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  void submit() async {
    final provider = Provider.of<AppProvider>(context, listen: false);

    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passController.text.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enter valid details")),
      );
      return;
    }

    await provider.login(
      nameController.text,
      emailController.text,
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => LoadingScreen(userName: nameController.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: BakeryBackground(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.05)
                      : Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                    )
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // 🍰 TITLE
                    Text(
                      "Welcome to Ovenly 🍰",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.brown,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Freshly baked happiness awaits you ❤️",
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(height: 25),

                    // 👤 NAME
                    buildField(
                      controller: nameController,
                      hint: "Your Name",
                      icon: Icons.person,
                    ),

                    SizedBox(height: 12),

                    // 📧 EMAIL
                    buildField(
                      controller: emailController,
                      hint: "Email Address",
                      icon: Icons.email,
                    ),

                    SizedBox(height: 12),

                    // 🔒 PASSWORD
                    buildField(
                      controller: passController,
                      hint: "4-digit Password",
                      icon: Icons.lock,
                      isPassword: true,
                    ),

                    SizedBox(height: 25),

                    // 🚀 BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.brown,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          "Continue",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      "By continuing, you agree to our Terms ❤️",
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🍩 REUSABLE INPUT FIELD
  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      maxLength: isPassword ? 4 : null,
      decoration: InputDecoration(
        counterText: "",
        prefixIcon: Icon(icon, color: Colors.brown),
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[100],
        contentPadding: EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}