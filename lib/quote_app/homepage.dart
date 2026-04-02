import 'package:flutter/material.dart';
import 'package:todo_list/quote_app/onlineservice.dart';
import 'package:todo_list/quote_app/quote.dart';
import 'package:todo_list/quote_app/quote_widget.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        centerTitle: true,
        title: Text(
          "Quote App",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
      body: FutureBuilder<List<Quote>>(
        future: Onlineservice().getQuotes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error:  ${snapshot.error}'));
          }
          if (snapshot.hasData) {
            final quotes = snapshot.data!;
            return ListView.builder(
              itemBuilder: (context, index) {
                return QuoteWidget(quote: quotes[index]);
              },
              itemCount: quotes.length,
            );
          }
          return Center(child: Text('No data available'));
        },
      ),
    );
  }
}
