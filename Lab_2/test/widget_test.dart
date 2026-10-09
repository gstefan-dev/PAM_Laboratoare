import 'package:flutter_test/flutter_test.dart';
import 'package:lab20/main.dart';

void main() {
  testWidgets('Home se încarcă', (tester) async {
    await tester.pumpWidget(const GemStoreApp());
    expect(find.text('GemStore'), findsOneWidget);
  });
}
