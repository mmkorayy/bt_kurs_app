import '../design_system/status.dart';
import 'appointment.dart';

const List<String> turkishWeekdayShort = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
const List<String> _weekdayLong = ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar'];
const List<String> _months = [
  'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
  'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık',
];

bool isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Seçili günün en erken planlı randevusu; yoksa null.
Appointment? nextAppointment(List<Appointment> all, DateTime day) {
  Appointment? best;
  for (final a in all) {
    if (a.status != AppointmentStatus.scheduled || !isSameDay(a.start, day)) continue;
    if (best == null || a.start.isBefore(best.start)) best = a;
  }
  return best;
}

int _minutesUntil(Appointment a, DateTime now) => a.start.difference(now).inMinutes;

String remainingText(Appointment a, DateTime now) {
  if (!isSameDay(a.start, now)) return shortTurkishDate(a.start);
  final min = _minutesUntil(a, now);
  if (min <= 0) return 'Şimdi';
  final h = min ~/ 60;
  final m = min % 60;
  if (h == 0) return '$m dk kaldı';
  if (m == 0) return '$h sa kaldı';
  return '$h sa $m dk kaldı';
}

/// Başlangıca 15 dakika ya da daha az kalınca kalan süre vurgulanır.
bool isStartingSoon(Appointment a, DateTime now) {
  if (!isSameDay(a.start, now)) return false;
  final min = _minutesUntil(a, now);
  return min >= 0 && min <= 15;
}

ChipStatus displayStatus(Appointment a, DateTime now) {
  switch (a.status) {
    case AppointmentStatus.completed:
      return ChipStatus.completed;
    case AppointmentStatus.cancelled:
      return ChipStatus.cancelled;
    case AppointmentStatus.scheduled:
      if (isSameDay(a.start, now)) {
        final min = _minutesUntil(a, now);
        if (min >= 0 && min <= 60) return ChipStatus.soon;
      }
      return ChipStatus.scheduled;
  }
}

/// Hafta Pazartesi başlar. Gün eklemek için takvim alanları kullanılır, saat farkı değil.
List<DateTime> weekOf(DateTime date) {
  final monday = DateTime(date.year, date.month, date.day - (date.weekday - DateTime.monday));
  return [for (var i = 0; i < 7; i++) DateTime(monday.year, monday.month, monday.day + i)];
}

/// "2 Aralık, Çarşamba"
String longTurkishDate(DateTime d) => '${shortTurkishDate(d)}, ${_weekdayLong[d.weekday - 1]}';

/// "15 Ocak"
String shortTurkishDate(DateTime d) => '${d.day} ${_months[d.month - 1]}';
