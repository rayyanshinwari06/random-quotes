import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_quote/services/quoteBox_Services.dart';
import 'package:random_quote/services/quotesProvider.dart';

class SavedquotesScreen extends StatefulWidget {
  const SavedquotesScreen({super.key});

  @override
  State<SavedquotesScreen> createState() => _SavedquotesScreenState();
}

class _SavedquotesScreenState extends State<SavedquotesScreen> {
  // ignore: unused_field
  final QuoteboxServices _quoteboxServices = QuoteboxServices();

  @override
  Widget build(BuildContext context) {
    final quotesprovider = context.watch<QuotesProvider>();

    final quoteList = quotesprovider.quoteList;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurple.shade200,
        title: Text('Saved Quotes'),
        actions: [
          IconButton(
            onPressed: () => quotesprovider.removeAllQuotes(),
            icon: Icon(Icons.delete_sweep),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: quoteList.length,
        itemBuilder: (context, index) {
          final quote = quoteList[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepPurple.shade200, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                title: Text(
                  quote.quote.toString(),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                subtitle: Text(
                  '~${quote.author}',
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                trailing: IconButton(
                  onPressed: () => quotesprovider.removeQuote(quote),
                  icon: Icon(Icons.delete),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
