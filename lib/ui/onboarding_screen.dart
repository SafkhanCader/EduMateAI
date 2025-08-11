import 'package:flutter/material.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  static const routeName = '/onboarding';
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _current = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const _GraduatePage(),
      const _FeaturePage(),
      const _PrivacyPage(),
    ];
  }

  void _next() {
    if (_current < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, LoginScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        onPageChanged: (i) => setState(() => _current = i),
        itemCount: _pages.length,
        itemBuilder: (_, i) => _pages[i],
      ),
      bottomSheet: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: List.generate(
                _pages.length,
                (i) => Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == _current
                        ? theme.colorScheme.primary
                        : theme.colorScheme.primary.withAlpha(76),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: _next,
              child: Text(
                _current < _pages.length - 1 ? 'Next' : 'Get Started',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GraduatePage extends StatelessWidget {
  const _GraduatePage();

  @override
  Widget build(BuildContext context) {
    final txt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 1200),
            curve: Curves.elasticOut,
            builder: (_, value, child) =>
                Transform.scale(scale: value, child: child),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Column(
                  children: [
                    Icon(Icons.person, size: 60, color: Colors.teal),
                    Icon(Icons.school, size: 50, color: Colors.orange),
                  ],
                ),
                SizedBox(width: 30),
                Icon(Icons.emoji_events, size: 70, color: Colors.amber),
                SizedBox(width: 30),
                Column(
                  children: [
                    Icon(Icons.person_outline, size: 60, color: Colors.teal),
                    Icon(Icons.school, size: 50, color: Colors.orange),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Text('Welcome to EduMateAI',
              style: txt.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(
            'Your AI‑powered study companion.',
            style: txt.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _FeaturePage extends StatefulWidget {
  const _FeaturePage();

  @override
  State<_FeaturePage> createState() => _FeaturePageState();
}

class _FeaturePageState extends State<_FeaturePage> {
  final List<double> _offsets = [-1, -1, -1];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200),
        () => setState(() => _offsets[0] = 0));
    Future.delayed(const Duration(milliseconds: 450),
        () => setState(() => _offsets[1] = 0));
    Future.delayed(const Duration(milliseconds: 700),
        () => setState(() => _offsets[2] = 0));
  }

  @override
  Widget build(BuildContext context) {
    final txt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: const Duration(milliseconds: 800),
            builder: (_, value, child) =>
                Opacity(opacity: value, child: child),
            child: const Icon(Icons.lightbulb, size: 80, color: Colors.deepPurple),
          ),
          const SizedBox(height: 30),
          Text('How it works',
              style: txt.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          const SizedBox(height: 30),
          _slideCard(
            index: 0,
            icon: Icons.chat_bubble_outline,
            title: 'Chat',
            subtitle: 'Ask anything, anytime',
            color: Colors.indigo,
          ),
          _slideCard(
            index: 1,
            icon: Icons.photo_camera_front,
            title: 'Scan',
            subtitle: 'Snap questions & get answers',
            color: Colors.deepPurple,
          ),
          _slideCard(
            index: 2,
            icon: Icons.fact_check,
            title: 'Test',
            subtitle: 'Take mini‑mocks & quizzes',
            color: Colors.green,
          ),
        ],
      ),
    );
  }

  Widget _slideCard({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return AnimatedSlide(
      offset: Offset(_offsets[index], 0),
      curve: Curves.easeOutBack,
      duration: const Duration(milliseconds: 600),
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withAlpha(76),
            child: Icon(icon, color: color),
          ),
          title:
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
        ),
      ),
    );
  }
}

class _PrivacyPage extends StatelessWidget {
  const _PrivacyPage();

  @override
  Widget build(BuildContext context) {
    final txt = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Pulse(
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.teal.withAlpha(76),
              child: const Icon(Icons.lock_outline, size: 60, color: Colors.teal),
            ),
          ),
          const SizedBox(height: 40),
          Text('Privacy & Permissions',
              style: txt.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(
            'Your data stays secure. We only ask for permissions we truly need.',
            style: txt.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class Pulse extends StatefulWidget {
  final Widget child;
  const Pulse({super.key, required this.child});

  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(begin: .9, end: 1.05).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
      ),
      child: widget.child,
    );
  }
}
