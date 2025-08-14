import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_quote/view/components/myDrawer.dart';
import 'package:random_quote/models/quote_model.dart';
import 'package:random_quote/services/quote_service.dart';
import 'package:random_quote/services/quotesProvider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  QuoteModel? _quote;
  bool _isLoading = false;
  // ignore: unused_field
  Icon? _icon;
  List<QuoteModel> _quotesList = [];

  void fetchQuote() async {
    setState(() {
      _isLoading = true;
    });
    try {
      _quote = await QuoteService().fetchRandomQuote();

      // check if quote already exists
      bool exists = _quotesList.any(
        (element) =>
            element.quote == _quote?.quote && element.author == _quote?.author,
      );

      setState(() {
        _isLoading = false;
        _icon = Icon(
          exists ? Icons.favorite : Icons.favorite_border,
          color: Colors.deepPurple.shade200,
          size: 30,
        );
      });
    } catch (e) {
      debugPrint('Error fetching quote: $e');
    }
  }

  void favorite() {
    final quoteProvider = context.read<QuotesProvider>();

    if (quoteProvider.quoteList.any(
      (q) => q.quote == _quote?.quote && q.author == _quote?.author,
    )) {
      quoteProvider.removeQuote(_quote!);
    } else {
      quoteProvider.addQuote(_quote!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final quotesList = context.watch<QuotesProvider>().quoteList;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple.shade200,
        foregroundColor: Colors.grey.shade100,
        onPressed: fetchQuote,
        child: const Text('Get'),
      ),
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade200,
        foregroundColor: Colors.white,
        title: const Text('Random Quote'),
        centerTitle: true,
      ),
      drawer: const Drawer(child: Mydrawer()),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading) ...[
              const CircularProgressIndicator(),
            ] else if (_quote != null) ...[
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  _quote!.quote ?? '',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 5, 12, 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '~ ${_quote!.author ?? ''}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: favorite,
                    icon: Icon(
                      quotesList.any(
                            (q) =>
                                q.quote == _quote?.quote &&
                                q.author == _quote?.author,
                          )
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.deepPurple.shade200,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ] else ...[
              const Text(
                'Press Get to fetch a quote',
                style: TextStyle(fontSize: 20),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
