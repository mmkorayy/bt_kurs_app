import 'appointment.dart';

/// Örnek veri (sunucuya bağlanana kadar). Saatler şu ana göre kurulur ki ekran her açılışta
/// "sıradaki", "yaklaşıyor", "tamamlandı" ve "iptal" durumlarını gösterebilsin.
/// Başlangıç noktası 02:00–16:00 arasına çekilir: gün sınırı aşılmaz (geç saatte
/// randevular gerçek saatten önce kalır ve "Şimdi" görünür).
List<Appointment> sampleAppointments(DateTime now) {
  final rounded = now.hour * 60 + (now.minute < 30 ? 0 : 30);
  final anchor = rounded.clamp(2 * 60, 16 * 60);
  final today = DateTime(now.year, now.month, now.day);

  Appointment item(int id, String name, int offset,
      {AppointmentStatus status = AppointmentStatus.scheduled, int dayOffset = 0}) {
    final minutes = anchor + offset;
    final start = DateTime(today.year, today.month, today.day + dayOffset, minutes ~/ 60, minutes % 60);
    return Appointment(
      id: id,
      clientName: name,
      start: start,
      end: start.add(const Duration(hours: 1)),
      status: status,
    );
  }

  return [
    item(1, 'Zeynep Kara', -120, status: AppointmentStatus.completed),
    item(2, 'Ayşe Yılmaz', 30),
    item(3, 'Ali Veli', 120),
    item(4, 'Mert Demir', 240),
    item(5, 'Elif Şahin', 300, status: AppointmentStatus.cancelled),
    item(6, 'Can Aydın', 60, dayOffset: 1),
    item(7, 'Deniz Koç', 180, dayOffset: 1),
    item(8, 'Selin Arslan', 90, dayOffset: 2),
  ];
}
