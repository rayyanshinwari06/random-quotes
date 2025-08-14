import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:random_quote/models/quote_model.dart';

class QuoteService {
  final String url = 'https://dummyjson.com/quotes';

  Future<QuoteModel> fetchRandomQuote() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      final quote = QuoteModel.fromJson(jsonData);
      quote.author.toString();
      return quote;
    } else {
      throw Exception('Failed to load quote');
    }
  }
}
