import 'package:flutter/material.dart';
import 'gcse/gcse_page.dart'; // Make sure this path is correct in your project

class TestPage extends StatefulWidget {
  const TestPage({super.key});
  static const routeName = '/test';

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  final List<Map<String, dynamic>> _exams = [
    {
      'cat': 'UK Secondary',
      'title': 'GCSE',
      'desc': 'General Certificate of Secondary Education (age 14‑16)',
      'icon': Icons.book_outlined,
      'color': Colors.indigo,
    },
    {
      'cat': 'UK Secondary',
      'title': 'IGCSE',
      'desc': 'International GCSE (Cambridge / Edexcel)',
      'icon': Icons.public,
      'color': Colors.indigo,
    },
    {
      'cat': 'UK Secondary',
      'title': '11+ Entrance',
      'desc': 'Grammar & independent school entry (age 11)',
      'icon': Icons.school,
      'color': Colors.teal,
    },
    {
      'cat': 'UK Secondary',
      'title': '13+ Common Entrance',
      'desc': 'Prep‑school exam for senior school admission',
      'icon': Icons.school,
      'color': Colors.teal,
    },
    {
      'cat': 'UK Post‑16',
      'title': 'A‑Level',
      'desc': 'Advanced Level qualifications (age 16‑18)',
      'icon': Icons.auto_stories,
      'color': Colors.deepPurple,
    },
    {
      'cat': 'UK Post‑16',
      'title': 'AS‑Level',
      'desc': 'One‑year Advanced Subsidiary qualification',
      'icon': Icons.auto_stories,
      'color': Colors.deepPurple,
    },
    {
      'cat': 'UK Post‑16',
      'title': 'BTEC National',
      'desc': 'Vocational Pearson BTEC Level 3 Diplomas',
      'icon': Icons.settings,
      'color': Colors.orange.shade700,
    },
    {
      'cat': 'UK Post‑16',
      'title': 'Functional Skills',
      'desc': 'Essential Maths & English for adults / apprentices',
      'icon': Icons.calculate,
      'color': Colors.orange.shade700,
    },
    {
      'cat': 'International School',
      'title': 'IB Diploma',
      'desc': 'International Baccalaureate (DP, age 16‑19)',
      'icon': Icons.language,
      'color': Colors.blue,
    },
    {
      'cat': 'International School',
      'title': 'AP Exams',
      'desc': 'US College Board Advanced Placement tests',
      'icon': Icons.star,
      'color': Colors.blue,
    },
    {
      'cat': 'International School',
      'title': 'SAT',
      'desc': 'Scholastic Assessment Test (US university entry)',
      'icon': Icons.school_outlined,
      'color': Colors.blue,
    },
    {
      'cat': 'Language & Proficiency',
      'title': 'IELTS',
      'desc': 'International English Language Testing System',
      'icon': Icons.record_voice_over,
      'color': Colors.green.shade700,
    },
    {
      'cat': 'Language & Proficiency',
      'title': 'TOEFL',
      'desc': 'Test of English as a Foreign Language',
      'icon': Icons.record_voice_over,
      'color': Colors.green.shade700,
    },
    {
      'cat': 'Language & Proficiency',
      'title': 'Duolingo English Test',
      'desc': 'Online proficiency test accepted by 4000+ institutions',
      'icon': Icons.smartphone,
      'color': Colors.green.shade700,
    },
    {
      'cat': 'Professional & Other',
      'title': 'Cisco CCNA',
      'desc': 'Networking Associate certification',
      'icon': Icons.router,
      'color': Colors.red.shade400,
    },
    {
      'cat': 'Professional & Other',
      'title': 'CompTIA A+',
      'desc': 'IT support & troubleshooting fundamentals',
      'icon': Icons.computer,
      'color': Colors.red.shade400,
    },
    {
      'cat': 'Professional & Other',
      'title': 'PMP',
      'desc': 'Project Management Professional exam (PMI)',
      'icon': Icons.timeline,
      'color': Colors.red.shade400,
    },
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _exams
        .where((e) =>
            e['title'].toString().toLowerCase().contains(_query.toLowerCase()) ||
            e['desc'].toString().toLowerCase().contains(_query.toLowerCase()))
        .toList();

    final categories = {
      for (var e in filtered) e['cat'] as String: <Map<String, dynamic>>[]
    };
    for (var e in filtered) {
      categories[e['cat'] as String]!.add(e);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Exam'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search exams...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (text) => setState(() => _query = text),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: categories.keys.length,
              itemBuilder: (context, catIndex) {
                final catName = categories.keys.elementAt(catIndex);
                final examsInCat = categories[catName]!;

                return _CategorySection(
                  category: catName,
                  exams: examsInCat,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────
// Category section
class _CategorySection extends StatelessWidget {
  final String category;
  final List<Map<String, dynamic>> exams;
  const _CategorySection({required this.category, required this.exams});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 12, 8, 6),
          child: Text(
            category,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
        ),
        ...exams.map((exam) => _ExamTile(data: exam)),
      ],
    );
  }
}

// ──────────────────────────────────────────────────────────────
// Single tile component
class _ExamTile extends StatelessWidget {
  final Map<String, dynamic> data;
  const _ExamTile({required this.data});

  void _navigateToExam(BuildContext context) {
    switch (data['title']) {
      case 'GCSE':
        Navigator.pushNamed(context, GCSEPage.routeName);
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${data['title']} test flow coming soon!'),
            duration: const Duration(seconds: 2),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color iconColor = data['color'] as Color;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: iconColor.withAlpha((0.15 * 255).round()),
          child: Icon(data['icon'] as IconData, color: iconColor),
        ),
        title: Text(
          data['title'] as String,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(data['desc'] as String),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => _navigateToExam(context),
      ),
    );
  }
}
