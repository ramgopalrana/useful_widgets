import 'package:flutter/material.dart';

class SimpleMaterialButton extends StatelessWidget {
  const SimpleMaterialButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Buttons')),
      body: MaterialButton(
        onPressed: () {},
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.blue, Colors.pink]),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            constraints: BoxConstraints(minWidth: 88.0, maxHeight: 36),
            alignment: Alignment.center,
            child: Text(
              "Gradient Button",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
