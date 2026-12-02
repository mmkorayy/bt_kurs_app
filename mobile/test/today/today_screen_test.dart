import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bookpal_mobile/design_system/theme.dart';
import 'package:bookpal_mobile/today/appointment.dart';
import 'package:bookpal_mobile/today/today_screen.dart';

DateTime clock() => DateTime(2026, 12, 2, 10, 0);

Appointment appt(int id, String name, int h, {AppointmentStatus status = AppointmentStatus.scheduled, int day = 2}) {
  final start = DateTime(2026, 12, day, h);
  return Appointment(id: id, clientName: name, start: start, end: start.add(const Duration(hours: 1)), status: status);
}

final sample = [
  appt(1, 'Ayşe Yılmaz', 11),
  appt(2, 'Ali Veli', 14),
  appt(3, 'Zeynep Kara', 9, status: AppointmentStatus.completed),
  appt(4, 'Mert Demir', 16, status: AppointmentStatus.cancelled),
  appt(5, 'Can Aydın', 10, day: 3),
];

Future<void> pumpScreen(WidgetTester tester, List<Appointment> list) async {
  tester.view.physicalSize = const Size(412, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(theme: buildBookpalTheme(), home: TodayScreen(initial: list, clock: clock)));
}

void main() {
  testWidgets('shows today, the next card and the rest in time order', (tester) async {
    await pumpScreen(tester, sample);
    expect(find.text('Bugün'), findsWidgets);
    expect(find.text('2 Aralık, Çarşamba'), findsOneWidget);
    expect(find.text('Sıradaki'), findsOneWidget);
    expect(find.text('Ayşe Yılmaz'), findsOneWidget);
    expect(find.text('1 sa kaldı'), findsOneWidget);
    expect(find.text('Günün kalanı'), findsOneWidget);
    final y = [for (final n in ['Zeynep Kara', 'Ali Veli', 'Mert Demir']) tester.getTopLeft(find.text(n)).dy];
    expect(y[0] < y[1] && y[1] < y[2], isTrue);
    expect(find.text('Tamamlandı'), findsOneWidget);
    expect(find.text('Planlandı'), findsOneWidget);
    expect(find.text('İptal'), findsOneWidget);
  });

  testWidgets('start then complete moves the card to the next one', (tester) async {
    await pumpScreen(tester, sample);
    await tester.tap(find.text('Seansı başlat'));
    await tester.pump();
    expect(find.text('Seans sürüyor'), findsOneWidget);
    await tester.tap(find.text('Tamamla'));
    await tester.pump();
    expect(find.text('Sıradaki'), findsOneWidget);
    final cardName = find.descendant(of: find.byKey(const Key('next-card')), matching: find.text('Ali Veli'));
    expect(cardName, findsOneWidget);
    expect(find.text('Ayşe Yılmaz'), findsOneWidget);
    expect(find.text('Tamamlandı'), findsNWidgets(2));
  });

  testWidgets('selecting another day shows its date and no soon state', (tester) async {
    await pumpScreen(tester, sample);
    await tester.tap(find.text('3'));
    await tester.pump();
    expect(find.text('Seçili gün'), findsOneWidget);
    expect(find.text('Can Aydın'), findsOneWidget);
    expect(find.text('3 Aralık'), findsOneWidget);
    expect(find.text('Yaklaşıyor'), findsNothing);
  });

  testWidgets('a day with only completed and cancelled shows the empty card and both rows', (tester) async {
    await pumpScreen(tester, [
      appt(1, 'Zeynep Kara', 9, status: AppointmentStatus.completed),
      appt(2, 'Mert Demir', 16, status: AppointmentStatus.cancelled),
    ]);
    expect(find.text('Bu gün için randevu yok'), findsOneWidget);
    expect(find.text('Zeynep Kara'), findsOneWidget);
    expect(find.text('Mert Demir'), findsOneWidget);
  });

  testWidgets('whole screen at 360 wide with text scale 2.0 does not overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: buildBookpalTheme(),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(2.0)),
        child: child!,
      ),
      home: TodayScreen(clock: () => DateTime(2026, 12, 2, 22, 30)),
    ));
    expect(find.text('Tamamlandı'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('toolbar buttons that are not built yet do nothing', (tester) async {
    await pumpScreen(tester, sample);
    for (final l in ['Hafta', 'Danışanlar', '+ Randevu']) {
      await tester.tap(find.text(l));
      await tester.pump();
    }
    expect(tester.takeException(), isNull);
    expect(find.text('Ayşe Yılmaz'), findsOneWidget);
  });
}
