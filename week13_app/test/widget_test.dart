import 'package:flutter_test/flutter_test.dart';

import 'package:week13_app/main.dart';

void main() {
  testWidgets('Hello World test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Hello World'), findsWidgets);
  });
}
