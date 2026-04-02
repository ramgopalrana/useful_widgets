import 'package:flutter/material.dart';

class SimpleElevetedButton extends StatelessWidget {
  const SimpleElevetedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Flutter Button',
          style: TextStyle(
            fontSize: 24,
            color: Colors.indigo,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.pink,
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: () {}, child: Text("Eleveted Button")),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.favorite),
              color: Colors.purple,
              iconSize: 30,
              tooltip: 'More Info',
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.yellow, width: 2),
                textStyle: TextStyle(color: Colors.red, fontSize: 20),
              ),
              child: Text('Outlined Button'),
            ),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                // foregroundColor: Colors.black,
                // backgroundColor: Colors.red,
                textStyle: TextStyle(decoration: TextDecoration.underline),
              ),
              child: Text('Txt Button'),
            ),
          ],
        ),
      ),
    );
  }
}
