// lib/ui/support/terms_page.dart
import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  static const routeName = '/terms';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service'),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _SectionTitle('Terms of Service'),
                const SizedBox(height: 12),
                const Text(
                  'Effective Date: June 14, 2025\n\n'
                  'Welcome to EduMateAI! These Terms of Service ("Terms") govern your access to and use of our services, applications, and websites (collectively, the "Service"). '
                  'By accessing or using EduMateAI, you agree to be bound by these Terms. If you do not agree, please do not use our Service.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('1. Acceptance of Terms'),
                const Text(
                  'By creating an account or using the Service, you acknowledge that you have read, understood, and agree to these Terms, including our Privacy Policy, which is incorporated by reference.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('2. Use of Service'),
                Text(
                  '2.1 Eligibility\n',
                  style: _subSectionStyle,
                ),
                const Text(
                  'You must be at least 13 years old to use EduMateAI. If you are under 18, you must have parental or guardian consent.\n',
                  style: _bodyStyle,
                ),
                Text(
                  '2.2 Account Security\n',
                  style: _subSectionStyle,
                ),
                const Text(
                  'You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account. '
                  'Notify us immediately of any unauthorized use.\n',
                  style: _bodyStyle,
                ),
                Text(
                  '2.3 Acceptable Use\n',
                  style: _subSectionStyle,
                ),
                const Text(
                  'You agree not to misuse the Service or help anyone else do so. Prohibited conduct includes but is not limited to:\n',
                  style: _bodyStyle,
                ),
                const _BulletList(items: [
                  'Using the Service for illegal activities.',
                  'Attempting to disrupt or interfere with our systems.',
                  'Accessing data not intended for you.',
                  'Copying, distributing, or creating derivative works without permission.',
                  'Engaging in harassment or abusive behavior.',
                ]),

                const _SectionTitle('3. Intellectual Property'),
                const Text(
                  'All content provided by EduMateAI, including text, graphics, logos, and software, is our intellectual property or licensed to us. '
                  'You may not use our content without explicit written permission.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('4. User Content'),
                const Text(
                  'You retain ownership of any content you upload or submit to EduMateAI ("User Content"). By submitting User Content, you grant us a worldwide, '
                  'non-exclusive, royalty-free license to use, display, and distribute it as necessary to provide the Service.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('5. Privacy'),
                const Text(
                  'Your privacy is important to us. Please review our Privacy Policy to understand how we collect, use, and protect your data.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('6. Termination'),
                const Text(
                  'We reserve the right to suspend or terminate your access to the Service if you violate these Terms or for any other reason at our discretion.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('7. Disclaimers and Limitation of Liability'),
                const Text(
                  'The Service is provided "as is" and "as available" without warranties of any kind. We do not guarantee accuracy, reliability, or availability. '
                  'To the fullest extent permitted by law, we disclaim liability for damages arising from your use of the Service.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('8. Indemnification'),
                const Text(
                  'You agree to indemnify, defend, and hold harmless EduMateAI and its affiliates from any claims or damages arising out of your use of the Service or violation of these Terms.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('9. Governing Law'),
                const Text(
                  'These Terms shall be governed by and construed in accordance with the laws of England and Wales, without regard to conflict of law principles.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('10. Changes to Terms'),
                const Text(
                  'We may update these Terms from time to time. We will notify you of significant changes through the Service or by email. '
                  'Your continued use after changes constitutes acceptance.\n',
                  style: _bodyStyle,
                ),

                const _SectionTitle('11. Contact Us'),
                const Text(
                  'If you have questions about these Terms, please contact us at support@edumateai.com.\n',
                  style: _bodyStyle,
                ),

                const SizedBox(height: 24),
                Center(
                  child: Text(
                    'Thank you for trusting EduMateAI with your learning journey!',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Helper widget for section titles
class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
          height: 1.3,
        ),
      ),
    );
  }
}

// Helper widget for bullet lists
class _BulletList extends StatelessWidget {
  final List<String> items;
  const _BulletList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '• ',
                      style: TextStyle(fontSize: 18),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: const TextStyle(fontSize: 16, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// Styles

const _bodyStyle = TextStyle(
  fontSize: 16,
  height: 1.5,
  color: Colors.black87,
);

const _subSectionStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  height: 1.4,
  color: Colors.black87,
);
