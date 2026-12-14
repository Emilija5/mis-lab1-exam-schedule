import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  String _formatDate(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    return '$day.$month.${dt.year}';
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());
    final Color cardColor = isPast ? Colors.grey.shade200 : Colors.indigo.shade50;
    final Color accentColor = isPast ? Colors.grey.shade600 : Colors.indigo;

    return Card(
      color: cardColor,
      elevation: isPast ? 1 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isPast ? Colors.grey.shade400 : Colors.indigo.shade200,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: isPast ? Colors.grey.shade700 : Colors.black87,
                      ),
                    ),
                  ),
                  Icon(
                    isPast ? Icons.check_circle_outline : Icons.schedule,
                    color: accentColor,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: accentColor),
                  const SizedBox(width: 8),
                  Text(_formatDate(exam.dateTime)),
                  const SizedBox(width: 20),
                  Icon(Icons.access_time, size: 18, color: accentColor),
                  const SizedBox(width: 8),
                  Text(_formatTime(exam.dateTime)),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on, size: 18, color: accentColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(exam.rooms.join(', ')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}