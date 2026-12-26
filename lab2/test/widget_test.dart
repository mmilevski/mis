import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:http/testing.dart';
import 'package:vkusno/main.dart';
import 'package:vkusno/services/meal_service.dart';

const pasta = {
  'idMeal': '1',
  'strMeal': 'Green pasta',
  'strCategory': 'Pasta',
  'strInstructions': 'Boil the pasta.',
  'strIngredient1': 'Pasta',
  'strMeasure1': '200 g',
  'strYoutube': 'https://www.youtube.com/watch?v=abc',
};
const soup = {
  'idMeal': '2',
  'strMeal': 'Green soup',
  'strCategory': 'Starter',
  'strInstructions': 'Mix the vegetables.',
  'strIngredient2': 'Peas',
};

void main() {
  final requests = <Uri>[];
  late MealService service;
  setUp(() {
    requests.clear();
    service = MealService(
      MockClient((request) async {
        final url = request.url;
        requests.add(url);
        final body = switch (url.pathSegments.last) {
          'categories.php' => {
            'categories': [
              {'strCategory': 'Pasta'},
              {'strCategory': 'Starter'},
            ],
          },
          'filter.php' => {
            'meals': [pasta],
          },
          'search.php' => {
            'meals': url.queryParameters['s'] == 'xyz' ? null : [pasta, soup],
          },
          'lookup.php' => {
            'meals': [pasta],
          },
          'random.php' => {
            'meals': [soup],
          },
          _ => throw StateError('Unexpected URL: $url'),
        };
        return Response(jsonEncode(body), 200);
      }),
    );
  });

  testWidgets('Search remains usable on a short landscape screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(740, 360);
    tester.view.devicePixelRatio = 1;
    tester.view.viewInsets = const FakeViewPadding(bottom: 165);
    await tester.pumpWidget(VkusnoApp(service: service));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Pasta');
    await tester.pumpAndSettle();
    expect(find.text('Тестенини'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Category search, filtered grid, details and back navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(VkusnoApp(service: service));
    await tester.pumpAndSettle();
    expect(find.text('Рецепти'), findsOneWidget);
    expect(find.text('Предјадења'), findsOneWidget);
    for (final term in ['тест', 'PASta']) {
      await tester.enterText(find.byType(TextField), term);
      await tester.pumpAndSettle();
      expect(find.text('Предјадења'), findsNothing);
      expect(find.text('Тестенини'), findsOneWidget);
    }
    expect(requests.length, 1);
    await tester.tap(find.text('Тестенини'));
    await tester.pumpAndSettle();
    expect(requests.last.queryParameters['c'], 'Pasta');
    expect(find.byType(GridView), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Green');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(requests.last.queryParameters['s'], 'Green');
    expect(find.text('Green soup'), findsNothing);
    await tester.tap(find.text('Green pasta'));
    await tester.pumpAndSettle();
    expect(requests.last.queryParameters['i'], '1');
    expect(find.text('Гледај на YouTube'), findsOneWidget);
    expect(find.text('200 g'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Boil the pasta.'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.textContaining('Нема резултати'), findsOneWidget);
    await tester.tap(find.byTooltip('Исчисти'));
    await tester.pumpAndSettle();
    expect(find.text('Green pasta'), findsOneWidget);
  });

  testWidgets(
    'Random recipe has ingredients, no video, and can be reshuffled',
    (tester) async {
      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      await tester.pumpWidget(VkusnoApp(service: service));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Рецепт на денот'));
      await tester.pumpAndSettle();
      expect(find.text('Green soup'), findsOneWidget);
      expect(find.text('Peas'), findsOneWidget);
      expect(find.text('Гледај на YouTube'), findsNothing);
      await tester.tap(find.byTooltip('Друг рецепт'));
      await tester.pumpAndSettle();
      expect(
        requests.where((url) => url.path.endsWith('random.php')).length,
        2,
      );
    },
  );

  testWidgets('Retry loads the categories after an HTTP failure', (
    tester,
  ) async {
    int calls = 0;
    final flaky = MealService(
      MockClient(
        (_) async => ++calls == 1
            ? Response('offline', 503)
            : Response('{"categories":[{"strCategory":"Pasta"}]}', 200),
      ),
    );
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    await tester.pumpWidget(VkusnoApp(service: flaky));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Обиди се повторно'));
    await tester.pumpAndSettle();
    expect(find.text('Тестенини'), findsOneWidget);
  });
}
