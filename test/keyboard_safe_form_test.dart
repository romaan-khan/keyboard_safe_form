import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keyboard_safe_form/keyboard_safe_form.dart';

void main() {
  test(
    'reserved height is stable',
    () => expect(reservedErrorHeight(), greaterThan(20)),
  );
  test('scroll offset only when covered', () {
    expect(
      scrollOffsetForField(
        fieldTop: 100,
        fieldHeight: 50,
        viewportHeight: 800,
        keyboardHeight: 300,
      ),
      0,
    );
    expect(
      scrollOffsetForField(
        fieldTop: 500,
        fieldHeight: 50,
        viewportHeight: 800,
        keyboardHeight: 300,
      ),
      greaterThan(0),
    );
  });
  testWidgets('submit stays visible', (t) async {
    await t.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: KeyboardSafeForm(children: [TextField()], submit: Text('Go')),
        ),
      ),
    );
    expect(find.text('Go'), findsOneWidget);
  });
}
