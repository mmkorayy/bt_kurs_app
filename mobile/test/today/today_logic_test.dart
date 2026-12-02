import 'package:flutter_test/flutter_test.dart';

import 'package:bookpal_mobile/design_system/status.dart';
import 'package:bookpal_mobile/today/appointment.dart';
import 'package:bookpal_mobile/today/today_logic.dart';

final day = DateTime(2026, 12, 2); // Çarşamba
final now = DateTime(2026, 12, 2, 10, 0);

Appointment appt(int id, int h, [int m = 0, AppointmentStatus status = AppointmentStatus.scheduled, DateTime? date]) {
  final d = date ?? day;
  final start = DateTime(d.year, d.month, d.day, h, m);
  return Appointment(
    id: id,
    clientName: 'Danışan $id',
    start: start,
    end: start.add(const Duration(hours: 1)),
    status: status,
  );
}

void main() {
  group('nextAppointment', () {
    test('picks the earliest scheduled one of that day', () {
      final list = [appt(2, 14), appt(1, 11), appt(3, 9, 0, AppointmentStatus.completed)];
      expect(nextAppointment(list, day)?.id, 1);
    });
    test('skips cancelled and completed', () {
      final list = [appt(1, 11, 0, AppointmentStatus.cancelled), appt(2, 12, 0, AppointmentStatus.completed)];
      expect(nextAppointment(list, day), isNull);
    });
    test('ignores other days', () {
      expect(nextAppointment([appt(1, 11, 0, AppointmentStatus.scheduled, DateTime(2026, 12, 3))], day), isNull);
    });
  });

  group('remainingText', () {
    test('minutes, hours, both', () {
      expect(remainingText(appt(1, 10, 45), now), '45 dk kaldı');
      expect(remainingText(appt(1, 12), now), '2 sa kaldı');
      expect(remainingText(appt(1, 11, 30), now), '1 sa 30 dk kaldı');
    });
    test('now or already started is Şimdi', () {
      expect(remainingText(appt(1, 10), now), 'Şimdi');
      expect(remainingText(appt(1, 9, 55), now), 'Şimdi');
    });
    test('another day shows the date', () {
      expect(remainingText(appt(1, 10, 0, AppointmentStatus.scheduled, DateTime(2026, 12, 3)), now), '3 Aralık');
    });
  });

  test('isStartingSoon is 0 to 15 minutes, same day only', () {
    expect(isStartingSoon(appt(1, 10, 15), now), isTrue);
    expect(isStartingSoon(appt(1, 10, 16), now), isFalse);
    expect(isStartingSoon(appt(1, 9, 50), now), isFalse);
    expect(isStartingSoon(appt(1, 10, 5, AppointmentStatus.scheduled, DateTime(2026, 12, 3)), now), isFalse);
  });

  test('displayStatus', () {
    expect(displayStatus(appt(1, 9, 0, AppointmentStatus.completed), now), ChipStatus.completed);
    expect(displayStatus(appt(1, 11, 0, AppointmentStatus.cancelled), now), ChipStatus.cancelled);
    expect(displayStatus(appt(1, 11), now), ChipStatus.soon);
    expect(displayStatus(appt(1, 11, 1), now), ChipStatus.scheduled);
    expect(displayStatus(appt(1, 10, 30, AppointmentStatus.scheduled, DateTime(2026, 12, 3)), now), ChipStatus.scheduled);
  });

  test('ChipStatus labels', () {
    expect(ChipStatus.values.map((s) => s.label), ['Planlandı', 'Yaklaşıyor', 'Tamamlandı', 'İptal']);
  });

  test('weekOf starts on Monday', () {
    final w = weekOf(day);
    expect(w.length, 7);
    expect(w.first, DateTime(2026, 11, 30));
    expect(w.last, DateTime(2026, 12, 6));
    expect(weekOf(DateTime(2026, 12, 6)).first, DateTime(2026, 11, 30));
  });

  test('Turkish dates', () {
    expect(longTurkishDate(day), '2 Aralık, Çarşamba');
    expect(shortTurkishDate(DateTime(2026, 1, 15)), '15 Ocak');
    expect(turkishWeekdayShort, ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz']);
  });

  test('timeRange uses an en dash and two digits', () {
    expect(appt(1, 9, 5).timeRange, '09:05–10:05');
  });
}
