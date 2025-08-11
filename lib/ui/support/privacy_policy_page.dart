// lib/ui/support/privacy_policy_page.dart
import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  static const routeName = '/privacy';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _SectionTitle('Privacy Policy'),
                SizedBox(height: 12),
                _BodyText(
                  'Effective Date: June 14, 2025\n\n'
                  'EduMateAI ("we," "us," or "our") respects your privacy and is committed to protecting your personal information. '
                  'This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our service. '
                  'Please read it carefully to understand our views and practices regarding your personal data and how we will treat it.\n',
                ),

                _SectionTitle('1. Information We Collect'),
                _SubSectionTitle('1.1 Personal Information'),
                _BodyText(
                  'When you create an account or use our services, we may collect personal information that can identify you, such as:\n',
                ),
                _BulletList(items: [
                  'Name',
                  'Email address',
                  'Phone number',
                  'Profile picture',
                  'Payment information (if applicable)',
                ]),

                _SubSectionTitle('1.2 Usage Data'),
                _BodyText(
                  'We collect information about how you interact with the Service, including:\n',
                ),
                _BulletList(items: [
                  'Device information (type, operating system)',
                  'IP address',
                  'Browser type',
                  'Pages visited',
                  'Time and duration of visits',
                  'Search queries',
                ]),

                _SectionTitle('2. How We Use Your Information'),
                _BodyText(
                  'We use the information we collect for various purposes, including to:\n',
                ),
                _BulletList(items: [
                  'Provide, operate, and maintain the Service',
                  'Improve and personalize your experience',
                  'Communicate with you, including customer support',
                  'Send promotional materials and updates (with your consent)',
                  'Monitor usage and detect fraud or abuse',
                  'Comply with legal obligations',
                ]),

                _SectionTitle('3. Information Sharing and Disclosure'),
                _BodyText(
                  'We do not sell or rent your personal information to third parties. However, we may share your information in the following circumstances:\n',
                ),
                _BulletList(items: [
                  'With service providers who perform services on our behalf',
                  'To comply with legal obligations or respond to lawful requests',
                  'To protect and defend our rights and property',
                  'In the event of a merger, acquisition, or sale of assets',
                ]),

                _SectionTitle('4. Data Security'),
                _BodyText(
                  'We implement appropriate technical and organizational measures to protect your personal data from unauthorized access, disclosure, alteration, and destruction. '
                  'Despite our efforts, no method of transmission over the Internet or electronic storage is 100% secure.\n',
                ),

                _SectionTitle('5. Your Rights'),
                _SubSectionTitle('5.1 Access and Correction'),
                _BodyText(
                  'You have the right to access, update, or correct your personal information at any time via your account settings or by contacting us.\n',
                ),
                _SubSectionTitle('5.2 Data Deletion'),
                _BodyText(
                  'You may request that we delete your personal data, subject to legal and operational limitations.\n',
                ),
                _SubSectionTitle('5.3 Data Portability'),
                _BodyText(
                  'You can request a copy of your personal data in a portable format for your use.\n',
                ),

                _SectionTitle('6. Cookies and Tracking Technologies'),
                _BodyText(
                  'We use cookies and similar tracking technologies to track activity on our Service and hold certain information. Cookies help us improve your experience by remembering preferences and usage.\n',
                ),
                _BodyText(
                  'You can control cookies through your browser settings but disabling cookies may affect functionality.\n',
                ),

                _SectionTitle('7. Children’s Privacy'),
                _BodyText(
                  'Our Service is not intended for children under 13. We do not knowingly collect personal information from children under 13. '
                  'If we become aware that we have collected personal data from a child under 13, we will take steps to delete it.\n',
                ),

                _SectionTitle('8. International Data Transfers'),
                _BodyText(
                  'Your information may be processed and stored outside your country of residence. We take appropriate safeguards to ensure your data protection rights are respected.\n',
                ),

                _SectionTitle('9. Changes to This Privacy Policy'),
                _BodyText(
                  'We may update this Privacy Policy from time to time. We will notify you of any material changes by posting the new Privacy Policy on this page and, if appropriate, via email.\n',
                ),

                _SectionTitle('10. Contact Us'),
                _BodyText(
                  'If you have questions or concerns about this Privacy Policy, please contact us at support@edumateai.com.\n',
                ),

                SizedBox(height: 24),
                Center(
                  child: Text(
                    'Thank you for trusting EduMateAI with your privacy!',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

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
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
          height: 1.3,
        ),
      ),
    );
  }
}

class _SubSectionTitle extends StatelessWidget {
  final String text;
  const _SubSectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          height: 1.3,
        ),
      ),
    );
  }
}

class _BodyText extends StatelessWidget {
  final String text;
  const _BodyText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Colors.black87,
        ),
      ),
    );
  }
}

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
                    const Text('• ', style: TextStyle(fontSize: 18)),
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
