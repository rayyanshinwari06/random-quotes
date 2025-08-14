import 'package:flutter/material.dart';
import 'package:random_quote/view/screens/savedQuotes_screen.dart';

class Mydrawer extends StatefulWidget {
  const Mydrawer({super.key});

  @override
  State<Mydrawer> createState() => _MydrawerState();
}

class _MydrawerState extends State<Mydrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => SavedquotesScreen(),
                ),
              );
            },
            icon: Icon(
              Icons.favorite,
              size: 80,
              color: Colors.deepPurple.shade200,
            ),
          ),
          SizedBox(height: 15),
          Text('Saved Quotes', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
