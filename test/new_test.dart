// ...existing code...
import 'package:flutter_test/flutter_test.dart';
import 'package:setstate_todo/main.dart';

void main() {
  testWidgets('app shows appbar title', (WidgetTester tester) async {
    await tester.pumpWidget(const SetStateTodoApp());
    expect(find.text('ToDo — setState (Exemplo)'), findsOneWidget);
  });
}
// ...existing code...