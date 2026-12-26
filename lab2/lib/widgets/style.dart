import 'package:material_ui/material_ui.dart';

const accent = Color(0xFFC84020);
const ink = Color(0xFF242720);
const muted = Color(0xFF676860);
const paper = Color(0xFFFAF9F5);
const line = Color(0xFFEAE7DF);
const peach = Color(0xFFFFE9DB);

bool compactHeight(BuildContext context) {
  final available =
      MediaQuery.sizeOf(context).height -
      MediaQuery.viewInsetsOf(context).bottom;
  return available < 440;
}

const heading = TextStyle(
  fontSize: 32,
  height: 1.18,
  letterSpacing: -1.2,
  fontWeight: FontWeight.w800,
  color: ink,
);
const subtitle = TextStyle(
  fontSize: 19,
  fontWeight: FontWeight.w800,
  color: ink,
);
const surfaceShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(20)),
  side: BorderSide(color: line),
);

class CenteredPage extends StatelessWidget {
  const CenteredPage({super.key, required this.child, this.width = 1080});
  final Widget child;
  final double width;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: child,
        ),
      ),
    ),
  );
}
