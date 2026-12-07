import 'package:flutter/material.dart';

/// Gaya teks pos: dicoret dan abu-abu bila sudah dihapus.
TextStyle? postTextStyle(BuildContext context, {required bool isDeleted}) {
  if (!isDeleted) return null;
  return TextStyle(
    decoration: TextDecoration.lineThrough,
    color: Theme.of(context).colorScheme.outline,
  );
}

/// Label tambahan di baris info: " · diedit" atau " · dihapus".
String postStatusLabel({required bool isEdited, required bool isDeleted}) {
  if (isDeleted) return ' · dihapus';
  if (isEdited) return ' · diedit';
  return '';
}
