import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/word_model.dart';

class WordRepository {
  final String baseUrl = 'http://10.0.2.2:3000'; 

  Future<List<WordModel>> fetchWords() async {
    final response = await http.get(Uri.parse('$baseUrl/words'));

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => WordModel.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load vocabulary');
    }
  }

  Future<WordModel> saveWord(String word, String meaning, String translation) async {
    final response = await http.post(
      Uri.parse('$baseUrl/words'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'word': word,
        'meaning': meaning,
        'translation': translation,
      }),
    );

    if (response.statusCode == 201) {
      return WordModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to save word');
    }
  }
}