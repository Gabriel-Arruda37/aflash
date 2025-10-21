// ...existing code...
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setstate_todo/main.dart';

void main() {
  testWidgets('adds a todo item', (WidgetTester tester) async {
    await tester.pumpWidget(const SetStateTodoApp());

    // abrir diálogo
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // digitar título e adicionar
    await tester.enterText(find.byType(TextField), 'Comprar leite');
    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();

    expect(find.text('Comprar leite'), findsOneWidget);
  });

  testWidgets('toggles todo done checkbox', (WidgetTester tester) async {
    await tester.pumpWidget(const SetStateTodoApp());

    // adicionar item
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Tarefa de teste');
    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();

    final checkboxFinder = find.byType(Checkbox).first;
    Checkbox checkbox = tester.widget<Checkbox>(checkboxFinder);
    expect(checkbox.value, isFalse);

    await tester.tap(checkboxFinder);
    await tester.pumpAndSettle();

    checkbox = tester.widget<Checkbox>(checkboxFinder);
    expect(checkbox.value, isTrue);
  });

  testWidgets('removes todo by swipe (dismissible)', (WidgetTester tester) async {
    await tester.pumpWidget(const SetStateTodoApp());

    // adicionar item
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Remover essa tarefa');
    await tester.tap(find.text('Adicionar'));
    await tester.pumpAndSettle();

    expect(find.text('Remover essa tarefa'), findsOneWidget);

    // arrastar para esquerda para remover
    await tester.drag(find.text('Remover essa tarefa'), const Offset(-500.0, 0.0));
    await tester.pumpAndSettle();

    expect(find.text('Remover essa tarefa'), findsNothing);
  });
}
// ...existing code...