import 'dart:async';

import 'package:material_ui/material_ui.dart';

class ExamClock extends StatefulWidget {
  const ExamClock({super.key, required this.builder});

  final Widget Function(DateTime now) builder;

  @override
  State<ExamClock> createState() => _ExamClockState();
}

class _ExamClockState extends State<ExamClock> with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scheduleUpdate();
  }

  void _scheduleUpdate() {
    _timer?.cancel();
    final now = DateTime.now();
    final nextMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );
    _timer = Timer(nextMinute.difference(now), _refresh);
  }

  void _refresh() {
    setState(() {});
    _scheduleUpdate();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(DateTime.now());
}
