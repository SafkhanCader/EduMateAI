import 'package:flutter/material.dart';
import 'services/ai_service.dart';

class AIAskWidget extends StatefulWidget {
  const AIAskWidget({super.key});

  @override
  State<AIAskWidget> createState() => _AIAskWidgetState();
}

class _AIAskWidgetState extends State<AIAskWidget> {
  final TextEditingController _questionController = TextEditingController();
  final AIService _aiService = AIService();
  String _answer = '';
  bool _isLoading = false;

  Future<void> _askAI() async {
    final question = _questionController.text.trim();
    if (question.isEmpty) return;

    setState(() {
      _isLoading = true;
      _answer = '';
    });

    final response = await _aiService.ask(question);

    setState(() {
      _answer = response;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: _questionController,
            decoration: const InputDecoration(
              labelText: 'Ask a question',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (_) => _askAI(),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _isLoading ? null : _askAI,
            child: const Text('Ask'),
          ),
          const SizedBox(height: 24),
          if (_isLoading)
            const CircularProgressIndicator()
          else if (_answer.isNotEmpty)
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _answer,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
