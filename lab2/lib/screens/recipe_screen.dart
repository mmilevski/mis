import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import '../services/meal_service.dart';
import '../widgets/food_image.dart';
import '../widgets/load_view.dart';
import '../widgets/style.dart';

class RecipeScreen extends StatefulWidget {
  const RecipeScreen({super.key, required this.service, this.id});
  final MealService service;
  final String? id;
  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late Future<Recipe> recipe = fetch();

  Future<Recipe> fetch() => widget.id == null
      ? widget.service.randomRecipe()
      : widget.service.recipe(widget.id!);

  void reload() => setState(() {
    recipe = fetch();
  });

  Future<void> openVideo(Uri url) async {
    try {
      if (await launchUrl(url, mode: LaunchMode.externalApplication)) return;
    } catch (_) {
      // A device may have no application for this link.
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: SelectableText(
            'Видеото не се отвори. Копирај го линкот\n$url',
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      titleSpacing: 0,
      title: Text(widget.id == null ? 'Рецепт на денот' : 'Рецепт'),
      actions: [
        if (widget.id == null)
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: reload,
              tooltip: 'Друг рецепт',
              icon: const Icon(Icons.shuffle_rounded, color: accent),
            ),
          ),
      ],
    ),
    body: CenteredPage(
      width: 760,
      child: LoadView(
        future: recipe,
        retry: reload,
        content: (data) => ListView(
          padding: const EdgeInsets.only(top: 6, bottom: 36),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: AspectRatio(
                aspectRatio: 1.52,
                child: FoodImage(data.meal.image),
              ),
            ),
            const SizedBox(height: 20),
            if (data.category.isNotEmpty || data.area.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Text(
                  [
                    data.category,
                    data.area,
                  ].where((s) => s.isNotEmpty).join('  •  ').toUpperCase(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: accent,
                    letterSpacing: 1.3,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            Text(data.meal.name, style: heading.copyWith(fontSize: 28)),
            if (data.video != null)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () => openVideo(data.video!),
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  icon: const Icon(Icons.smart_display_rounded, size: 23),
                  label: const Text(
                    'Гледај на YouTube',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            const Text('Состојки', style: subtitle),
            const SizedBox(height: 12),
            if (data.ingredients.isEmpty)
              const Text('Нема наведени состојки.')
            else
              Material(
                color: Colors.white,
                shape: surfaceShape,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Column(
                    children: [
                      for (final (index, item) in data.ingredients.indexed) ...[
                        if (index > 0) const Divider(height: 1, color: line),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          child: Row(
                            children: [
                              const Icon(Icons.circle, size: 7, color: accent),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              if (item.measure.isNotEmpty) ...[
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    item.measure,
                                    textAlign: TextAlign.end,
                                    style: const TextStyle(color: muted),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            const Text('Подготовка', style: subtitle),
            const SizedBox(height: 12),
            SelectableText(
              data.instructions.isEmpty
                  ? 'Нема наведени инструкции.'
                  : data.instructions,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
            const SizedBox(height: 24),
            const Text(
              'Извор • TheMealDB',
              style: TextStyle(color: muted, fontSize: 13),
            ),
          ],
        ),
      ),
    ),
  );
}
