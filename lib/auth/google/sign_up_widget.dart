import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart'; // Add this import
import 'package:skill_waves/auth/google/google_sign_in.dart';
import 'package:skill_waves/utils/routes.dart';

class SignUpWidget extends StatelessWidget {
  const SignUpWidget({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        const FlutterLogo(size: 120),
        const Spacer(),

        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Hey There, \nWelcome Back',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 8),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Login to your account to continue',
            style: TextStyle(
              fontSize: 16,
            ),
          ),
        ),
        const Spacer(),

        
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const FaIcon(FontAwesomeIcons.google, color: Colors.red),
          onPressed: () {
            final provider = Provider.of<GoogleSignInProvider>(context, listen: false);
            provider.googleLogin();
          },
          label: const Text("Sign In with Google"), // Fixed text
        ),


        const SizedBox(height: 40),
        RichText(
  text: TextSpan(
    style: const TextStyle(color: Colors.white70, fontSize: 14),
    children: [
      const TextSpan(
        text: "Already have an account? ",
      ),
      TextSpan(
        text: "Login",
        style: const TextStyle(
          color: Color(0xFF6366F1), // a nice accent color
          decoration: TextDecoration.underline,
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            // Navigate to login page
            Navigator.pushNamed(context, MyRoutes.loginRoute);
          },
      ),
    ],
  ),
),

        const Spacer(),
      ],
    ),
  );
}