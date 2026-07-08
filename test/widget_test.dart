// Basic smoke test: the app boots and shows the search screen with the
// bottom navigation between "Buscar" and "Favoritos".

import 'package:flutter_test/flutter_test.dart';

import 'package:livraria/main.dart';

void main() {
  testWidgets('App starts on search screen and navigates to favorites',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LivrariaApp());

    expect(find.text('Buscar livros'), findsOneWidget);
    expect(find.text('Favoritos'), findsOneWidget);

    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();

    expect(find.text('Seus livros favoritos aparecerão aqui.'), findsOneWidget);
  });
}
