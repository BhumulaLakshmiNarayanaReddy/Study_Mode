// This is a basic Flutter widget test.
//
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study_mode/main.dart';

void main() {
  testWidgets('Study Mode app loads', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: StudyModeApp()));

    // Verify that the app loads with the correct title
    expect(find.text('Study Mode'), findsOneWidget);
  });
}