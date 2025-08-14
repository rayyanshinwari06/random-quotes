import 'dart:math';

import 'package:hive/hive.dart';
part 'quote_model.g.dart';

@HiveType(typeId: 0)
class QuoteModel extends HiveObject {
  @HiveField(0)
  String? quote;
  @HiveField(1)
  String? author;

  QuoteModel({required this.quote, required this.author});
  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    int randN = Random().nextInt(30);

    return QuoteModel(
      quote: json['quotes'][randN.toInt()]['quote'] as String,
      author: json['quotes'][randN.toInt()]['author'] as String,
    );
  }
}
