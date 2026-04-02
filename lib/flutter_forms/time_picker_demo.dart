import 'package:flutter/material.dart';

class MyDateTimePicker extends StatefulWidget {
  const MyDateTimePicker({super.key});

  @override
  State<MyDateTimePicker> createState() => _MyDateTimePickerState();
}

class _MyDateTimePickerState extends State<MyDateTimePicker> {
  TimeOfDay selectedTime = TimeOfDay.now();
  Future<void> _selectedTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        title: Text(
          'DateTime',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              'Selected Time: ${selectedTime.format(context)}',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
            ),
            ElevatedButton(
              onPressed: () => _selectedTime(context),
              child: Text('Select Time'),
            ),
          ],
        ),
      ),
    );
  }
}
