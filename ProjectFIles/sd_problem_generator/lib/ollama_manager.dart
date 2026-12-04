//imports here if needed
import 'dart:convert';
import 'package:http/http.dart' as http;

class OllamaManager {
  OllamaManager({this._baseUrl = 'http://localhost:11434', this._model = 'qwen2.5-coder:7b'});
  final String _baseUrl;
  final String _model;
  final http.Client _client = http.Client();

  Future<Map<String,dynamic>> generateText(String prompt) async {
  final payload = { 
    'model': _model, 
    'prompt': prompt, 
    'stream': false, 
  };

  final response = await http.post(
    Uri.parse('$_baseUrl/api/generate'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode(payload),
  );

  if (response.statusCode != 200) {
    throw Exception(
      'Failed to contact Ollama: ${response.statusCode}',
    );
  }

  final Map<String, dynamic> data =
      jsonDecode(response.body);

  final String responseText =
      data['response'];

  // print(responseText);

  String cleanedResponse =
    responseText
        .replaceAll(
            RegExp(r'```json\s*',
                caseSensitive: false),
            '')
        .replaceAll('```', '')
        .trim();

  // print('----- CLEANED RESPONSE -----');
  // print(cleanedResponse);

  try {
  return jsonDecode(cleanedResponse);
  }
  catch (e) {
    print('Failed JSON:');
    print(cleanedResponse);

    rethrow;
  }
}

void disposeClient() {
    _client.close();
  }

}