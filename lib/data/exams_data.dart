import '../models/exam.dart';

final List<Exam> examsList = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2026, 12, 22, 10, 0),
    rooms: ['Лаб 215', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Структурно програмирање',
    dateTime: DateTime(2026, 11, 20, 9, 0),
    rooms: ['Барака 2.1', 'АМФ ТМФ'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 18, 12, 30),
    rooms: ['Лаб 138'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 4, 8, 30),
    rooms: ['АМФ ФИНКИ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2026, 12, 28, 11, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 10, 14, 0),
    rooms: ['Лаб 12', 'Барака 1'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 19, 9, 30),
    rooms: ['Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 1, 12, 10, 0),
    rooms: ['АМФ ТМФ', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 12, 13, 0),
    rooms: ['Барака 3.1'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 12, 25, 10, 30),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 15, 15, 0),
    rooms: ['Лаб 138', 'Лаб 2'],
  ),
  Exam(
    subjectName: 'Напредно програмирање',
    dateTime: DateTime(2027, 1, 18, 9, 0),
    rooms: ['АМФ ФИНКИ', 'Лаб 200АБ'],
  ),
];

List<Exam> getSortedExams() {
  final sorted = List<Exam>.from(examsList);
  sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  return sorted;
}
