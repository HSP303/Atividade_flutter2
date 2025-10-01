import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart'; 

void main() {
  testWidgets('Add and remove a todo', (tester) async {

    await tester.pumpWidget(const TodoList());


    await tester.enterText(find.byType(TextField), 'hi');

    await tester.tap(find.byType(FloatingActionButton));


    await tester.pump();

    expect(find.text('hi'), findsOneWidget);


    await tester.drag(find.byType(Dismissible), const Offset(500, 0));

    await tester.pumpAndSettle();

    expect(find.text('hi'), findsNothing);
  });
}
