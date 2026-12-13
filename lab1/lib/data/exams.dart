import '../models/exam.dart';

final exams = <Exam>[
  Exam(
    subject: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 7, 9),
    rooms: ['АМФ ФИНКИ', 'АМФ ПДГ'],
  ),
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 11, 13, 30),
    rooms: ['Лаб. 2', 'Лаб. 3'],
  ),
  Exam(
    subject: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 12, 15, 10),
    rooms: ['Лаб. 117', 'Лаб. 138'],
  ),
  Exam(
    subject: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 18, 12),
    rooms: ['Лаб. 200АБ', 'Лаб. 215'],
  ),
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2026, 12, 21, 14, 30),
    rooms: ['Лаб. 117'],
  ),
  Exam(
    subject: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 23, 9),
    rooms: ['АМФ ФИНКИ', 'АМФ ПДГ', 'Б2.2'],
  ),
  Exam(
    subject: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 12, 11),
    rooms: ['Б3.1', 'Б3.2'],
  ),
  Exam(
    subject: 'Објектно ориентирано програмирање',
    dateTime: DateTime(2027, 1, 14, 8, 30),
    rooms: ['Лаб. 12', 'Лаб. 13'],
  ),
  Exam(
    subject: 'Веројатност и статистика',
    dateTime: DateTime(2027, 1, 18, 10),
    rooms: ['315 Машински'],
  ),
  Exam(
    subject: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 12, 30),
    rooms: ['Лаб. 138'],
  ),
  Exam(
    subject: 'Компјутерска графика',
    dateTime: DateTime(2027, 1, 22, 9),
    rooms: ['Б2.1'],
  ),
  Exam(
    subject: 'Интернет технологии',
    dateTime: DateTime(2027, 1, 25, 14),
    rooms: ['Лаб. 200АБ', 'Лаб. 200В'],
  ),
]..sort((a, b) => a.dateTime.compareTo(b.dateTime));
