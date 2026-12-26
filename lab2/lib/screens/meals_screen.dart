import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';
import '../widgets/load_view.dart';
import '../widgets/random_button.dart';
import '../widgets/recipe_search.dart';
import '../widgets/style.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  const MealsScreen({super.key, required this.category, required this.service});
  final Category category;
  final MealService service;
  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late Future<List<Meal>> results = widget.service.meals(widget.category.name);
  Timer? debounce;
  String query = '';

  void search(String text) {
    debounce?.cancel();
    query = text.trim();
    if (query.isEmpty) {
      load();
    } else {
      debounce = Timer(const Duration(milliseconds: 350), load);
    }
  }

  void load() {
    setState(() {
      results = widget.service.meals(widget.category.name, query);
    });
  }

  @override
  void dispose() {
    debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      titleSpacing: 0,
      title: Text(compactHeight(context) ? widget.category.title : 'Јадења'),
      actions: [RandomButton(widget.service)],
    ),
    body: CenteredPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compactHeight(context)) ...[
            const SizedBox(height: 12),
            Text(widget.category.title, style: heading),
            const SizedBox(height: 18),
          ],
          RecipeSearch(
            hint: MediaQuery.sizeOf(context).width < 380
                ? 'Име на англиски'
                : 'Пребарај јадења на англиски',
            onChanged: search,
          ),
          SizedBox(height: compactHeight(context) ? 8 : 20),
          Expanded(
            child: LoadView(
              future: results,
              retry: load,
              content: (meals) {
                if (meals.isEmpty) return const EmptyResults();
                return LayoutBuilder(
                  builder: (context, box) {
                    final columns = (box.maxWidth / 195).round().clamp(2, 5);
                    final width = (box.maxWidth - (columns - 1) * 14) / columns;
                    final lineHeight =
                        MediaQuery.textScalerOf(context).scale(15) * 1.3;
                    return GridView.builder(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: meals.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 14,
                        mainAxisExtent: width * 0.92 + 2 * lineHeight + 24,
                      ),
                      itemBuilder: (_, i) {
                        final meal = meals[i];
                        return Material(
                          shape: surfaceShape,
                          color: Colors.white,
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              FocusScope.of(context).unfocus();
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => RecipeScreen(
                                    service: widget.service,
                                    id: meal.id,
                                  ),
                                ),
                              );
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  height: width * 0.92,
                                  child: FoodImage(meal.image),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(11),
                                  child: Text(
                                    meal.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      height: 1.3,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}
