import 'package:flutter/material.dart';

class PopupMenuExample extends StatefulWidget {
  const PopupMenuExample({super.key});

  @override
  State<PopupMenuExample> createState() => _PopupMenuExampleState();
}

class _PopupMenuExampleState extends State<PopupMenuExample> {
  int _selectedMenu = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Popup Menu")),
      body: Column(
        children: [
          Column(
            children: [
              PopupMenuButton<int>(
                onSelected: (int result) {
                  setState(() {
                    _selectedMenu = result;
                  });
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<int>>[
                  PopupMenuItem(
                    value: 1,
                    child: ListTile(
                      leading: Icon(Icons.info),
                      title: Text('About Us'),
                    ),
                  ),
                  PopupMenuItem(
                    value: 2,
                    child: ListTile(
                      leading: Icon(Icons.phone),
                      title: Text('Contact Us'),
                    ),
                  ),
                  PopupMenuItem(value: 3, child: Text('Privacy Policy')),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
