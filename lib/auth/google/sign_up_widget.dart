import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:skill_waves/auth/google/google_sign_in.dart';
import 'package:skill_waves/utils/routes.dart';

class SignUpWidget extends StatelessWidget {
  const SignUpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          const FlutterLogo(size: 120),
          const Spacer(),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Hey There, \nWelcome Back',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.onBackground,
              ),
            ),
          ),

          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Login to your account to continue',
              style: TextStyle(
                fontSize: 16,
                color: colorScheme.onBackground.withOpacity(0.7),
              ),
            ),
          ),
          const Spacer(),

          // Google Sign-In button
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: colorScheme.surface,
              foregroundColor: colorScheme.onSurface,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const FaIcon(FontAwesomeIcons.google, color: Colors.red),
            onPressed: () {
              final provider = Provider.of<GoogleSignInProvider>(context, listen: false);
              provider.googleLogin();
            },
            label: const Text("Sign In with Google"),
          ),

          const SizedBox(height: 40),

          RichText(
            text: TextSpan(
              style: TextStyle(
                color: colorScheme.onBackground.withOpacity(0.7),
                fontSize: 14,
              ),
              children: [
                const TextSpan(
                  text: "Already have an account? ",
                ),
                TextSpan(
                  text: "Login",
                  style: TextStyle(
                    color: colorScheme.primary, // theme-aware accent
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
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
}
