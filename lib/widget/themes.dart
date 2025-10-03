import 'package:flutter/material.dart';

// --- Login Page Color Palette ---
const Color primaryColor = Color.fromARGB(255, 0, 137, 191); // Primary blue/green
const Color fieldBackgroundColor = Color.fromARGB(255, 233, 240, 248); // Light green/blue for fields
const Color pageBackgroundColor = Color(0xFFFAFAFA); // Off-white background
const Color darkTextColor = Color(0xFF1B2E24);       // Dark text color

class MyTheme {
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      brightness: Brightness.light,
      fontFamily: 'Poppins', // Example font, you can set your preferred one here
      scaffoldBackgroundColor: pageBackgroundColor, // Off-white from Login Page

      // Updated color scheme using the login page colors
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: fieldBackgroundColor,
        background: pageBackgroundColor,
        surface: Colors.white, // Color for cards, dialogs, etc.
        onPrimary: Colors.white, // Text color on top of primary color
        onSecondary: darkTextColor,
        onBackground: darkTextColor,
        onSurface: darkTextColor,
        error: Colors.redAccent,
        onError: Colors.white,
      ),

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: pageBackgroundColor,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: darkTextColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: IconThemeData(color: darkTextColor),
      ),

      // Input field theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldBackgroundColor, // Light green/blue from Login Page
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
        labelStyle: TextStyle(color: darkTextColor.withOpacity(0.6)),
        hintStyle: TextStyle(color: darkTextColor.withOpacity(0.5)),
      ),

      // ElevatedButton theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor, // Blue/Green from Login Page
          foregroundColor: Colors.white, // Text on the button
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(vertical: 18),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Text theme to use the dark text color by default
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: darkTextColor),
        displayMedium: TextStyle(color: darkTextColor),
        displaySmall: TextStyle(color: darkTextColor),
        headlineMedium: TextStyle(color: darkTextColor),
        headlineSmall: TextStyle(color: darkTextColor),
        titleLarge: TextStyle(color: darkTextColor, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: darkTextColor),
        bodyMedium: TextStyle(color: darkTextColor),
        labelLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}