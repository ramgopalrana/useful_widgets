import 'package:flutter/material.dart';

class Griditems extends StatelessWidget {
  const Griditems({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back_ios_new),
        centerTitle: true,
        title: Text(
          "Grid View",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 1,
        children: [
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.network(
                  'https://picsum.photos/200?image=25',
                  height: 150,
                  width: 150,
                ),
                Text("Product 1"),
                Text("Price: \$99"),
              ],
            ),
          ),
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.network(
                  'https://picsum.photos/200?image=30',
                  height: 150,
                  width: 150,
                ),
                Text("Product 9"),
                Text("Price: \$149"),
              ],
            ),
          ),
          Card(
            child: Column(
              children: [
                Image.network(
                  'https://picsum.photos/200?image=29',
                  height: 150,
                  width: 150,
                ),
                Text("Product 3"),
                Text("Price: \$200"),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
