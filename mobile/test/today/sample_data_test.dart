import 'package:flutter_test/flutter_test.dart';

import 'package:bookpal_mobile/today/appointment.dart';
import 'package:bookpal_mobile/today/sample_data.dart';
import 'package:bookpal_mobile/today/today_logic.dart';

void main() {
  for (final now in [
    DateTime(2026, 12, 2, 10, 0),
    DateTime(2026, 12, 2, 22, 30),
    DateTime(2026, 12, 2, 0, 10),
  ]) {
    test('sample data is sensible at ${now.hour}:${now.minute}', () {
      final list = sampleAppointments(now);
      for (final a in list) {
        expect(isSameDay(a.start, a.end), isTrue, reason: a.clientName);
      }
      final today = list.where((a) => isSameDay(a.start, now)).toList();
      expect(today, isNotEmpty);
      expect(nextAppointment(list, now), isNotNull);
      expect(today.any((a) => a.status == AppointmentStatus.completed), isTrue);
      expect(today.any((a) => a.status == AppointmentStatus.cancelled), isTrue);
      final tomorrow = DateTime(now.year, now.month, now.day + 1);
      final after = DateTime(now.year, now.month, now.day + 2);
      expect(list.any((a) => isSameDay(a.start, tomorrow)), isTrue);
      expect(list.any((a) => isSameDay(a.start, after)), isTrue);
    });
  }
}
