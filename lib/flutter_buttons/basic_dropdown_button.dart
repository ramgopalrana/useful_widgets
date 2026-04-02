import 'package:flutter/material.dart';

class BasicDropdownButton extends StatefulWidget {
  const BasicDropdownButton({super.key});

  @override
  State<BasicDropdownButton> createState() => _BasicDropdownButtonState();
}

class _BasicDropdownButtonState extends State<BasicDropdownButton> {
  String dropdownValue = 'One';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Drop Down Button")),
      body: Center(
        child: DropdownButton(
          value: dropdownValue,
          items: <String>['One', 'Two', 'Three', 'Four']
              .map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              })
              .toList(),
          onChanged: (String? newValue) {
            setState(() {
              dropdownValue = newValue!;
            });
          },
        ),
      ),
    );
  }
}
