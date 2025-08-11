import 'package:flutter/material.dart';

// GCSE Biology
import 'biology/cell_biology_page.dart';
import 'biology/organisation_page.dart';
// Chemistry
import 'chemistry/atomic_structure_page.dart';
// Physics
import 'physics/energy_page.dart';

class SciencePage extends StatelessWidget {
  static const routeName = '/science';

  const SciencePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UK Science Modules')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🧬 GCSE Biology Section
            const Text('GCSE Biology', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCard(context, 'Cell Biology', Icons.bubble_chart, const CellBiologyPage()),
            _buildCard(context, 'Organisation', Icons.group_work, const OrganisationPage()),
            _buildCardPlaceholder('Infection and Response'),
            _buildCardPlaceholder('Bioenergetics'),

            const SizedBox(height: 24),

            // ⚗️ GCSE Chemistry
            const Text('GCSE Chemistry', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCard(context, 'Atomic Structure', Icons.science, const AtomicStructurePage()),
            _buildCardPlaceholder('The Periodic Table'),
            _buildCardPlaceholder('Bonding, Structure, and Properties'),
            _buildCardPlaceholder('Quantitative Chemistry'),

            const SizedBox(height: 24),

            // ⚡ GCSE Physics
            const Text('GCSE Physics', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCard(context, 'Energy', Icons.bolt, const EnergyPage()),
            _buildCardPlaceholder('Electricity'),
            _buildCardPlaceholder('Particle Model of Matter'),
            _buildCardPlaceholder('Forces'),

            const SizedBox(height: 24),

            // 🎓 A-Level Biology
            const Text('A-Level Biology', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCardPlaceholder('Biological Molecules'),
            _buildCardPlaceholder('Cells'),
            _buildCardPlaceholder('Genetic Information, Variation, and Relationships'),

            const SizedBox(height: 24),

            // 🧪 A-Level Chemistry
            const Text('A-Level Chemistry', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCardPlaceholder('Atomic Structure and Periodicity'),
            _buildCardPlaceholder('Amount of Substance'),
            _buildCardPlaceholder('Thermodynamics'),

            const SizedBox(height: 24),

            // 🚀 A-Level Physics
            const Text('A-Level Physics', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCardPlaceholder('Mechanics and Materials'),
            _buildCardPlaceholder('Electricity'),
            _buildCardPlaceholder('Nuclear Physics'),

            const SizedBox(height: 24),

            // ⚙️ Engineering Science (Vocational / BTEC / Foundation)
            const Text('Engineering Science', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _buildCardPlaceholder('Engineering Mathematics'),
            _buildCardPlaceholder('Materials Science'),
            _buildCardPlaceholder('Thermodynamics'),
            _buildCardPlaceholder('Mechanical Principles'),
            _buildCardPlaceholder('Electrical and Electronic Principles'),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // 📦 Reusable function for actual modules
  Widget _buildCard(BuildContext context, String title, IconData icon, Widget page) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.teal),
        title: Text(title),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      ),
    );
  }

  // 📝 Placeholder cards (no navigation yet)
  Widget _buildCardPlaceholder(String title) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.book_outlined, color: Colors.grey),
        title: Text(title, style: const TextStyle(color: Colors.black87)),
        subtitle: const Text('Coming Soon'),
        enabled: false,
      ),
    );
  }
}
