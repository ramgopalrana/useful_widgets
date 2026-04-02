import 'package:flutter/material.dart';

class TabBarExample extends StatelessWidget {
  const TabBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Courier Tracking'),
        bottom: TabBar(
          tabs: [
            Tab(text: 'Active'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        children: [
          Center(
            child: ListView(
              children: [
                ListTile(title: Text('Task 2'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 3'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 5'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 7'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 8'), leading: Icon(Icons.info)),
              ],
            ),
          ),
          Center(
            child: ListView(
              children: [
                ListTile(title: Text('Task 1'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 3'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 4'), leading: Icon(Icons.info)),
                ListTile(title: Text('Task 6'), leading: Icon(Icons.info)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
