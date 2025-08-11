// lib/ui/science/biology/cell_biology_page.dart

import 'package:flutter/material.dart';

class CellBiologyPage extends StatelessWidget {
  const CellBiologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GCSE: Cell Biology'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('📘 Introduction',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Cell Biology explores the microscopic building blocks of life. '
                'You’ll learn how cells function, reproduce, and interact to form '
                'tissues, organs, and whole organisms.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'This module covers the AQA, OCR, and Edexcel GCSE specifications '
                'for Cell Biology. Pay attention to the distinctions between '
                'prokaryotic and eukaryotic cells, organelle function, '
                'cell division, and transport mechanisms.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),

              // Section 2: Learning Outcomes
              const Text('🎯 Learning Outcomes',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildOutcome('Identify the differences between prokaryotic and eukaryotic cells.'),
              _buildOutcome('Explain the functions of key organelles.'),
              _buildOutcome('Describe the phases of mitosis.'),
              _buildOutcome('Outline the processes of diffusion, osmosis, and active transport.'),
              _buildOutcome('Evaluate the potential applications and ethical issues of stem cells.'),
              const SizedBox(height: 24),

              // Section 3: Detailed Syllabus Topics
              const Text('📖 Detailed Syllabus',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),

              // 3.1 Cell Structure
              const Text('3.1 Cell Structure',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildBullet('Prokaryotic vs eukaryotic cells'),
              _buildSubBullet('Absence/presence of nucleus'),
              _buildSubBullet('Cell wall composition'),
              _buildSubBullet('Size differences (μm range)'),
              const SizedBox(height: 12),
              _buildBullet('Organelles and their functions'),
              _buildSubBullet('Nucleus: genetic control'),
              _buildSubBullet('Mitochondria: ATP production'),
              _buildSubBullet('Ribosomes: protein synthesis'),
              _buildSubBullet('Chloroplasts (plants): photosynthesis'),
              _buildSubBullet('Cell membrane: selective barrier'),
              _buildSubBullet('Vacuoles and cytoplasm'),
              const SizedBox(height: 24),

              // 3.2 Microscopy
              const Text('3.2 Microscopy',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildBullet('Light microscope: advantages & limitations'),
              _buildBullet('Electron microscope: TEM vs SEM'),
              _buildBullet('Calculating magnification: m = I / O'),
              _buildBullet('Measuring cell size: using scale bars'),
              _buildBullet('Preparing slides: staining techniques'),
              const SizedBox(height: 24),

              // 3.3 Cell Division
              const Text('3.3 Cell Division',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildBullet('Cell cycle phases: G1, S, G2, M'),
              _buildBullet('Mitosis stages: prophase, metaphase, anaphase, telophase'),
              _buildBullet('Purpose: growth, repair, asexual reproduction'),
              _buildBullet('Chromosome number constant during mitosis'),
              _buildBullet('Cancer as uncontrolled cell division'),
              const SizedBox(height: 24),

              // 3.4 Stem Cells
              const Text('3.4 Stem Cells',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildBullet('Types: embryonic, adult, plant meristem'),
              _buildBullet('Potency: totipotent, pluripotent, multipotent'),
              _buildBullet('Therapeutic uses: regenerative medicine'),
              _buildBullet('Ethical considerations & controversies'),
              _buildBullet('Stem cell research regulations in the UK'),
              const SizedBox(height: 24),

              // 3.5 Transport in Cells
              const Text('3.5 Transport in Cells',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              _buildBullet('Diffusion: net movement down concentration gradient'),
              _buildSubBullet('Examples: gas exchange in lungs'),
              _buildBullet('Osmosis: water potential concepts'),
              _buildSubBullet('Plasmolysis in plant cells'),
              _buildBullet('Active transport: energy-dependent'),
              _buildSubBullet('Sodium-potassium pump in nerve cells'),
              const SizedBox(height: 24),

              // Section 4: Revision Tables
              const Text('📊 Revision Tables',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildRevisionTable(),
              const SizedBox(height: 24),

              // Section 5: Interactive Diagrams (Placeholder)
              const Text('🔬 Interactive Diagrams',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.teal),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.teal.shade50,
                ),
                child: const Center(
                  child: Text(
                    '🔍 [Interactive cell diagram goes here]',
                    style: TextStyle(color: Colors.teal),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Section 7: Practice Questions
              const Text('📝 Practice Questions',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildQuestion('1. Compare prokaryotic and eukaryotic cells.'),
              _buildQuestion('2. Outline the steps of mitosis and its significance.'),
              _buildQuestion('3. Explain how osmosis works in plant cells.'),
              _buildQuestion('4. Discuss the ethical issues surrounding stem cell research.'),
              _buildQuestion('5. Describe the function of the cell membrane.'),
              _buildQuestion('6. Calculate the real size of a cell from an image (given scale bar).'),
              _buildQuestion('7. Explain how specialised cells are adapted to their functions.'),

              const SizedBox(height: 24),

              // Section 8: Flashcard Carousel (Placeholder)
              const Text('📇 Flashcards Preview',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(5, (i) {
                    return Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(child: Text('Card ${i + 1}')),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 24),

              // Section 9: Revision Tips
              const Text('💡 Top Revision Tips',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _buildTip('Make labelled sketches of cell organelles each day.'),
              _buildTip('Use mnemonics to remember the order of mitosis stages.'),
              _buildTip('Teach a classmate – explain diffusion and osmosis in your own words.'),
              _buildTip('Complete past paper questions under timed conditions.'),
              _buildTip('Review flashcards daily to reinforce memory.'),

              const SizedBox(height: 32),

              // Section 10: Self-Assessment Quiz (Placeholder)
              const Text('✅ Self-Assessment Quiz',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  border: Border.all(color: Colors.teal),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    '[Quiz widget goes here]',
                    style: TextStyle(color: Colors.teal),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOutcome(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.teal, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 20, height: 1.5)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildSubBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('– ', style: TextStyle(fontSize: 18, height: 1.5)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  Widget _buildQuestion(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.orange, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildRevisionTable() {
    return Table(
      border: TableBorder.all(color: Colors.teal),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(3),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.teal.shade100),
          children: const [
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Term', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Definition', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        _buildTableRow('Prokaryotic Cell', 'A cell without a nucleus, e.g., bacteria.'),
        _buildTableRow('Eukaryotic Cell', 'A cell with a nucleus, e.g., plant and animal cells.'),
        _buildTableRow('Mitosis', 'Process of cell division producing two identical daughter cells.'),
        _buildTableRow('Diffusion', 'Movement of particles from high to low concentration.'),
        _buildTableRow('Osmosis', 'Diffusion of water through a partially permeable membrane.'),
      ],
    );
  }

  TableRow _buildTableRow(String term, String definition) {
    return TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.all(6),
          child: Text(term, style: const TextStyle(fontSize: 16)),
        ),
        Padding(
          padding: const EdgeInsets.all(6),
          child: Text(definition, style: const TextStyle(fontSize: 16)),
        ),
      ],
    );
  }
}
