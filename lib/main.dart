import 'package:flutter/material.dart';
import 'pages/galeria_from_sqlite_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GaleriaFromSqlitePage(),
    );
  }
}
