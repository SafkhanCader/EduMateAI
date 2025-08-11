import 'package:flutter/material.dart';
import 'dart:async';

class FlashcardsPage extends StatefulWidget {
  static const routeName = '/flashcards';
  const FlashcardsPage({super.key});

  @override
  State<FlashcardsPage> createState() => _FlashcardsPageState();
}

class _FlashcardsPageState extends State<FlashcardsPage> {
  // ─── Demo decks (≥5 flashcards, ≥10 questions total) ──────────
  final _decks = <FlashDeck>[
    FlashDeck(
      title: 'GCSE Biology – Cells',
      color: Colors.green,
      questions: [
        Fq(
          q: 'Which organelle controls cell activities?',
          opts: ['Mitochondria', 'Nucleus', 'Ribosome', 'Chloroplast'],
          correct: 1,
        ),
        Fq(
          q: 'Site of aerobic respiration?',
          opts: ['Golgi', 'Cell wall', 'Mitochondria', 'Lysosome'],
          correct: 2,
        ),
      ],
    ),
    FlashDeck(
      title: 'Chemistry – Atoms',
      color: Colors.blue,
      questions: [
        Fq(
          q: 'Relative charge of an electron?',
          opts: ['+1', '-1', '0', '+2'],
          correct: 1,
        ),
        Fq(
          q: 'Mass number equals?',
          opts: ['Protons', 'Neutrons', 'Protons+Neutrons', 'Electrons'],
          correct: 2,
        ),
      ],
    ),
    FlashDeck(
      title: 'Physics – Energy',
      color: Colors.deepOrange,
      questions: [
        Fq(
          q: 'Unit of Energy?',
          opts: ['Newton', 'Watt', 'Joule', 'Pascal'],
          correct: 2,
        ),
        Fq(
          q: 'KE formula?',
          opts: ['½ mv²', 'mg h', 'm v', 'ρgh'],
          correct: 0,
        ),
      ],
    ),
    FlashDeck(
      title: 'Maths – Algebra',
      color: Colors.purple,
      questions: [
        Fq(
          q: 'Solve: 2x = 10',
          opts: ['2', '4', '5', '10'],
          correct: 2,
        ),
        Fq(
          q: 'Expand: (x+3)(x-3)',
          opts: ['x²-9', 'x²+6x+9', 'x²-6x+9', 'x²-3'],
          correct: 0,
        ),
      ],
    ),
    FlashDeck(
      title: 'Geography – Climate',
      color: Colors.teal,
      questions: [
        Fq(
          q: 'Main gas causing greenhouse effect?',
          opts: ['O₂', 'CO₂', 'N₂', 'Ar'],
          correct: 1,
        ),
        Fq(
          q: 'El Niño occurs in which ocean?',
          opts: ['Atlantic', 'Pacific', 'Indian', 'Arctic'],
          correct: 1,
        ),
      ],
    ),
  ];

  // ─── State ────────────────────────────────────────────────────
  int _deckIdx = 0;
  int _qIdx = 0;
  int _score = 0;
  int? _selected; // currently tapped option
  bool _locked = false; // prevents multiple taps

  FlashDeck get deck => _decks[_deckIdx];
  Fq get fq => deck.questions[_qIdx];

  // ─── Actions ─────────────────────────────────────────────────
  void _select(int i) {
    if (_locked) return;
    setState(() {
      _selected = i;
      _locked = true;
      if (i == fq.correct) _score++;
    });
    // Advance after delay
    Timer(const Duration(seconds: 1), _next);
  }

  void _next() {
    if (!mounted) return;
    setState(() {
      _selected = null;
      _locked = false;
      if (_qIdx < deck.questions.length - 1) {
        _qIdx++;
      } else {
        _showResult();
      }
    });
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Deck Complete'),
        content: Text(
            'You scored $_score / ${deck.questions.length} on "${deck.title}".'),
        actions: [
          TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _qIdx = 0;
                  _score = 0;
                });
              },
              child: const Text('Retry')),
          ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // back to previous screen
              },
              child: const Text('Done')),
        ],
      ),
    );
  }

  void _pickDeck() {
    showModalBottomSheet(
      context: context,
      builder: (_) => ListView(
        children: [
          const ListTile(
            title:
                Text('Select Deck', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ..._decks.asMap().entries.map((e) {
            final idx = e.key;
            final d = e.value;
            return ListTile(
              leading: CircleAvatar(backgroundColor: d.color),
              title: Text(d.title),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  _deckIdx = idx;
                  _qIdx = 0;
                  _score = 0;
                  _selected = null;
                  _locked = false;
                });
              },
            );
          }),
        ],
      ),
    );
  }

  // ─── UI ───────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final progress = (_qIdx + 1) / deck.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcards Quiz'),
        actions: [
          IconButton(onPressed: _pickDeck, icon: const Icon(Icons.menu_book)),
        ],
      ),
      body: Column(
        children: [
          // Deck carousel header
          SizedBox(
            height: 110,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _decks.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (c, i) => GestureDetector(
                onTap: () => setState(() {
                  _deckIdx = i;
                  _qIdx = 0;
                  _score = 0;
                  _selected = null;
                  _locked = false;
                }),
                child: Container(
                  width: 160,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _decks[i]
                        .color
                        .withAlpha(i == _deckIdx ? 230 : 100),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_decks[i].title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold)),
                      const Spacer(),
                      Text('${_decks[i].questions.length} Qs',
                          style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Question card
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: deck.color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                fq.q,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Options
          ...fq.opts.asMap().entries.map((e) {
            final idx = e.key;
            final txt = e.value;
            Color tileColor() {
              if (_selected == null) return Colors.white;
              if (idx == fq.correct) return Colors.green.shade100;
              if (idx == _selected) return Colors.red.shade100;
              return Colors.white;
            }

            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
              child: Material(
                color: tileColor(),
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _select(idx),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      txt,
                      style: TextStyle(
                        fontSize: 16,
                        color: idx == fq.correct
                            ? Colors.green.shade800
                            : Colors.grey.shade800,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),

          const Spacer(),

          // Progress & score
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade300,
                  color: deck.color,
                ),
                const SizedBox(height: 8),
                Text(
                    'Question ${_qIdx + 1}/${deck.questions.length}   •   Score: $_score',
                    style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Models ─────────────────────────────────────────────────────
class FlashDeck {
  final String title;
  final Color color;
  final List<Fq> questions;
  FlashDeck({
    required this.title,
    required this.color,
    required this.questions,
  });
}

class Fq {
  final String q;
  final List<String> opts;
  final int correct;
  Fq({required this.q, required this.opts, required this.correct});
}
