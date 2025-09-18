// lib/chatbot_provider.dart

import 'package:flutter/material.dart';
import 'models.dart';
import 'gemini_service.dart'; // We will create this in the next step

class ChatbotProvider extends ChangeNotifier {
  final GeminiService _geminiService = GeminiService();
  
  // State variables
  UserProfile userProfile = UserProfile();
  CareerGuidance? guidance;
  bool isLoading = false;

  // Method to trigger the API call
  Future<void> getCareerGuidance() async {
    isLoading = true;
    guidance = null; // Clear previous results
    notifyListeners();

    try {
      // Call the API service with the user's profile
      final result = await _geminiService.getCareerGuidance(userProfile);
      guidance = result;
    } catch (e) {
      // In a real app, you'd handle this error more gracefully
      print("An error occurred: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}