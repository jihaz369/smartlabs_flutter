import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartlab_ai/widgets/value_card.dart';

void main() {
  testWidgets('ValueCard displays label and value', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ValueCard(label: 'Test', value: '42 Ω', color: Colors.cyan),
        ),
      ),
    );
    expect(find.text('Test'), findsOneWidget);
    expect(find.text('42 Ω'), findsOneWidget);
  });
}
