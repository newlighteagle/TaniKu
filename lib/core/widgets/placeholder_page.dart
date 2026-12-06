import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({
    super.key,
    required this.title,
    this.links = const {},
  });
  final String title;
  final Map<String, String> links;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Halaman $title (sementara)'),
            const SizedBox(height: 16),
            for (final link in links.entries)
              TextButton(
                onPressed: () => context.go(link.value),
                child: Text('Ke ${link.key}'),
              ),
          ],
        ),
      ),
    );
  }
}
