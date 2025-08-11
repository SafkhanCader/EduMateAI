import 'package:flutter/material.dart';

class SciencePage extends StatelessWidget {
  static const routeName = '/science';

  const SciencePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GCSE Science Modules'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Biology',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildModuleCard('Cell Biology', 'Structure, mitosis, transport'),
            _buildModuleCard('Organisation', 'Digestive system, heart, enzymes'),
            _buildModuleCard('Infection & Response', 'Pathogens, immunity, antibiotics'),
            _buildModuleCard('Bioenergetics', 'Photosynthesis, respiration'),

            const SizedBox(height: 24),
            const Text(
              'Chemistry',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildModuleCard('Atomic Structure', 'Atoms, isotopes, periodic table'),
            _buildModuleCard('Bonding & Structure', 'Ionic, covalent, metallic bonding'),
            _buildModuleCard('Quantitative Chemistry', 'Calculations, yields, moles'),
            _buildModuleCard('Chemical Changes', 'Reactions, electrolysis, reactivity'),

            const SizedBox(height: 24),
            const Text(
              'Physics',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _buildModuleCard('Energy', 'Energy stores, transfers, efficiency'),
            _buildModuleCard('Electricity', 'Circuits, resistance, power'),
            _buildModuleCard('Forces', 'Motion, Newton’s laws, momentum'),
            _buildModuleCard('Waves', 'Properties, electromagnetic spectrum'),

            const SizedBox(height: 40),
            Center(
              child: Text(
                'Tap a module to begin learning',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(String title, String subtitle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.science_outlined, color: Colors.teal),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // You can navigate to a detail page if needed
        },
      ),
    );
  }
}
