// lib/ui/support/about_page.dart
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  static const routeName = '/about';

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    final schemeColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About EduMateAI'),
        backgroundColor: schemeColor,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome to EduMateAI',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(color: schemeColor, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your AI‑powered partner for GCSE, A‑Level and lifelong learning.',
                style: TextStyle(fontSize: 17, height: 1.5),
              ),
              const SizedBox(height: 24),

              const SectionHeader('Our Mission'),
              const Text(
                'To democratise personalised education by blending cutting‑edge artificial intelligence with proven pedagogy — empowering every learner to achieve their fullest potential.',
                style: TextStyle(fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 20),

              const SectionHeader('Our Story'),
              const Text(
                'Founded in 2025 by a team of educators and engineers from Cambridge and Imperial College London, EduMateAI began as a research project exploring how GPT‑style models could close revision gaps for GCSE students. '
                'Following promising pilot results (average grade uplift of 18 %), the project secured seed funding and has since expanded to serve over 50 000 learners across the UK, Europe and the Commonwealth.',
                style: TextStyle(fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 20),

              const SectionHeader('What Makes Us Different'),
              const Bullet('Conversational AI that adapts to your pace and style.'),
              const Bullet('Smart flashcards powered by evidence‑based spaced repetition.'),
              const Bullet('Snap‑to‑solve camera: photograph homework questions for guided help.'),
              const Bullet('Curriculum‑aligned content covering AQA, OCR & Edexcel.'),
              const Bullet('Actionable analytics that turn data into daily study goals.'),
              const SizedBox(height: 24),

              const SectionHeader('Under the Hood'),
              Row(
                children: const [
                  Expanded(
                    child: CardTile(
                      icon: Icons.memory,
                      title: 'LLM‑Core',
                      body: 'Powered by OpenAI & on‑device language models for offline prompts.',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CardTile(
                      icon: Icons.photo_camera,
                      title: 'Vision',
                      body: 'OCR & Mathpix‑style parsing for handwritten and typed questions.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(
                    child: CardTile(
                      icon: Icons.schedule,
                      title: 'Spaced Rep.',
                      body: 'SM‑2 algorithm tuned with cognitive‑science research.',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: CardTile(
                      icon: Icons.lock,
                      title: 'Privacy‑first',
                      body: 'End‑to‑end encryption & GDPR compliance out‑of‑the‑box.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              const SectionHeader('2025–2026 Roadmap'),
              const Bullet('🔜  Q3 2025: Adaptive exam‑paper generator.'),
              const Bullet('🔜  Q4 2025: Group collaboration & live tutor dashboard.'),
              const Bullet('🚀  2026: AR lab simulations for GCSE Science.'),
              const Bullet('🚀  2026: B2B API for schools and publishers.'),
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: schemeColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.eco, color: schemeColor, size: 36),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'EduMateAI is committed to ethical AI. We source green cloud compute, follow the Children’s Code, and partner with accessibility charities.',
                        style: TextStyle(fontSize: 15, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              const SectionHeader('Leadership Team'),
              _teamRow(
                img: 'assets/team/alex_ceo.png',
                name: 'Alex Johnson',
                role: 'Chief Executive Officer',
                bio: 'Ed‑tech advocate with 10 years at Pearson & ex‑teacher in London.',
              ),
              const SizedBox(height: 6),
              _teamRow(
                img: 'assets/team/sophia_cto.png',
                name: 'Sophia Lee',
                role: 'Chief Technology Officer',
                bio: 'PhD in Machine Learning, published 20+ papers on educational AI.',
              ),
              const SizedBox(height: 6),
              _teamRow(
                img: 'assets/team/mohammed_cpo.png',
                name: 'Mohammed Patel',
                role: 'Chief Product Officer',
                bio: 'Former product lead at Duolingo; passionate about UX for learners.',
              ),
              const SizedBox(height: 24),

              const SectionHeader('Follow Us'),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(FontAwesomeIcons.instagram, size: 28, color: Color(0xFFE1306C)), // Instagram pink
                  const SizedBox(width: 20),
                  Icon(FontAwesomeIcons.twitter, size: 28, color: Color(0xFF1DA1F2)), // Twitter blue
                  const SizedBox(width: 20),
                  Icon(FontAwesomeIcons.facebook, size: 28, color: Color(0xFF1877F2)), // Facebook blue
                  const SizedBox(width: 20),
                  Icon(FontAwesomeIcons.linkedin, size: 28, color: Color(0xFF0A66C2)), // LinkedIn blue
                  const SizedBox(width: 20),
                  Icon(FontAwesomeIcons.youtube, size: 28, color: Color(0xFFFF0000)), // YouTube red
                ],
              ),

              const SizedBox(height: 40),

              Center(
                child: Text(
                  '© $year EduMateAI Ltd  •  Registered in England & Wales 14332211',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _teamRow({
    required String img,
    required String name,
    required String role,
    required String bio,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage(img),
          radius: 28,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),
              Text(role,
                  style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 4),
              Text(bio, style: const TextStyle(fontSize: 14, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}

// ───── reusable section header ─────
class SectionHeader extends StatelessWidget {
  final String text;
  const SectionHeader(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
      );
}

class Bullet extends StatelessWidget {
  final String text;
  const Bullet(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}

class CardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  const CardTile(
      {required this.icon, required this.title, required this.body, super.key});

  @override
  Widget build(BuildContext context) {
    final col = Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: col.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: col, size: 32),
          const SizedBox(height: 10),
          Text(title,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(body, style: const TextStyle(fontSize: 14, height: 1.4)),
        ],
      ),
    );
  }
}
