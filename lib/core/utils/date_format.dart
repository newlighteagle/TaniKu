String formatDateTime(DateTime date) {
  String twoDigits(int n) => n.toString().padLeft(2, '0');
  return '${date.day}/${date.month}/${date.year} '
      '${twoDigits(date.hour)}:${twoDigits(date.minute)}';
}
