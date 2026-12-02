import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bookpal_mobile/design_system/appointment_row.dart';
import 'package:bookpal_mobile/design_system/bookpal_button.dart';
import 'package:bookpal_mobile/design_system/day_strip.dart';
import 'package:bookpal_mobile/design_system/floating_toolbar.dart';
import 'package:bookpal_mobile/design_system/next_appointment_card.dart';
import 'package:bookpal_mobile/design_system/status.dart';
import 'package:bookpal_mobile/design_system/status_chip.dart';
import 'package:bookpal_mobile/design_system/theme.dart';

Widget host(Widget child) => MaterialApp(theme: buildBookpalTheme(), home: Scaffold(body: Center(child: child)));

const longName = 'Abdurrahman Gündoğdu-Karaosmanoğlu Yıldırımoğlu';

void main() {
  testWidgets('BookpalButton is at least 48 tall and calls onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(host(BookpalButton(label: 'Kaydet', onPressed: () => taps++)));
    expect(tester.getSize(find.byType(BookpalButton)).height, greaterThanOrEqualTo(48));
    await tester.tap(find.text('Kaydet'));
    expect(taps, 1);
  });

  testWidgets('disabled BookpalButton can be tapped without error', (tester) async {
    await tester.pumpWidget(host(const BookpalButton(label: 'Devre dışı', onPressed: null)));
    await tester.tap(find.text('Devre dışı'), warnIfMissed: false);
    expect(tester.takeException(), isNull);
  });

  testWidgets('StatusChip shows each label', (tester) async {
    for (final s in ChipStatus.values) {
      await tester.pumpWidget(host(StatusChip(status: s)));
      expect(find.text(s.label), findsOneWidget);
    }
  });

  testWidgets('NextAppointmentCard start and complete', (tester) async {
    var started = 0, completed = 0;
    Widget card(bool inSession) => host(NextAppointmentCard(
          clientName: 'Ayşe Yılmaz',
          timeRange: '11:00–12:00',
          remainingText: '25 dk kaldı',
          remainingSoon: false,
          inSession: inSession,
          onStart: () => started++,
          onComplete: () => completed++,
        ));
    await tester.pumpWidget(card(false));
    expect(find.text('Sıradaki'), findsOneWidget);
    await tester.tap(find.text('Seansı başlat'));
    expect(started, 1);
    await tester.pumpWidget(card(true));
    expect(find.text('Seans sürüyor'), findsOneWidget);
    await tester.tap(find.text('Tamamla'));
    expect(completed, 1);
  });

  testWidgets('NextAppointmentEmpty text', (tester) async {
    await tester.pumpWidget(host(const NextAppointmentEmpty()));
    expect(find.text('Bu gün için randevu yok'), findsOneWidget);
  });

  testWidgets('DayStrip shows Monday-first week and selects a day', (tester) async {
    DateTime? picked;
    await tester.pumpWidget(host(DayStrip(
      selectedDate: DateTime(2026, 12, 2),
      onSelect: (d) => picked = d,
      appointmentCount: (d) => d.day == 2 ? 3 : 0,
    )));
    for (final w in ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz']) {
      expect(find.text(w), findsOneWidget);
    }
    expect(find.text('30'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
    await tester.tap(find.text('4'));
    expect(picked, DateTime(2026, 12, 4));
  });

  testWidgets('FloatingToolbar labels and callbacks', (tester) async {
    ToolbarTarget? selected;
    var adds = 0;
    await tester.pumpWidget(host(FloatingToolbar(
      selected: ToolbarTarget.today,
      onSelect: (t) => selected = t,
      onAdd: () => adds++,
    )));
    for (final l in ['Bugün', 'Hafta', '+ Randevu', 'Danışanlar']) {
      expect(find.text(l), findsOneWidget);
    }
    await tester.tap(find.text('Hafta'));
    expect(selected, ToolbarTarget.week);
    await tester.tap(find.text('+ Randevu'));
    expect(adds, 1);
  });

  testWidgets('long name at 360 wide with large text does not overflow', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: buildBookpalTheme(),
      home: MediaQuery(
        data: const MediaQueryData(size: Size(360, 800), textScaler: TextScaler.linear(2.0)),
        child: Scaffold(
          body: ListView(children: [
            NextAppointmentCard(
              clientName: longName,
              timeRange: '11:00–12:00',
              remainingText: '1 sa 30 dk kaldı',
              remainingSoon: true,
              inSession: false,
              onStart: () {},
              onComplete: () {},
            ),
            const AppointmentRow(clientName: longName, timeRange: '14:00–15:00', status: ChipStatus.cancelled),
            DayStrip(selectedDate: DateTime(2026, 12, 2), onSelect: (_) {}, appointmentCount: (_) => 1),
            FloatingToolbar(selected: ToolbarTarget.today, onSelect: (_) {}, onAdd: () {}),
          ]),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
  });
}
