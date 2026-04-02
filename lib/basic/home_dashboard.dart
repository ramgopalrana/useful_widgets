import 'package:flutter/material.dart';

class Homedashboard extends StatelessWidget {
  const Homedashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Home Dashboard",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        children: [
          MaterialButton(
            onPressed: () {
              /* Haldle Click*/
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Icon(Icons.category), Text("Category 1")],
            ),
          ),
          MaterialButton(
            onPressed: () {
              /* Haldle Click */
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Icon(Icons.category), Text("Category 2")],
            ),
          ),
          MaterialButton(
            onPressed: () {
              /*Handle Click*/
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Icon(Icons.category), Text("Category 3")],
            ),
          ),
        ],
      ),
    );
  }
}
