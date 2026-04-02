import 'dart:math';

import 'package:flutter/material.dart';
import 'package:todo_list/flutter_forms/signup_page.dart';
import 'package:todo_list/flutter_navigations/dashboard.dart';
import 'package:todo_list/flutter_navigations/drawer_navigation_page.dart';
import 'package:todo_list/flutter_navigations/homepage.dart';
import 'package:todo_list/flutter_navigations/product_detail_page.dart';
import 'package:todo_list/flutter_navigations/tab_bar_example.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),

      // routes: {
      //   '/': (context) => Homepage(),
      //   '/dashboard': (context) => Dashboard(),
      //   '/product_detail': (context) => ProductDetailPage(),
      // },
      home: DefaultTabController(length: 2, child: TabBarExample()),
    );
  }
}
