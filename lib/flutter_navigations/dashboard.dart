import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Pizza')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Margherita'),
            onTap: () {
              Navigator.of(context).pop("Margherita");
            },
          ),
          ListTile(
            title: Text('Perperoni'),
            onTap: () {
              Navigator.of(context).pop("Pepperoni");
            },
          ),
          ListTile(
            title: Text('Vegeterian'),
            onTap: () {
              Navigator.of(context).pop("Vegeterian");
            },
          ),
        ],
      ),
    );
  }
}
