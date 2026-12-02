import 'package:flutter_test/flutter_test.dart';

import 'package:bookpal_mobile/main.dart';

void main() {
  testWidgets('app starts and shows Bookpal', (tester) async {
    await tester.pumpWidget(const BookpalApp());
    expect(find.text('Bookpal'), findsOneWidget);
  });
}
