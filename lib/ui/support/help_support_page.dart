// lib/ui/support/help_support_page.dart
import 'package:flutter/material.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({super.key});

  static const routeName = '/help';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          children: [
            Text(
              'How can we assist you?',
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            const Text(
              'Explore our most common questions and helpful resources below. '
              'If you can’t find what you need, contact our support team directly.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),

            const SectionHeader('Frequently Asked Questions'),
            ..._buildFAQItems(),

            const SizedBox(height: 24),
            const SectionHeader('Troubleshooting & Tips'),
            ..._buildTroubleshootingTips(),

            const SizedBox(height: 24),
            const SectionHeader('Contact Support'),
            _contactSupportCard(),

            const SizedBox(height: 36),

            Center(
              child: Text(
                'We aim to respond within 24 hours on weekdays. '
                'Thank you for choosing EduMateAI!',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // FAQ items expanded with question-answer format
  static List<Widget> _buildFAQItems() {
    final faqs = <Map<String, String>>[
      {
        'q': 'What is EduMateAI?',
        'a':
            'EduMateAI is an AI-powered learning companion designed to help students revise, practise, and master UK curricula efficiently.'
      },
      {
        'q': 'How do I create an account?',
        'a': 'Tap the Sign Up button on the home screen and follow the instructions.'
      },
      {
        'q': 'Can I use EduMateAI offline?',
        'a':
            'Some features like flashcards and recent study materials are available offline. However, full functionality requires internet access.'
      },
      {
        'q': 'Is my data private and secure?',
        'a':
            'Yes, EduMateAI uses end-to-end encryption and complies fully with GDPR standards.'
      },
      {
        'q': 'Which exam boards do you support?',
        'a': 'We cover AQA, OCR, Edexcel, and more, aligned with GCSE and A-Level syllabi.'
      },
    ];

    return faqs
        .map(
          (faq) => ExpansionTile(
            title: Text(
              faq['q']!,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  faq['a']!,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              )
            ],
          ),
        )
        .toList();
  }

  // Troubleshooting tips and common issues
  static List<Widget> _buildTroubleshootingTips() {
    final tips = <Map<String, String>>[
      {
        'title': 'App crashes or freezes',
        'desc':
            'Try restarting the app. If the problem persists, reinstall the app or contact support.'
      },
      {
        'title': 'Cannot log in',
        'desc':
            'Check your internet connection and credentials. Use the "Forgot Password" feature if necessary.'
      },
      {
        'title': 'Content not loading',
        'desc':
            'Ensure you have a stable internet connection. Clearing the app cache can also help.'
      },
      {
        'title': 'Flashcards not syncing',
        'desc':
            'Make sure you are logged in and connected to the internet. Sync happens automatically.'
      },
      {
        'title': 'Camera feature not working',
        'desc':
            'Ensure the app has permission to access the camera in your device settings.'
      },
    ];

    return tips
        .map(
          (tip) => Card(
            margin: const EdgeInsets.only(bottom: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 3,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tip['title']!,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tip['desc']!,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ],
              ),
            ),
          ),
        )
        .toList();
  }

  // Contact support card with icons and info
  Widget _contactSupportCard() {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Reach out to our Support Team',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Icon(Icons.email, size: 28, color: Colors.blueAccent),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'support@edumateai.com',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: const [
                Icon(Icons.phone, size: 28, color: Colors.green),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '+44 20 7946 0123',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: const [
                Icon(Icons.chat_bubble, size: 28, color: Colors.orange),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Live chat available Mon-Fri, 9am-5pm',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: const [
                Icon(Icons.language, size: 28, color: Colors.purple),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Visit our Help Center on the website for guides & tutorials.',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Section Header Widget
class SectionHeader extends StatelessWidget {
  final String text;
  const SectionHeader(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          text,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      );
}
