import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';
import '../widgets/load_view.dart';
import '../widgets/random_button.dart';
import '../widgets/recipe_search.dart';
import '../widgets/style.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.service});
  final MealService service;
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<Category>> categories = widget.service.categories();
  String query = '';

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const FittedBox(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.ramen_dining_rounded, color: accent, size: 32),
            SizedBox(width: 7),
            Text('Рецепти', style: TextStyle(fontSize: 24, letterSpacing: -0.9)),
          ],
        ),
      ),
      actions: [RandomButton(widget.service)],
    ),
    body: CenteredPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compactHeight(context)) ...[
            const SizedBox(height: 12),
            const Text.rich(
              TextSpan(
                text: 'Што ќе готвиме',
                children: [
                  TextSpan(
                    text: '?',
                    style: TextStyle(color: accent),
                  ),
                ],
              ),
              style: heading,
            ),
            const SizedBox(height: 18),
          ],
          RecipeSearch(
            hint: 'Пребарај категории',
            onChanged: (value) => setState(() => query = value),
          ),
          SizedBox(height: compactHeight(context) ? 8 : 24),
          Expanded(
            child: LoadView(
              future: categories,
              retry: () => setState(() {
                categories = widget.service.categories();
              }),
              content: (all) {
                final items = all.where((c) => c.matches(query)).toList();
                return Column(
                  children: [
                    if (!compactHeight(context)) ...[
                      Row(
                        children: [
                          const Text('Категории', style: subtitle),
                          const SizedBox(width: 10),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              color: peach,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              child: Text(
                                '${items.length}',
                                style: const TextStyle(
                                  color: accent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                    ],
                    Expanded(
                      child: items.isEmpty
                          ? const EmptyResults()
                          : LayoutBuilder(
                              builder: (context, box) {
                                final columns = box.maxWidth >= 700 ? 2 : 1;
                                return ListView.separated(
                                  key: ValueKey(query),
                                  keyboardDismissBehavior:
                                      ScrollViewKeyboardDismissBehavior.onDrag,
                                  padding: const EdgeInsets.only(bottom: 28),
                                  itemCount: (items.length / columns).ceil(),
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (_, row) => Row(
                                    spacing: 12,
                                    children: List.generate(columns, (column) {
                                      final i = row * columns + column;
                                      if (i >= items.length) {
                                        return const Spacer();
                                      }
                                      final category = items[i];
                                      return Expanded(
                                        child: _CategoryCard(
                                          category: category,
                                          tint:
                                              _colors[all.indexOf(category) %
                                                  _colors.length],
                                          onTap: () {
                                            FocusScope.of(context).unfocus();
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute<void>(
                                                builder: (_) => MealsScreen(
                                                  service: widget.service,
                                                  category: category,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    ),
  );
}

const _colors = [
  Color(0xFFF9E7D5),
  Color(0xFFEAF0D7),
  Color(0xFFFFE4E6),
  Color(0xFFFBEECF),
  Color(0xFFE8E6F7),
  Color(0xFFFFE6CD),
];

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.onTap,
    required this.tint,
  });
  final Category category;
  final VoidCallback onTap;
  final Color tint;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: surfaceShape,
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(11),
        child: Row(
          children: [
            Container(
              height: 90,
              width: MediaQuery.sizeOf(context).width < 365 ? 78 : 100,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(14),
              ),
              child: FoodImage(category.image, fit: BoxFit.contain),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.title, style: subtitle.copyWith(fontSize: 17)),
                  const SizedBox(height: 4),
                  Text(
                    category.summary,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: muted,
                      fontSize: 13,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded, color: muted, size: 21),
          ],
        ),
      ),
    ),
  );
}
