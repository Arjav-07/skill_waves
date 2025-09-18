import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:skill_waves/widget/app_drawer.dart';
import 'package:skill_waves/utils/routes.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  bool _darkMode = true; // requires app-wide state mgmt to truly toggle
  bool _location = false;

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.pushReplacementNamed(context, MyRoutes.loginRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background, // ✅ matches theme
      drawer: AppDrawer(),
      appBar: AppBar(
        backgroundColor: colorScheme.background, // ✅ matches theme
        elevation: 0,
        title: Text(
          'Settings',
          style: TextStyle(color: colorScheme.onBackground),
        ),
        iconTheme: IconThemeData(color: colorScheme.onBackground),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _section('Account', colorScheme),
          const SizedBox(height: 12),
          _cardItem(
            icon: Icons.person,
            title: 'Profile',
            subtitle: 'Update your profile information',
            colorScheme: colorScheme,
            onTap: () =>
                Navigator.pushNamed(context, MyRoutes.updateProfileRoute),
          ),
          _cardItem(
            icon: Icons.lock,
            title: 'Change Password',
            subtitle: 'Update your account password',
            colorScheme: colorScheme,
            onTap: () =>
                Navigator.pushNamed(context, MyRoutes.forgotPasswordRoute),
          ),
          const SizedBox(height: 24),
          _section('Preferences', colorScheme),
          const SizedBox(height: 12),
          _switchItem(
            icon: Icons.notifications,
            title: 'Notifications',
            value: _notifications,
            colorScheme: colorScheme,
            onChanged: (v) => setState(() => _notifications = v),
          ),
          _switchItem(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            value: _darkMode,
            colorScheme: colorScheme,
            onChanged: (v) => setState(() => _darkMode = v),
          ),
          _switchItem(
            icon: Icons.location_on,
            title: 'Location Services',
            value: _location,
            colorScheme: colorScheme,
            onChanged: (v) => setState(() => _location = v),
          ),
          const SizedBox(height: 24),
          _section('More', colorScheme),
          const SizedBox(height: 12),
          _cardItem(
            icon: Icons.help_outline,
            title: 'Help & Support',
            subtitle: 'Get assistance and FAQs',
            colorScheme: colorScheme,
            onTap: () => Navigator.pushNamed(context, MyRoutes.helpSupportRoute),
          ),
          _cardItem(
            icon: Icons.logout,
            title: 'Logout',
            subtitle: 'Sign out of your account',
            colorScheme: colorScheme,
            onTap: _logout,
          ),
        ]),
      ),
    );
  }

  Widget _section(String title, ColorScheme colorScheme) => Text(
        title,
        style: TextStyle(
          color: colorScheme.onBackground.withOpacity(0.7),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      );

  Widget _cardItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ColorScheme colorScheme,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surface, // ✅ card color
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorScheme.outline.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: colorScheme.primary),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: colorScheme.onSurface,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: colorScheme.onSurface.withOpacity(0.6),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios,
                color: colorScheme.onSurface.withOpacity(0.4), size: 16),
          ],
        ),
      ),
    );
  }

  Widget _switchItem({
    required IconData icon,
    required String title,
    required bool value,
    required Function(bool) onChanged,
    required ColorScheme colorScheme,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outline.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: colorScheme.onSurface,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: colorScheme.primary,
            inactiveThumbColor: colorScheme.outline.withOpacity(0.5),
            inactiveTrackColor: colorScheme.outline.withOpacity(0.2),
          ),
        ],
      ),
    );
  }
}
