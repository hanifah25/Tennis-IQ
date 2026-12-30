
import 'package:flutter_test/flutter_test.dart';
import 'package:tennis_iq/main.dart';

void main() {
  testWidgets('Tennis IQ app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const TennisIQApp());

    expect(find.byType(TennisIQApp), findsOneWidget);
  });
}
