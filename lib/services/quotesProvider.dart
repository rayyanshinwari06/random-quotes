import 'package:flutter/material.dart';
import 'package:random_quote/services/quoteBox_Services.dart';
import 'package:random_quote/models/quote_model.dart';

class QuotesProvider extends ChangeNotifier {
  final _quoteboxServices = QuoteboxServices();
  List<QuoteModel> _quoteList = [];

  QuotesProvider() {
    _loadQuotes();
  }

  List<QuoteModel> get quoteList => _quoteList;

  void _loadQuotes() async {
    _quoteList = await _quoteboxServices.getAllQuotes();
    notifyListeners();
  }

  void addQuote(QuoteModel quote) {
    _quoteboxServices.saveQuote(quote.quote as String, quote.author as String);
    _loadQuotes();
  }

  void removeQuote(QuoteModel quote) {
    int index = _quoteList.indexWhere(
      (q) => q.quote == quote.quote && q.author == quote.author,
    );
    if (index != -1) {
      _quoteboxServices.deleteQuote(index);
      _loadQuotes();
    }
  }

  void removeAllQuotes() {
    _quoteboxServices.clearAll();
    _loadQuotes();
  }
}
