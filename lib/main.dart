import 'package:flutter/material.dart';
import 'latihan_column_page.dart';
import 'latihan_row_page.dart';
import 'latihan_nested_page.dart';
import 'latihan_stateful_page.dart';
import 'scroll_page.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: LatihanColumnPage(),
      //   home: LatihanRowPage()
        // home: LatihanStatefulPage(),
        // home: LatihanNestedPage()
        home: ScrollPage()
    );
  }
}