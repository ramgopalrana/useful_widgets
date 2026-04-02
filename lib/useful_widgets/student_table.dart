// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class StudentTable extends StatelessWidget {
  StudentTable({super.key});

  final List<Contact> contacts = [
    Contact(name: 'Alice', email: 'alice@domain.com', phone: '0988756766'),
    Contact(name: 'Bob', email: 'bob@domain.com', phone: '9986775475'),
    Contact(name: 'Charlie', email: 'charlie@domain.com', phone: '980776757'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Table',
          style: TextStyle(
            color: Colors.indigo,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: DataTable(
        columns: [
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Email')),
          DataColumn(label: Text('Phone')),
        ],
        rows: contacts.map((contact) {
          return DataRow(
            cells: [
              DataCell(Text(contact.name)),
              DataCell(Text(contact.email)),
              DataCell(Text(contact.phone)),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class Contact {
  final String name;
  final String email;
  final String phone;
  Contact({required this.name, required this.email, required this.phone});
}
