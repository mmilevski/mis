import 'package:material_ui/material_ui.dart';

import '../screens/recipe_screen.dart';
import '../services/meal_service.dart';

class RandomButton extends StatelessWidget {
  const RandomButton(this.service, {super.key});
  final MealService service;

  @override
  Widget build(BuildContext context) {
    void open() => Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => RecipeScreen(service: service)),
    );

    final compact =
        MediaQuery.sizeOf(context).width < 355 ||
        MediaQuery.textScalerOf(context).scale(14) > 16;
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: compact
          ? IconButton.filled(
              onPressed: open,
              tooltip: 'Рецепт на денот',
              icon: const Icon(Icons.shuffle_rounded),
            )
          : FilledButton.icon(
              onPressed: open,
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                minimumSize: const Size(0, 42),
                textStyle: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              icon: const Icon(Icons.shuffle_rounded, size: 19),
              label: const Text('Рецепт на денот'),
            ),
    );
  }
}
