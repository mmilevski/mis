import 'package:material_ui/material_ui.dart';

import 'style.dart';

class FoodImage extends StatelessWidget {
  const FoodImage(this.url, {super.key, this.fit = BoxFit.cover});
  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    const placeholder = Center(
      child: Icon(Icons.restaurant_rounded, color: muted),
    );
    if (url.isEmpty) return placeholder;
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}
