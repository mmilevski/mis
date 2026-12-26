import 'package:material_ui/material_ui.dart';

import 'style.dart';

class LoadView<T> extends StatelessWidget {
  const LoadView({
    super.key,
    required this.future,
    required this.retry,
    required this.content,
  });
  final Future<T> future;
  final VoidCallback retry;
  final Widget Function(T) content;

  @override
  Widget build(BuildContext context) => FutureBuilder<T>(
    future: future,
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (snapshot.hasError) {
        return Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.cloud_off_outlined, color: muted, size: 40),
                const SizedBox(height: 12),
                const Text(
                  'Не успеавме да ги вчитаме податоците.',
                  textAlign: TextAlign.center,
                ),
                TextButton.icon(
                  onPressed: retry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Обиди се повторно'),
                ),
              ],
            ),
          ),
        );
      }
      return content(snapshot.requireData);
    },
  );
}

class EmptyResults extends StatelessWidget {
  const EmptyResults({super.key});
  @override
  Widget build(BuildContext context) => const Center(
    child: Text(
      'Нема резултати. Пробај со друг збор.',
      textAlign: TextAlign.center,
      style: TextStyle(color: muted),
    ),
  );
}
