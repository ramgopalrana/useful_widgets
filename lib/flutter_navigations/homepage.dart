import 'package:flutter/material.dart';
import 'package:todo_list/flutter_navigations/dashboard.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedPizza;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pizza Selection')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selected Pizza: $_selectedPizza'),
            ElevatedButton(
              child: Text('Select Pizza'),
              onPressed: () async {
                final selectedPizza = await Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Dashboard()));
                if (selectedPizza != null) {
                  setState(() {
                    _selectedPizza = selectedPizza as String?;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
