import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:setstate_todo/main.dart';

void main() {
  testWidgets('app shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const SetStateTodoApp());
    expect(find.text('ToDo — setState (Exemplo)'), findsOneWidget);
  });
}