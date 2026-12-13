import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme.dart';
import '../utils/date_format.dart';
import '../widgets/exam_clock.dart';

class ExamDetailsScreen extends StatelessWidget {
  const ExamDetailsScreen({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const SizedBox(height: 8),
                Text(
                  exam.subject,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 24),
                ExamClock(
                  builder: (now) {
                    final past = exam.isPast(now);
                    return Container(
                      decoration: BoxDecoration(
                        color: past ? muted : teal,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                past
                                    ? Icons.history
                                    : Icons.hourglass_top_rounded,
                                color: past ? Colors.white : mint,
                                size: 21,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  past
                                      ? 'Поминат испит'
                                      : 'До испитот остануваат',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            past ? 'Терминот помина' : exam.remainingTime(now),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                Card(
                  margin: EdgeInsets.zero,
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: line),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Column(
                      children: [
                        _Detail(
                          icon: Icons.calendar_today_outlined,
                          label: 'Датум',
                          value: exam.dateTime.fullDate,
                        ),
                        const Divider(height: 1, color: line),
                        _Detail(
                          icon: Icons.schedule,
                          label: 'Време',
                          value: '${exam.dateTime.time} ч.',
                        ),
                        const Divider(height: 1, color: line),
                        _Detail(
                          icon: Icons.location_on_outlined,
                          label: 'Простории',
                          value: exam.rooms.join(', '),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: background,
            foregroundColor: navy,
            child: Icon(icon, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: muted, fontSize: 13)),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
