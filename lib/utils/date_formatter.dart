String formatTimeStringToDate(String timeString) {
  try {
    final dateTime = DateTime.parse(timeString).toLocal();
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  } catch (e) {
    return 'UnKnown Date';
  }
}
