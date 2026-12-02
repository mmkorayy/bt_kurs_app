/// Durum adları API ile aynıdır (`scheduled`, `completed`, `cancelled`).
enum AppointmentStatus { scheduled, completed, cancelled }

class Appointment {
  const Appointment({
    required this.id,
    required this.clientName,
    required this.start,
    required this.end,
    this.status = AppointmentStatus.scheduled,
  });

  final int id;
  final String clientName;

  /// Yerel saat; başlangıç ve bitiş aynı gündedir.
  final DateTime start;
  final DateTime end;
  final AppointmentStatus status;

  Appointment copyWith({AppointmentStatus? status}) => Appointment(
        id: id,
        clientName: clientName,
        start: start,
        end: end,
        status: status ?? this.status,
      );

  /// `14:00–15:00` biçimi, en–tire ile.
  String get timeRange => '${_hhmm(start)}–${_hhmm(end)}';
}

String _two(int n) => n.toString().padLeft(2, '0');
String _hhmm(DateTime t) => '${_two(t.hour)}:${_two(t.minute)}';
