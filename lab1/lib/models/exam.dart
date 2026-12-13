class Exam {
  const Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  bool isPast(DateTime now) => !dateTime.isAfter(now);

  String remainingTime(DateTime now) {
    if (isPast(now)) return '0 дена, 0 часа';
    final remaining = dateTime.difference(now);
    final days = remaining.inDays;
    final hours = remaining.inHours % 24;
    final dayLabel = days == 1 ? 'ден' : 'дена';
    final hourLabel = hours == 1 ? 'час' : 'часа';
    return '$days $dayLabel, $hours $hourLabel';
  }
}
