import 'package:flutter/material.dart';
import 'package:skill_waves/utils/routes.dart'; // Assuming you have your routes defined here

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the theme for consistent styling
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image (full screen)
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding_bg.png', // <--- IMPORTANT: Replace with your actual image path
              fit: BoxFit.cover,
            ),
          ),
          // Gradient Overlay (optional, to make text more readable)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.2), // Slight dark at top
                    Colors.black.withOpacity(0.5), // More dark at bottom
                  ],
                ),
              ),
            ),
          ),
          // Content (Text and Buttons)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 60.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end, // Align content to the bottom
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Main Title Text
                Text(
                  "The best\napp to\nUpgrade skills", // You can change this text
                  style: textTheme.displayLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600, // Medium-bold
                    height: 1.1, // Line spacing
                  ),
                ),
                const SizedBox(height: 120), // Spacing between title and buttons

                // Sign In Button
                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, MyRoutes.loginRoute);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary.withOpacity(0.7), // Semi-transparent primary
                      foregroundColor: colorScheme.onPrimary, // Text color on primary
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30), // Rounded corners
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                    ),
                    child: Text(
                      "Sign in",
                      style: textTheme.labelLarge?.copyWith(
                        color: Colors.white, // Ensure text is white
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20), // Spacing between buttons

                // Create an account Button (Text Button style)
                SizedBox(
                  height: 55,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, MyRoutes.signUpRoute);
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white, // Text color
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: BorderSide(color: Colors.white.withOpacity(0.4), width: 1), // Subtle white border
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                    ),
                    child: Text(
                      "Create an account",
                      style: textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.normal, // Regular weight
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40), // Spacing from bottom
              ],
            ),
          ),
        ],
      ),
    );
  }
}