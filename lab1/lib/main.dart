import 'package:material_ui/material_ui.dart';

import 'screens/exam_list_screen.dart';
import 'theme.dart';

const studentIndex = String.fromEnvironment('INDEX', defaultValue: '231241');

void main() => runApp(const ExamApp());

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: teal),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarThemeData(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const ExamListScreen(studentIndex: studentIndex),
    );
  }
}
