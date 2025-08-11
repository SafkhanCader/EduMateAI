// lib/ui/profile_page.dart
import 'package:flutter/material.dart';
import 'package:my_app_2/services/theme_controller.dart';
import 'package:provider/provider.dart';
import 'package:my_app_2/ui/support/about_page.dart';
import 'package:my_app_2/ui/support/help_support_page.dart';
import 'package:my_app_2/ui/support/terms_page.dart';
import 'package:my_app_2/ui/support/privacy_policy_page.dart';




class ProfilePage extends StatefulWidget {
  static const routeName = '/profile';

  final String username;
  final String? profileImageUrl;

  const ProfilePage({
    super.key,
    required this.username,
    this.profileImageUrl,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // ─── DEMO toggles ──────────────────────────────────────────────────────────
  bool _pushNotifs = true;
  bool _emailNotifs = true;

  // ─── General helpers ───────────────────────────────────────────────────────
  void _confirmDeleteAccount() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to permanently delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account deleted (demo)')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    
    Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
  }

  // ─── UI building helpers ───────────────────────────────────────────────────
  Widget _sectionTitle(String text) => Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 8),
        child: Text(text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      );

  Widget _simpleTile(
      {required IconData icon,
      required String title,
      String? subtitle,
      VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Profile header ───────────────────────────────────────────────
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 56,
                    backgroundColor: Colors.teal.shade100,
                    backgroundImage: widget.profileImageUrl != null
                        ? NetworkImage(widget.profileImageUrl!)
                        : const AssetImage('assets/profile_placeholder.png')
                            as ImageProvider,
                  ),
                  const SizedBox(height: 12),
                  Text(widget.username,
                      style: const TextStyle(
                          fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('Learner since 2025',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),

            // ── VIDEO PREFERENCES ────────────────────────────────────────────
            _sectionTitle('Video Preferences'),
            _simpleTile(
              icon: Icons.download,
              title: 'Download Options',
              subtitle: 'Wi‑Fi only, quality, storage',
              onTap: () {},
            ),
            _simpleTile(
              icon: Icons.high_quality,
              title: 'Playback Quality',
              subtitle: 'Auto / 480p / 720p / 1080p',
              onTap: () {},
            ),
            _simpleTile(
              icon: Icons.play_circle_fill,
              title: 'Autoplay Next Video',
              subtitle: 'On / Off',
              onTap: () {},
            ),

            // ── ACCOUNT SETTINGS ─────────────────────────────────────────────
            _sectionTitle('Account Settings'),
            SwitchListTile(
              secondary: const Icon(Icons.notifications_active, color: Colors.teal),
              title: const Text('Push Notifications'),
              value: _pushNotifs,
              onChanged: (val) => setState(() => _pushNotifs = val),
            ),
            SwitchListTile(
              secondary: const Icon(Icons.email, color: Colors.teal),
              title: const Text('Email Notifications'),
              value: _emailNotifs,
              onChanged: (val) => setState(() => _emailNotifs = val),
            ),
            _simpleTile(
              icon: Icons.lock,
              title: 'Change Password',
              onTap: () {},
            ),
            _simpleTile(
              icon: Icons.language,
              title: 'Language',
              subtitle: 'English (UK)',
              onTap: () {},
            ),
            SwitchListTile(
              secondary: const Icon(Icons.dark_mode, color: Colors.teal),
              title: const Text('Dark Mode'),
              value: Provider.of<ThemeController>(context).mode == ThemeMode.dark,
              onChanged: (val) {
                Provider.of<ThemeController>(context, listen: false).setDark(val);
              },
            ),

            _simpleTile(
              icon: Icons.security,
              title: 'Two‑Factor Authentication',
              subtitle: 'Disabled',
              onTap: () {},
            ),
            _simpleTile(
              icon: Icons.privacy_tip,
              title: 'Privacy Settings',
              onTap: () {},
            ),
            _simpleTile(
              icon: Icons.link,
              title: 'Manage Linked Accounts',
              onTap: () {},
            ),

            // ── SUPPORT ─────────────────────────────────────────────────────
            _sectionTitle('Support'),
            _simpleTile(
              icon: Icons.info,
              title: 'About EduMateAI',
              onTap: () => Navigator.pushNamed(context, AboutPage.routeName),
            ),
            _simpleTile(
              icon: Icons.help_center,
              title: 'Help & Support',
              onTap: () => Navigator.pushNamed(context, HelpSupportPage.routeName),
            ),
            _simpleTile(
              icon: Icons.description,
              title: 'Terms of Service',
              onTap: () => Navigator.pushNamed(context, TermsPage.routeName),
            ),
            _simpleTile(
              icon: Icons.policy,
              title: 'Privacy Policy',
              onTap: () => Navigator.pushNamed(context, PrivacyPolicyPage.routeName),
            ),
            _simpleTile(
              icon: Icons.contact_mail,
              title: 'Contact Us',
              onTap: () {},
            ),


            // ── ACTIONS ─────────────────────────────────────────────────────
            const Divider(height: 32),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.deepOrange),
              title: const Text('Logout'),
              onTap: _logout,
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete Account'),
              onTap: _confirmDeleteAccount,
            ),

            const SizedBox(height: 24),
            Center(
              child: Text(
                'EduMateAI © 2025',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
