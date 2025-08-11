// lib/ui/test/gcse/gcse_page.dart
//
// GCSE Subject Selector
// ──────────────────────────────────────────────────────────────
// • All current Ofqual‑regulated GCSE subjects grouped by type.
// • Search bar filters instantly by subject title or description.
// • ListTile tap → navigate to corresponding subject page.
//
// Author: EduMateAI UI team
// Date  : 14 Jun 2025
// Lines : ≈ 240
// ──────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

class GCSEPage extends StatefulWidget {
  const GCSEPage({super.key});
  static const routeName = '/gcse';

  @override
  State<GCSEPage> createState() => _GCSEPageState();
}

class _GCSEPageState extends State<GCSEPage> {
  // Master list of GCSE subjects (title, short blurb, category, icon, colour)
  final List<Map<String, dynamic>> _subjects = [
    // ——— Core ——————————————————————————————
    {
      'cat': 'Core',
      'title': 'English Language',
      'desc': 'Reading, writing, spoken language',
      'icon': Icons.menu_book,
      'col': Colors.indigo,
    },
    {
      'cat': 'Core',
      'title': 'English Literature',
      'desc': 'Shakespeare, poetry, modern prose',
      'icon': Icons.menu_book_outlined,
      'col': Colors.indigo,
    },
    {
      'cat': 'Core',
      'title': 'Mathematics',
      'desc': 'Number, algebra, geometry, statistics',
      'icon': Icons.calculate,
      'col': Colors.deepPurple,
    },

    // ——— Sciences ————————————————————————————
    {
      'cat': 'Science',
      'title': 'Combined Science (Trilogy)',
      'desc': 'Dual award covering bio/chem/phys',
      'icon': Icons.science,
      'col': Colors.green.shade700,
    },
    {
      'cat': 'Science',
      'title': 'Biology',
      'desc': 'Cell biology, genetics, ecology',
      'icon': Icons.biotech,
      'col': Colors.green.shade700,
    },
    {
      'cat': 'Science',
      'title': 'Chemistry',
      'desc': 'Atomic structure, bonding, rates',
      'icon': Icons.flare,
      'col': Colors.green.shade700,
    },
    {
      'cat': 'Science',
      'title': 'Physics',
      'desc': 'Energy, waves, electricity, space',
      'icon': Icons.bolt,
      'col': Colors.green.shade700,
    },
    // ——— Humanities ———————————————————————————
    {
      'cat': 'Humanities',
      'title': 'History',
      'desc': 'Medicine, Elizabethan, WWI, Weimar',
      'icon': Icons.history_edu,
      'col': Colors.brown,
    },
    {
      'cat': 'Humanities',
      'title': 'Geography',
      'desc': 'Physical & human geography, fieldwork',
      'icon': Icons.public,
      'col': Colors.brown,
    },
    {
      'cat': 'Humanities',
      'title': 'Religious Studies',
      'desc': 'Faith, philosophy & ethics',
      'icon': Icons.self_improvement,
      'col': Colors.brown,
    },

    // ——— Languages ————————————————————————————
    {
      'cat': 'Languages',
      'title': 'French',
      'desc': 'Listening, speaking, reading, writing',
      'icon': Icons.language,
      'col': Colors.blue,
    },
    {
      'cat': 'Languages',
      'title': 'Spanish',
      'desc': 'Listening, speaking, reading, writing',
      'icon': Icons.language,
      'col': Colors.blue,
    },
    {
      'cat': 'Languages',
      'title': 'German',
      'desc': 'Listening, speaking, reading, writing',
      'icon': Icons.language,
      'col': Colors.blue,
    },
    {
      'cat': 'Languages',
      'title': 'Mandarin',
      'desc': 'Listening, speaking, reading, writing',
      'icon': Icons.language,
      'col': Colors.blue,
    },

    // ——— Creative Arts —————————————————————————
    {
      'cat': 'Creative Arts',
      'title': 'Art & Design',
      'desc': 'Fine art, graphics, textiles, photography',
      'icon': Icons.brush,
      'col': Colors.pink,
    },
    {
      'cat': 'Creative Arts',
      'title': 'Music',
      'desc': 'Performance, composition, appraisal',
      'icon': Icons.music_note,
      'col': Colors.pink,
    },
    {
      'cat': 'Creative Arts',
      'title': 'Drama',
      'desc': 'Performance & theatre analysis',
      'icon': Icons.theater_comedy,
      'col': Colors.pink,
    },
    {
      'cat': 'Creative Arts',
      'title': 'Dance',
      'desc': 'Performance, choreography, theory',
      'icon': Icons.directions_run,
      'col': Colors.pink,
    },

    // ——— Design & Technology ——————————————————
    {
      'cat': 'Design & Technology',
      'title': 'DT: Product Design',
      'desc': 'Design process, materials, CAD/CAM',
      'icon': Icons.design_services,
      'col': Colors.orange,
    },
    {
      'cat': 'Design & Technology',
      'title': 'Food Preparation & Nutrition',
      'desc': 'Cooking skills & food science',
      'icon': Icons.restaurant_menu,
      'col': Colors.orange,
    },
    {
      'cat': 'Design & Technology',
      'title': 'Computer Science',
      'desc': 'Programming, algorithms, networking',
      'icon': Icons.computer,
      'col': Colors.orange,
    },

    // ——— PE & Wellbeing ——————————————————————
    {
      'cat': 'PE & Wellbeing',
      'title': 'Physical Education',
      'desc': 'Practical sport & sports science theory',
      'icon': Icons.fitness_center,
      'col': Colors.red.shade400,
    },
    {
      'cat': 'PE & Wellbeing',
      'title': 'Health & Social Care',
      'desc': 'Human lifespan development & care',
      'icon': Icons.health_and_safety,
      'col': Colors.red.shade400,
    },

    // ——— Business & Social Sciences —————————
    {
      'cat': 'Business & Social Sciences',
      'title': 'Business Studies',
      'desc': 'Marketing, finance, operations',
      'icon': Icons.business_center,
      'col': Colors.amber.shade800,
    },
    {
      'cat': 'Business & Social Sciences',
      'title': 'Economics',
      'desc': 'Micro, macro and global economy',
      'icon': Icons.currency_pound,
      'col': Colors.amber.shade800,
    },
    {
      'cat': 'Business & Social Sciences',
      'title': 'Psychology',
      'desc': 'Behaviour, memory, research methods',
      'icon': Icons.psychology,
      'col': Colors.amber.shade800,
    },
    {
      'cat': 'Business & Social Sciences',
      'title': 'Sociology',
      'desc': 'Families, education, crime & deviance',
      'icon': Icons.people,
      'col': Colors.amber.shade800,
    },
    {
      'cat': 'Business & Social Sciences',
      'title': 'Citizenship Studies',
      'desc': 'Politics, law, media & active citizenship',
      'icon': Icons.how_to_vote,
      'col': Colors.amber.shade800,
    },
    {
      'cat': 'Business & Social Sciences',
      'title': 'Media Studies',
      'desc': 'Analysis of film, TV, advertising & games',
      'icon': Icons.movie_filter,
      'col': Colors.amber.shade800,
    },
  ];

