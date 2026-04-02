import 'package:flutter/material.dart';

class DatetimePickerDemo extends StatefulWidget {
  const DatetimePickerDemo({super.key});

  @override
  State<DatetimePickerDemo> createState() => _DatetimePickerDemoState();
}

class _DatetimePickerDemoState extends State<DatetimePickerDemo> {
  DateTime? selectedDateTime;
  Future<void> _selectDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (pickedTime != null) {
        setState(() {
          selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title: Text(
          'Date Time Picker',
          style: TextStyle(fontSize: 22, color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Text(
              'Select DateTime: ${selectedDateTime != null ? '${selectedDateTime!.toLocal()}' : 'None Selected'}',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _selectDateTime(context),
              child: Text('Select Date'),
            ),
          ],
        ),
      ),
    );
  }
}
