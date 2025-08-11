import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:logger/logger.dart';

class AIService {
  final String _apiKey = dotenv.env['OPENAI_API_KEY']!;
  final String _apiUrl = 'https://api.openai.com/v1/chat/completions';
  final Logger _logger = Logger();

  Future<String> ask(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          "model": "gpt-3.5-turbo",
          "messages": [
            {"role": "user", "content": prompt}
          ],
          "max_tokens": 100,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['choices'][0]['message']['content'].trim();
      } else {
        _logger.e("OpenAI Error: ${response.body}");
        return "Sorry, I couldn't get an answer.";
      }
    } catch (e) {
      _logger.e("Exception occurred", error: e);
      return "Error occurred: $e";
    }
  }
}
