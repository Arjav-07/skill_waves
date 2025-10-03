// lib/main.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // 👈 1. ADD THIS
import 'package:skill_waves/chat/chatbot_provider.dart';
import 'package:skill_waves/auth/google/google_sign_in.dart';
import 'package:skill_waves/models/chatbot.dart';
import 'package:skill_waves/pages/setting/helpsupport.dart';
import 'package:skill_waves/pages/setting/profileupdate.dart';
import 'package:skill_waves/widget/onboarding_page.dart';
import 'firebase_options.dart';
import 'package:skill_waves/auth/login_page.dart';
import 'package:skill_waves/auth/signup.dart';
import 'package:skill_waves/auth/forgotpassword.dart';
import 'package:skill_waves/pages/home.dart';
import 'package:skill_waves/pages/internship.dart';
import 'package:skill_waves/pages/profile.dart';
import 'package:skill_waves/pages/setting/setting.dart';
import 'package:skill_waves/pages/skill_page/skills.dart';
import 'package:skill_waves/utils/routes.dart';
import 'package:skill_waves/widget/themes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env"); // 👈 2. ADD THIS LINE
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization failed: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GoogleSignInProvider()),
        ChangeNotifierProvider(create: (_) => ChatbotProvider()), // 👈 3. ADD THIS LINE
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'Skill Waves',
        theme: MyTheme.lightTheme(context),
        themeMode: ThemeMode.light,
        home: StreamBuilder<User?>(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasData) {
              return const HomePage();
            } else {
              return const OnboardingPage();
            }
          },
        ),
        routes: {
          MyRoutes.loginRoute: (context) => const LoginPage(),
          MyRoutes.signUpRoute: (context) => const SignupPage(),
          MyRoutes.forgotPasswordRoute: (context) => const ForgotPasswordPage(),
          MyRoutes.homeRoute: (context) => const HomePage(),
          MyRoutes.skillRoute: (context) => const SkillPage(),
          MyRoutes.internshipRoute: (context) => const InternshipPage(),
          MyRoutes.profileRoute: (context) => const ProfilePage(),
          MyRoutes.settingsRoute: (context) => const SettingsPage(),
          MyRoutes.helpSupportRoute: (context) => const HelpSupportPage(),
          MyRoutes.updateProfileRoute: (context) => const UpdateProfilePage(),
          MyRoutes.chatbotRoute: (context) => const ChatBotPage(),
          MyRoutes.onboardingRoute: (context) => const OnboardingPage(),
        },
        onUnknownRoute: (settings) {
          return MaterialPageRoute(
            builder: (context) => const Scaffold(
              body: Center(child: Text("404 - Page Not Found")),
            ),
          );
        },
      ),
    );
  }
}