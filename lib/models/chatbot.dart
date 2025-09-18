// lib/models/chatbot.dart (now the ChatBotPage UI) 

import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart';
import 'package:skill_waves/chat/chatbot_provider.dart';
import 'package:skill_waves/chat/models.dart'; 


class ChatBotPage extends StatelessWidget { 
  const ChatBotPage({Key? key}) : super(key: key); 
  
  @override 
  Widget build(BuildContext context) { 
    final provider = context.watch<ChatbotProvider>(); 
    final profile = provider.userProfile; 
    
    return Scaffold( 
      appBar: AppBar( 
        title: const Text('Career Guidance AI'), 
      ), 
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0), 
        child: Column( 
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: [ 
            const Text( 
              "Tell us about yourself", 
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), 
            ), 
            const SizedBox(height: 8), 
            const Text( 
              "Our AI will generate personalized career and skill recommendations for you.", 
              style: TextStyle(fontSize: 16, color: Colors.grey), 
            ), 
            const SizedBox(height: 24), 
            
            // --- Input Form --- 
            TextField( 
              decoration: const InputDecoration( 
                labelText: 'Your Academic Stream (e.g., Science, Arts)', 
                border: OutlineInputBorder(), 
              ), 
              onChanged: (value) => profile.stream = value, 
            ), 
            const SizedBox(height: 16), 
            TextField( 
              decoration: const InputDecoration( 
                labelText: 'Your Main Subjects (e.g., Physics, History)', 
                border: OutlineInputBorder(), 
              ), 
              onChanged: (value) => profile.subjects = value, 
            ), 
            const SizedBox(height: 16), 
            TextField( 
              decoration: const InputDecoration( 
                labelText: 'Your Hobbies & Interests (e.g., Coding, Painting)', 
                border: OutlineInputBorder(), 
              ), 
              onChanged: (value) => profile.hobbies = value, 
            ), 
            const SizedBox(height: 24), 
            
            // --- Action Button --- 
            ElevatedButton( 
              style: ElevatedButton.styleFrom( 
                padding: const EdgeInsets.symmetric(vertical: 16), 
                textStyle: const TextStyle(fontSize: 18), 
              ), 
              onPressed: provider.isLoading 
                  ? null 
                  : () { 
                      context.read<ChatbotProvider>().getCareerGuidance(); 
                    }, 
              child: const Text('Get My Guidance'), 
            ), 
            const SizedBox(height: 24), 
            
            // --- Results Display --- 
            if (provider.isLoading) 
              const Center(child: CircularProgressIndicator()) 
            else if (provider.guidance != null) 
              ResultsWidget(guidance: provider.guidance!) 
          ], 
        ), 
      ), 
    ); 
  } 
} 

class ResultsWidget extends StatelessWidget { 
  final CareerGuidance guidance; 
  const ResultsWidget({super.key, required this.guidance}); 
  
  @override 
  Widget build(BuildContext context) { 
    return Column( 
      crossAxisAlignment: CrossAxisAlignment.start, 
      children: [ 
        const Text("Your Personalized Guidance", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), 
        const SizedBox(height: 10), 
        Card( 
          child: Padding( 
            padding: const EdgeInsets.all(12.0), 
            child: Text(guidance.personalizedSummary, style: const TextStyle(fontSize: 16)), 
          ), 
        ), 
        const SizedBox(height: 20), 
        const Text("Suggested Career Paths", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
        ...guidance.suggestedCareers.map((career) => ListTile( 
              leading: const Icon(Icons.work), 
              title: Text(career.careerTitle), 
              subtitle: Text(career.description), 
            )), 
        const SizedBox(height: 20), 
        const Text("Skills to Develop", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
        ...guidance.recommendedSkills.map((skill) => ListTile( 
              leading: const Icon(Icons.star), 
              title: Text(skill.skillName), 
              subtitle: Text(skill.reasoning), 
            )), 
      ], 
    ); 
  } 
}