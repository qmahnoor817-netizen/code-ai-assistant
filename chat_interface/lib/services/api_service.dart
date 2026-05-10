import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Replace with your key
  static const String apiKey = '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';
  static const String apiUrl = 'https://openrouter.ai/api/v1/chat/completions';
  static const String model = 'google/gemini-3.1-flash-lite';

  static const String systemPrompt = '''
You are Code AI, a programming assistant. 
Rules:
1. Answer ONLY programming questions
2. Keep code simple and well-commented
3. Explain in easy words for beginners
4. If question is not about code, reply: "I only help with programming questions."
''';

  static Future<String> getAIResponse(List<Map<String, String>> messages) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
        'HTTP-Referer': 'http://localhost',
        'X-Title': 'Code AI Assistant',
      },
      body: jsonEncode({
        'model': model,
        'messages': [
          {'role': 'system', 'content': systemPrompt},
          ...messages,
        ],
        'max_tokens': 1024,
      }),
    ).timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'];
    } else {
      throw Exception('API Error ${response.statusCode}: ${response.body}');
    }
  }
}