import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/chat_message.dart';

class GeminiService {
  static const String apiKey = "AIzaSyDIKSwf63H93IjuVaOIjpQUYbFHnGC0qio";
  static const String apiUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

  static List<Map<String, dynamic>> _formatMessages(List<ChatMessage> messages) {
    return messages.map((m) {
      return {
        'role': m.role == 'assistant' ? 'model' : 'user',
        'parts': [
          {'text': m.content}
        ]
      };
    }).toList();
  }

  static Future<String> sendMultiTurnMessage({
    required List<ChatMessage> history,
    required String systemPrompt,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$apiUrl?key=$apiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'system_instruction': {
            'parts': [
              {'text': systemPrompt}
            ]
          },
          'contents': _formatMessages(history),
          'generationConfig': {
            'temperature': 0.7,
            'maxOutputTokens': 2048,
          }
        }),
      );

      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } catch (e) {
      return 'Network error: $e';
    }
  }
}
