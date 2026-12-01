import 'package:flutter/material.dart';

void main() {
  runApp(const TaniApp());
}

class TaniApp extends StatelessWidget {
  const TaniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TaniKu',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('TaniKu'))),
    );
  }
}
