
import 'package:flutter/material.dart';
import 'package:myapp/widgets/profile_header.dart';
import 'package:myapp/widgets/settings_tile.dart';
import 'package:provider/provider.dart';
import 'package:myapp/main.dart'; // Import main.dart to access ThemeProvider

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Column(
        children: [
          const ProfileHeader(
            name: 'John Doe',
            email: 'john.doe@example.com',
            imageUrl: 'https://picsum.photos/seed/p1/200/200',
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              children: [
                SettingsTile(
                  title: 'Account Settings',
                  icon: Icons.person_outline,
                  onTap: () {
                    // Navigate to account settings
                  },
                ),
                SettingsTile(
                  title: 'Notifications',
                  icon: Icons.notifications_none_outlined,
                  onTap: () {
                    // Navigate to notification settings
                  },
                ),
                SettingsTile(
                  title: 'Privacy',
                  icon: Icons.privacy_tip_outlined,
                  onTap: () {
                    // Navigate to privacy settings
                  },
                ),
                SettingsTile(
                  title: 'Dark Mode',
                  icon: themeProvider.themeMode == ThemeMode.dark
                      ? Icons.dark_mode
                      : Icons.light_mode_outlined,
                  trailing: Switch(
                    value: themeProvider.themeMode == ThemeMode.dark,
                    onChanged: (value) {
                      themeProvider.toggleTheme();
                    },
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // Handle logout
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Log Out'),
            ),
          ),
        ],
      ),
    );
  }
}
