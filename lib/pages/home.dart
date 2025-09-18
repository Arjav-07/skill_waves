// lib/pages/home.dart (FIXED)

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skill_waves/auth/google/sign_up_widget.dart';
import 'package:skill_waves/models/chatbot.dart';
import 'package:skill_waves/pages/internship.dart';
import 'package:skill_waves/pages/profile.dart';
import 'package:skill_waves/pages/skill_page/skills.dart';
import 'package:skill_waves/widget/app_drawer.dart';
import 'package:skill_waves/widget/nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  /// build pages **after** inherited widgets are ready
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pages = [
      _buildHomeContent(),
      const InternshipPage(),
      const SkillPage(),
      const ChatBotPage(), // Now using const constructor
      const ProfilePage(),
    ];
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();

  void _onNavItemTapped(int index) {
    setState(() => _currentIndex = index);
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: SignUpWidget(),
          );
        }

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: theme.scaffoldBackgroundColor,
          drawer: AppDrawer(),
          body: SafeArea(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: IndexedStack( // Use IndexedStack to preserve state of pages
                      index: _currentIndex,
                      children: _pages,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  child: NavBar(
                    currentIndex: _currentIndex,
                    onItemTapped: _onNavItemTapped,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ------------------------
  // HOME SECTIONS
  // ------------------------

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80), // Increased bottom padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAppBar(),
          _buildHeroSection(),
          _buildMainFeatures(),
          _buildStatsSection(),
          _buildRecentUpdates(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FadeTransition(
            opacity: _fadeAnimation,
            child: GestureDetector(
              onTap: _openDrawer,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.waves,
                        color: theme.colorScheme.onPrimary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'SkillWaves',
                    style: theme.textTheme.titleLarge?.copyWith(
                      // color: theme.colorScheme.onPrimary, // Text color should be onSurface
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.dividerColor), // Use dividerColor
              ),
              child: Icon(Icons.notifications_outlined,
                  color: theme.colorScheme.onSurface, size: 20), // Use onSurface
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeTransition(
            opacity: _fadeAnimation,
            child: Text(
              'Welcome back! 👋',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 16,
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SlideTransition(
            position: _slideAnimation,
            child: Text(
              'Ready to ride the next\nwave of opportunities?',
              style: theme.textTheme.headlineMedium?.copyWith( // Use headlineMedium
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildMainFeatures() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          SlideTransition(
            position: _slideAnimation,
            child: _featureCard(
              title: 'Find Internships',
              subtitle: 'Discover amazing opportunities',
              description: '500+ active internships from top companies',
              icon: Icons.work_outline,
              color: Colors.blue,
              onTap: () => _onNavItemTapped(1),
            ),
          ),
          const SizedBox(height: 16),
          SlideTransition(
            position: _slideAnimation,
            child: _featureCard(
              title: 'Upgrade Skills',
              subtitle: 'Level up your expertise',
              description: '200+ courses from industry experts',
              icon: Icons.trending_up,
              color: Colors.green,
              onTap: () => _onNavItemTapped(2),
            ),
          ),
          const SizedBox(height: 16),
          SlideTransition(
            position: _slideAnimation,
            child: _featureCard(
              title: 'AI Chatbot',
              subtitle: 'Guidance at your fingertips',
              description: 'Ask about skills, careers & more',
              icon: Icons.chat_bubble_outline,
              color: Colors.pink,
              onTap: () {
                // ✨ THIS IS THE FIX ✨
                // Instead of pushing a new screen, we switch to the chatbot tab.
                _onNavItemTapped(3);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _featureCard({
    required String title,
    required String subtitle,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const Icon(Icons.arrow_forward_ios,
                    color: Colors.white70, size: 16),
              ],
            ),
            const SizedBox(height: 16),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(subtitle,
                style: TextStyle(
                    color: Colors.white.withOpacity(0.8), fontSize: 16)),
            const SizedBox(height: 8),
            Text(description,
                style: TextStyle(
                    color: Colors.white.withOpacity(0.7), fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _stat('Skills', '12', Icons.psychology),
          _stat('Applications', '8', Icons.send),
          _stat('Completed', '5', Icons.check_circle),
        ],
      ),
    );
  }

  Widget _stat(String label, String value, IconData icon) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: theme.colorScheme.primary, size: 24),
        ),
        const SizedBox(height: 8),
        Text(value,
            style: TextStyle(
                // color: theme.colorScheme.onPrimary, // should be onSurface
                fontSize: 20,
                fontWeight: FontWeight.bold)),
        Text(label,
            style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7), fontSize: 12)),
      ],
    );
  }

  Widget _buildRecentUpdates() {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Updates',
              style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text('No recent updates available.',
              style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.7))),
        ],
      ),
    );
  }
}