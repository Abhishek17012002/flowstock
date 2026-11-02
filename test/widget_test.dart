// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.todosFuture});

  final Future<List<Map<String, dynamic>>> todosFuture;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: todosFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView(
          children: snapshot.data!
              .map((todo) => Text(todo['name'] as String))
              .toList(),
        );
      },
    );
  }
}

void main() {
  testWidgets('displays todos returned by Supabase', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomePage(
          todosFuture: Future.value([
            {'name': 'Buy groceries'},
            {'name': 'Finish report'},
          ]),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Buy groceries'), findsOneWidget);
    expect(find.text('Finish report'), findsOneWidget);
  });
}
