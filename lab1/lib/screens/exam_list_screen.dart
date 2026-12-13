import 'package:material_ui/material_ui.dart';

import '../data/exams.dart';
import '../models/exam.dart';
import '../theme.dart';
import '../utils/date_format.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_clock.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.studentIndex});

  final String studentIndex;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.calendar_month_outlined, color: mint),
          titleSpacing: 0,
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('Распоред за испити - $studentIndex'),
          ),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFBED0E1),
            indicatorColor: mint,
            indicatorWeight: 3,
            dividerHeight: 0,
            labelPadding: EdgeInsets.symmetric(horizontal: 4),
            tabs: [
              Tab(text: 'Сите'),
              Tab(text: 'Претстојни'),
              Tab(text: 'Поминати'),
            ],
          ),
        ),
        body: SafeArea(
          bottom: false,
          child: ExamClock(
            builder: (now) => TabBarView(
              children: [
                _ExamList(items: exams, now: now),
                _ExamList(
                  items: exams.where((e) => !e.isPast(now)).toList(),
                  now: now,
                ),
                _ExamList(
                  items: exams.where((e) => e.isPast(now)).toList(),
                  now: now,
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: line)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Вкупно испити',
                    style: TextStyle(color: navy, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 10),
                  Badge(
                    label: Text('${exams.length}'),
                    backgroundColor: navy,
                    textColor: Colors.white,
                    largeSize: 26,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamList extends StatelessWidget {
  const _ExamList({required this.items, required this.now});

  final List<Exam> items;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty)
      return const Center(child: Text('Нема испити во оваа категорија.'));
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final exam = items[index];
            final date = exam.dateTime;
            final firstInMonth =
                index == 0 ||
                !DateUtils.isSameMonth(date, items[index - 1].dateTime);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (firstInMonth)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(2, 20, 0, 12),
                    child: Text(
                      '${date.monthName.toUpperCase()} ${date.year}',
                      style: const TextStyle(
                        color: muted,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
                ExamCard(
                  exam: exam,
                  past: exam.isPast(now),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ExamDetailsScreen(exam: exam),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
