import 'package:material_ui/material_ui.dart';

import 'style.dart';

class RecipeSearch extends StatefulWidget {
  const RecipeSearch({super.key, required this.hint, required this.onChanged});
  final String hint;
  final ValueChanged<String> onChanged;
  @override
  State<RecipeSearch> createState() => _RecipeSearchState();
}

class _RecipeSearchState extends State<RecipeSearch> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: line),
    );
    return TextField(
      controller: controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(color: muted),
        fillColor: Colors.white,
        filled: true,
        prefixIcon: const Icon(Icons.search_rounded, color: muted, size: 24),
        suffixIcon: ValueListenableBuilder(
          valueListenable: controller,
          builder: (_, value, _) => value.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: 'Исчисти',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    controller.clear();
                    widget.onChanged('');
                  },
                ),
        ),
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: accent),
        ),
      ),
    );
  }
}
