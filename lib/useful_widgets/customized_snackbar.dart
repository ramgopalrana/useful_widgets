import 'package:flutter/material.dart';

class CustomizedSnackbar extends StatelessWidget {
  const CustomizedSnackbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Snackbar Demo')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('This is a Custom Snackbar!'),
                backgroundColor: Colors.blue,
                duration: Duration(seconds: 3),
                action: SnackBarAction(label: 'UNDO', onPressed: () {}),
              ),
            );
          },
          child: Text('Show Snackbar'),
        ),
      ),
    );
  }
}
