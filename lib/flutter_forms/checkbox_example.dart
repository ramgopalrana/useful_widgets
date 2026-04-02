import 'package:flutter/material.dart';

class CheckboxExample extends StatefulWidget {
  const CheckboxExample({super.key});

  @override
  State<CheckboxExample> createState() => _CheckboxExampleState();
}

class _CheckboxExampleState extends State<CheckboxExample> {
  List<String> languages = [
    'Dart',
    'Python',
    'Java',
    'JavaScript',
    'C++',
    'C#',
    'Ruby',
    'Go',
    'Swift',
    'Kotlin',
  ];
  List<String> selectedLangeages = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title: Text(
          "CheckBox Example",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),
        child: Form(
          child: ListView(
            children: languages.map((String language) {
              return CheckboxListTile(
                title: Text(language),
                value: selectedLangeages.contains(language),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      if (!selectedLangeages.contains(language)) {
                        selectedLangeages.add(language);
                      }
                    } else {
                      selectedLangeages.remove(language);
                    }
                  });
                },
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
