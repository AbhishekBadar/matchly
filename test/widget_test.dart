import 'package:flutter_test/flutter_test.dart';
import 'package:matchly/main.dart';

void main() {
  testWidgets('App renders smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MatchlyApp());
    expect(find.text('Chenango, New York'), findsOneWidget);
  });
}
