import 'package:flutter_test/flutter_test.dart';

import 'package:bookpal_mobile/main.dart';

void main() {
  testWidgets('app starts on the Today screen', (tester) async {
    await tester.pumpWidget(const BookpalApp());
    expect(find.text('Sıradaki'), findsOneWidget);
  });
}
