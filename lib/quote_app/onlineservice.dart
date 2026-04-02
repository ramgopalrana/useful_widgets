import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_list/quote_app/quote.dart';

class Onlineservice {
  // Load and Decode JSON
  Future<List<Quote>> getQuotes() async {
    final response = await http.get(
      Uri.parse('https://jsonguide.technologychannel.org/quotes.json'),
    );
    // Decode JSON
    final json = jsonDecode(response.body).cast<Map<String, dynamic>>();

    // Convert JSON to Quote
    return json.map<Quote>((json) => Quote.fromJson(json)).toList();
  }
}
