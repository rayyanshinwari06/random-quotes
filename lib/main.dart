import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
import 'package:random_quote/view/screens/home.dart';
import 'package:random_quote/models/quote_model.dart';
import 'package:random_quote/services/quotesProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Hive
  await Hive.initFlutter();
  // Register adapters
  Hive.registerAdapter(QuoteModelAdapter());
  // Open a box
  await Hive.openBox<QuoteModel>('quotesBox');

  runApp(
    ChangeNotifierProvider(
      create: (_) => QuotesProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Home(),
    );
  }
}
