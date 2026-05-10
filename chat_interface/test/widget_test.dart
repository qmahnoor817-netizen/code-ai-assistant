import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chat_interface/main.dart'; // Change chat_interface if your project name is different

void main() {
  testWidgets('Code AI App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CodeAIApp());

    // Verify that app bar shows up
    expect(find.text('Code AI Assistant'), findsOneWidget);

    // Verify chat input exists
    expect(find.byType(TextField), findsOneWidget);
  });
}