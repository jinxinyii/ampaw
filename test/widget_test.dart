import 'package:ampaw/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('setup screen opens the ampaw grid', (WidgetTester tester) async {
    await tester.pumpWidget(const AmpawApp());

    expect(find.text('Ampaw'), findsOneWidget);
    expect(find.text('Simulan!'), findsOneWidget);

    await tester.tap(find.text('Simulan!'));
    await tester.pumpAndSettle();

    expect(find.text('Pumili ng Ampaw'), findsOneWidget);
    expect(find.text('Natira: 12 ampaw'), findsOneWidget);
  });
}
