import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme.dart';
import '../utils/date_format.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.past,
    required this.onTap,
  });

  final Exam exam;
  final bool past;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;
    final accent = past ? muted : teal;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: past ? const Color(0xFFE9EFF5) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 16, 10, 16),
          child: Row(
            children: [
              Semantics(
                label: date.fullDate,
                excludeSemantics: true,
                child: Container(
                  width: 62,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: past
                        ? const Color(0xFFDCE5EE)
                        : const Color(0xFFDBF5EC),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                          color: accent,
                        ),
                        Text(
                          '${date.day}',
                          style: TextStyle(
                            color: accent,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          date.monthName.substring(0, 3).toUpperCase(),
                          style: TextStyle(
                            color: accent,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.subject,
                      style: TextStyle(
                        color: past ? muted : navy,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.schedule, size: 16, color: muted),
                            const SizedBox(width: 5),
                            Text(
                              date.time,
                              style: const TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          past ? '•  Поминат' : '•  Претстои',
                          style: TextStyle(
                            color: accent,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 17,
                          color: muted,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            exam.rooms.join(', '),
                            style: const TextStyle(color: muted),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: muted, size: 21),
            ],
          ),
        ),
      ),
    );
  }
}
