import 'package:flutter/material.dart';

/// Tombol ⋮ untuk pos milik sendiri.
/// - Pos aktif: Edit dan Hapus. Hapus meminta konfirmasi, lalu muncul
///   SnackBar dengan tombol BATALKAN (undo) selama 5 detik.
/// - Pos yang sudah dihapus: Pulihkan.
class PostMenuButton extends StatelessWidget {
  const PostMenuButton({
    super.key,
    required this.isDeleted,
    required this.onEdit,
    required this.onDelete,
    required this.onRestore,
  });

  final bool isDeleted;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onRestore;

  Future<void> _confirmDelete(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus?'),
        content: const Text(
          'Teks akan tetap terlihat tetapi dicoret. '
          'Bisa dipulihkan lewat menu ⋮.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yes != true || !context.mounted) return;

    onDelete();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Dihapus'),
          duration: const Duration(seconds: 5),
          persist: false,
          action: SnackBarAction(label: 'BATALKAN', onPressed: onRestore),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Menu',
      onSelected: (value) {
        if (value == 'edit') onEdit();
        if (value == 'delete') _confirmDelete(context);
        if (value == 'restore') onRestore();
      },
      itemBuilder: (_) => isDeleted
          ? const [PopupMenuItem(value: 'restore', child: Text('Pulihkan'))]
          : const [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(value: 'delete', child: Text('Hapus')),
            ],
    );
  }
}
