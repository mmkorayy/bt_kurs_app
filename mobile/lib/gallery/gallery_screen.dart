import 'package:material_ui/material_ui.dart';

import '../design_system/appointment_row.dart';
import '../design_system/bookpal_button.dart';
import '../design_system/day_strip.dart';
import '../design_system/floating_toolbar.dart';
import '../design_system/next_appointment_card.dart';
import '../design_system/status.dart';
import '../design_system/status_chip.dart';
import '../design_system/tokens.dart';

/// Geçici kontrol ekranı: tasarım sistemindeki her parça her hâliyle.
/// Çalıştırmak için: flutter run -t lib/main_gallery.dart
class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    Widget title(String t) => Padding(
          padding: const EdgeInsets.only(top: BookpalSpace.s6, bottom: BookpalSpace.s2),
          child: Text(t, style: type.titleMedium),
        );
    return Container(
      decoration: const BoxDecoration(gradient: bookpalBackground),
      child: Scaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(BookpalSpace.s4),
            children: [
              Text('Bileşenler', style: type.headlineMedium),
              title('Düğmeler'),
              Wrap(spacing: BookpalSpace.s2, runSpacing: BookpalSpace.s2, children: [
                BookpalButton(label: 'Seansı başlat', onPressed: () {}),
                BookpalButton(label: 'Tamamla', onPressed: () {}, kind: BookpalButtonKind.secondary, icon: Icons.check),
                BookpalButton(label: 'Vazgeç', onPressed: () {}, kind: BookpalButtonKind.ghost),
                const BookpalButton(label: 'Devre dışı', onPressed: null),
              ]),
              title('Durum etiketleri'),
              Wrap(spacing: BookpalSpace.s2, runSpacing: BookpalSpace.s2, children: [
                for (final s in ChipStatus.values) StatusChip(status: s),
              ]),
              title('Sıradaki kartı'),
              NextAppointmentCard(
                clientName: 'Ayşe Yılmaz',
                timeRange: '11:00–12:00',
                remainingText: '25 dk kaldı',
                remainingSoon: false,
                inSession: false,
                onStart: () {},
                onComplete: () {},
              ),
              const SizedBox(height: BookpalSpace.s2),
              NextAppointmentCard(
                clientName: 'Ali Veli',
                timeRange: '14:00–15:00',
                remainingText: '10 dk kaldı',
                remainingSoon: true,
                inSession: true,
                onStart: () {},
                onComplete: () {},
              ),
              const SizedBox(height: BookpalSpace.s2),
              const NextAppointmentEmpty(),
              title('Randevu satırları'),
              const AppointmentRow(clientName: 'Zeynep Kara', timeRange: '09:00–10:00', status: ChipStatus.completed),
              const SizedBox(height: BookpalSpace.s2),
              const AppointmentRow(
                clientName: 'Abdurrahman Gündoğdu-Karaosmanoğlu Yıldırımoğlu',
                timeRange: '15:30–16:30',
                status: ChipStatus.scheduled,
              ),
              const SizedBox(height: BookpalSpace.s2),
              const AppointmentRow(clientName: 'Mert Demir', timeRange: '17:00–18:00', status: ChipStatus.cancelled),
              title('Gün şeridi'),
              DayStrip(selectedDate: DateTime.now(), onSelect: (_) {}, appointmentCount: (d) => d.weekday.isOdd ? 1 : 0),
              title('Araç çubuğu'),
              FloatingToolbar(selected: ToolbarTarget.today, onSelect: (_) {}, onAdd: () {}),
              const SizedBox(height: BookpalSpace.s6),
            ],
          ),
        ),
      ),
    );
  }
}
