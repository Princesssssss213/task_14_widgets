import 'package:flutter_test/flutter_test.dart';
import 'package:task_14_widgets/main.dart';

void main() {
  testWidgets('Приложение запускается', (WidgetTester tester) async {
    await tester.pumpWidget(const Task14App());
    expect(find.text('Практика №14: Виджеты'), findsOneWidget);
  });
}