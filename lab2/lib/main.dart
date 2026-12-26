import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import 'screens/categories_screen.dart';
import 'services/meal_service.dart';
import 'widgets/style.dart';

void main() => runApp(VkusnoApp(service: MealService(http.Client())));

class VkusnoApp extends StatelessWidget {
  const VkusnoApp({super.key, required this.service});
  final MealService service;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Рецепти',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Manrope',
        colorScheme: ColorScheme.fromSeed(seedColor: accent)
            .copyWith(primary: accent, surface: paper, onSurface: ink),
        scaffoldBackgroundColor: paper,
        appBarTheme: const AppBarTheme(
          backgroundColor: paper,
          scrolledUnderElevation: 0,
          centerTitle: false,
          toolbarHeight: 72,
          titleSpacing: 20,
          titleTextStyle: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: ink,
          ),
        ),
      ),
      home: CategoriesScreen(service: service),
    );
  }
}
