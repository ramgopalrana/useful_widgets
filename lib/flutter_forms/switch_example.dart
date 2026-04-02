import 'package:flutter/material.dart';

class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  bool isSwitched = false;
  var settings = <String, bool>{
    'Wi-Fi': true,
    'Bluetooth': false,
    'Airplane': false,
    'Mobile Data': true,
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Switch'), centerTitle: true),
      body: ListView(
        children: settings.keys.map((String key) {
          return SwitchListTile(
            title: Text(key),
            value: settings[key]!,
            onChanged: (bool value) {
              setState(() {
                settings[key] = value;
              });
            },
          );
        }).toList(),
      ),
    );
  }
}
