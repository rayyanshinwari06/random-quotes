import 'package:hive/hive.dart';
import 'package:random_quote/models/quote_model.dart';

class QuoteboxServices {
  // call box
  var _box = Hive.box<QuoteModel>('quotesBox');

  // save quote
  void saveQuote(String quote, String author) {
    final newQuote = QuoteModel(quote: quote, author: author);
    _box.add(newQuote);
  }

  // get quote
  List<QuoteModel> getQuotes() {
    return _box.values.toList();
  }

  // show all saved quotes
  List<QuoteModel> getAllQuotes() {
    return _box.values.toList();
  }

  // delete quote
  void deleteQuote(int index) {
    _box.deleteAt(index);
  }

  void clearAll() {
    _box.clear();
  }
}