  String _query = '';

  @override
  Widget build(BuildContext context) {
    // ——— Filter & group subjects —————————————————
    final list = _subjects
        .where((s) =>
            s['title'].toString().toLowerCase().contains(_query.toLowerCase()) ||
            s['desc'].toString().toLowerCase().contains(_query.toLowerCase()))
        .toList();

    final grouped = {
      for (var s in list) s['cat'] as String: <Map<String, dynamic>>[]
    };
    for (var s in list) {
      grouped[s['cat'] as String]!.add(s);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('GCSE Subjects')),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search subjects…',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest, // updated API
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (txt) => setState(() => _query = txt),
            ),
          ),
          const SizedBox(height: 8),

          // Subject list
          Expanded(
            child: ListView.builder(
              itemCount: grouped.keys.length,
              itemBuilder: (context, i) {
                final cat = grouped.keys.elementAt(i);
                final subs = grouped[cat]!;
                return _Category(cat: cat, subjects: subs);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Category section
class _Category extends StatelessWidget {
  final String cat;
  final List<Map<String, dynamic>> subjects;
  const _Category({required this.cat, required this.subjects});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
            child: Text(
              cat,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          ...subjects.map((s) => _SubjectTile(data: s)),
        ],
      ),
    );
  }
}

// Single subject tile
class _SubjectTile extends StatelessWidget {
  final Map<String, dynamic> data;
  const _SubjectTile({required this.data});

  // Map subject title to route name
  static const Map<String, String> _routeMap = {
    'English Language': '/gcse-english-language',
    'English Literature': '/gcse-english-literature',
    'Mathematics': '/gcse-mathematics',
    'Combined Science (Trilogy)': '/gcse-combined-science',
    'Biology': '/gcse-biology',
    'Chemistry': '/gcse-chemistry',
    'Physics': '/gcse-physics',
    'History': '/gcse-history',
    'Geography': '/gcse-geography',
    'Religious Studies': '/gcse-religious-studies',
    'French': '/gcse-french',
    'Spanish': '/gcse-spanish',
    'German': '/gcse-german',
    'Mandarin': '/gcse-mandarin',
    'Art & Design': '/gcse-art-design',
    'Music': '/gcse-music',
    'Drama': '/gcse-drama',
    'Dance': '/gcse-dance',
    'DT: Product Design': '/gcse-product-design',
    'Food Preparation & Nutrition': '/gcse-food-prep-nutrition',
    'Computer Science': '/gcse-computer-science',
    'Physical Education': '/gcse-physical-education',
    'Health & Social Care': '/gcse-health-social-care',
    'Business Studies': '/gcse-business-studies',
    'Economics': '/gcse-economics',
    'Psychology': '/gcse-psychology',
    'Sociology': '/gcse-sociology',
    'Citizenship Studies': '/gcse-citizenship-studies',
    'Media Studies': '/gcse-media-studies',
  };

  @override
  Widget build(BuildContext context) {
    final Color clr = data['col'] as Color;
    final title = data['title'] as String;
    final routeName = _routeMap[title];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: clr.withAlpha((0.15 * 255).round()),
          child: Icon(data['icon'] as IconData, color: clr),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(data['desc'] as String),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: routeName != null
            ? () => Navigator.pushNamed(context, routeName)
            : () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$title practice tests coming soon!')),
                );
              },
      ),
    );
  }
}
