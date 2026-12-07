import 'package:flutter/material.dart';

import '../../domain/entities/tip.dart';

class TipDetailPage extends StatelessWidget {
  const TipDetailPage({super.key, required this.tip});

  final Tip? tip;

  @override
  Widget build(BuildContext context) {
    final tip = this.tip;
    if (tip == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Tips Budidaya')),
        body: const Center(child: Text('Tips tidak ditemukan.')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(tip.category)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            tip.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Text(tip.content, style: const TextStyle(fontSize: 16, height: 1.5)),
        ],
      ),
    );
  }
}
