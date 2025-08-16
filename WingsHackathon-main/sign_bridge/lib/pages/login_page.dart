import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sign_bridge/pages/signup_page.dart';
import 'package:sign_bridge/screens/home_screen.dart';
import 'package:sign_bridge/widgets/custome_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Form key to validate the form
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // Store the error message for invalid login attempts
  String? _errorMessage;

  // Email validation function
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    // Basic email format check
    final emailRegExp = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // Password validation function
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  }

  // Function to handle login
  void _login() {
    // Correct credentials
    const correctEmail = "signbridge@gmail.com";
    const correctPassword = "sign123";
    
    // Check if the email and password match the correct values
    if (_emailController.text == correctEmail && _passwordController.text == correctPassword) {
      // If valid, navigate to the HomePage
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      // If invalid, show error message
      setState(() {
        _errorMessage = "Incorrect email or password. Please try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // Ensures the screen adjusts when the keyboard appears
      body: SingleChildScrollView(  // Wrap with SingleChildScrollView for scrollability
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: _formKey,  // Attach the form key
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 50),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Image.asset("assets/images/logo2.png"),
                  ),
                ),
                const SizedBox(height: 5),
                Text("Welcome back! Let’s bridge the gap.",
                        style: Theme.of(context).textTheme.titleLarge)
                    .animate()
                    .slideX(
                        delay: Duration(milliseconds: 300),
                        duration: Duration(seconds: 1))
                    .fade(delay: Duration(milliseconds: 400)),
                const SizedBox(height: 30),
                // Email field with validator
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateEmail,  // Attach the email validator
                ),
                const SizedBox(height: 20),
                // Password field with validator
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    border: OutlineInputBorder(),
                  ),
                  obscureText: true,
                  validator: _validatePassword,  // Attach the password validator
                ),
                const SizedBox(height: 20),
                // Display error message if any
                if (_errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const SizedBox(height: 30),
                Center(
                  child: CustomeButton(
                    bgColor: Colors.black,
                    text: "Log In",
                    onPressed: () {
                      if (_formKey.currentState?.validate() ?? false) {
                        _login();  // Call the login function
                      }
                    },
                    fgColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 50),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => SignupPage()));
                    },
                    child: RichText(
                        text: TextSpan(
                            text: "Don't have an account? ",
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.normal, color: Colors.black87),
                            children: [
                          TextSpan(
                              text: "Sign Up",
                              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                  color: Colors.black,
                                  decoration: TextDecoration.underline))
                        ])),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
