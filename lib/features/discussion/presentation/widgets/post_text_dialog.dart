import 'package:flutter/material.dart';

/// Dialog berisi satu kolom teks. Mengembalikan teks (sudah di-trim),
/// atau null bila dibatalkan.
Future<String?> showPostTextDialog(
  BuildContext context, {
  required String title,
  String initialText = '',
  String hintText = '',
  String submitLabel = 'Kirim',
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _PostTextDialog(
      title: title,
      initialText: initialText,
      hintText: hintText,
      submitLabel: submitLabel,
    ),
  );
}

class _PostTextDialog extends StatefulWidget {
  const _PostTextDialog({
    required this.title,
    required this.initialText,
    required this.hintText,
    required this.submitLabel,
  });

  final String title;
  final String initialText;
  final String hintText;
  final String submitLabel;

  @override
  State<_PostTextDialog> createState() => _PostTextDialogState();
}

class _PostTextDialogState extends State<_PostTextDialog> {
  late final _controller = TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 4,
        minLines: 2,
        decoration: InputDecoration(hintText: widget.hintText),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _submit, child: Text(widget.submitLabel)),
      ],
    );
  }
}
