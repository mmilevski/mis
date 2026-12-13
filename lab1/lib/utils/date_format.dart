const _months = [
  'јануари',
  'февруари',
  'март',
  'април',
  'мај',
  'јуни',
  'јули',
  'август',
  'септември',
  'октомври',
  'ноември',
  'декември',
];

const _days = [
  'Понеделник',
  'Вторник',
  'Среда',
  'Четврток',
  'Петок',
  'Сабота',
  'Недела',
];

extension ExamDateFormat on DateTime {
  String get monthName => _months[month - 1];
  String get dayName => _days[weekday - 1];
  String get fullDate => '$dayName, $day $monthName $year';
  String get time =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
}
