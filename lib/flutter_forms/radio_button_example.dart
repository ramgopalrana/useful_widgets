import 'package:flutter/material.dart';

class RadioButtonExample extends StatefulWidget {
  const RadioButtonExample({super.key});

  @override
  State<RadioButtonExample> createState() => _RadioButtonExampleState();
}

class _RadioButtonExampleState extends State<RadioButtonExample> {
  Gender? _selectedOption = Gender.male;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Radio Button Example')),
      body: Column(
        children: Gender.values
            .map(
              (option) => RadioListTile(
                title: Text(option.text),
                value: option,
                groupValue: _selectedOption,
                onChanged: (value) {
                  setState(() {
                    _selectedOption = value!;
                  });
                },
              ),
            )
            .toList(),
      ),
    );
  }
}

enum Gender {
  male('Male'),
  felame('Female'),
  others('Others');

  final String text;
  const Gender(this.text);
}
