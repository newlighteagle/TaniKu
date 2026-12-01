import 'package:flutter/material.dart';

void main() {
  runApp(const TaniApp());
}

class TaniApp extends StatelessWidget {
  const TaniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaniKu',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: const Center(child: Text('TaniKu'))),
    );
  }
}
