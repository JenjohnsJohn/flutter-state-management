import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_state_management/main.dart';

void main() {
  testWidgets('local visibility does not reset shared quantity', (tester) async {
    await tester.pumpWidget(const CartDemo());
    for (final label in ['Add','Toggle price','Add']) {
      await tester.tap(find.text(label));
      await tester.pump();
    }
    expect(find.text('Items: 2'), findsOneWidget);
    expect(find.text('Total: 6 EUR'), findsOneWidget);
  });
}
