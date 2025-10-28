String customformatDate(String date) {
  try {
    final DateTime parsedDate = DateTime.parse(date);
    final String formattedDate = '${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}';
    return formattedDate;
  } catch (e) {
    return 'Invalid date';
  }
}

String customdayofmonth(String date) {
  try {
    final DateTime parsedDate = DateTime.parse(date);
    final String formattedDate = parsedDate.day.toString().padLeft(2, '0');
    return formattedDate;
  } catch (e) {
    return 'Invalid date';
  }
}