import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../design_system/appointment_row.dart';
import '../design_system/day_strip.dart';
import '../design_system/floating_toolbar.dart';
import '../design_system/next_appointment_card.dart';
import '../design_system/tokens.dart';
import 'appointment.dart';
import 'sample_data.dart';
import 'today_logic.dart';

/// "Bugün" ekranı (örnek veriyle). Kalan süre dakikada bir güncellenir.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key, this.initial, this.clock = DateTime.now});

  /// Verilmezse `sampleAppointments(clock())` kullanılır.
  final List<Appointment>? initial;
  final DateTime Function() clock;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  late List<Appointment> _appointments;
  late DateTime _now;
  late DateTime _selectedDate;
  int? _sessionId;
  /// Şimdilik yalnızca "Bugün" var; diğer sekmeler sonraki derslere kaldı.
  final ToolbarTarget _target = ToolbarTarget.today;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _now = widget.clock();
    _selectedDate = DateTime(_now.year, _now.month, _now.day);
    _appointments = List.of(widget.initial ?? sampleAppointments(_now));
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => setState(() => _now = widget.clock()));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _setStatus(int id, AppointmentStatus status) {
    final i = _appointments.indexWhere((a) => a.id == id);
    if (i >= 0) _appointments[i] = _appointments[i].copyWith(status: status);
  }

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    final next = nextAppointment(_appointments, _selectedDate);
    final rest = _appointments.where((a) => isSameDay(a.start, _selectedDate) && a.id != next?.id).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    final isToday = isSameDay(_selectedDate, _now);

    return Container(
      decoration: const BoxDecoration(gradient: bookpalBackground),
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(BookpalSpace.s4, BookpalSpace.s4, BookpalSpace.s4, 120),
                children: [
                  Text(isToday ? 'Bugün' : 'Seçili gün', style: type.headlineMedium),
                  Padding(
                    padding: const EdgeInsets.only(top: 2, bottom: BookpalSpace.s3),
                    child: Text(longTurkishDate(_selectedDate), style: type.bodySmall),
                  ),
                  DayStrip(
                    selectedDate: _selectedDate,
                    onSelect: (d) => setState(() {
                      _selectedDate = d;
                      _sessionId = null;
                    }),
                    appointmentCount: (d) => _appointments.where((a) => isSameDay(a.start, d)).length,
                  ),
                  Padding(
                    key: const Key('next-card'),
                    padding: const EdgeInsets.symmetric(vertical: BookpalSpace.s4),
                    child: next == null
                        ? const NextAppointmentEmpty()
                        : NextAppointmentCard(
                            clientName: next.clientName,
                            timeRange: next.timeRange,
                            remainingText: remainingText(next, _now),
                            remainingSoon: isStartingSoon(next, _now),
                            inSession: _sessionId == next.id,
                            onStart: () => setState(() => _sessionId = next.id),
                            onComplete: () => setState(() {
                              _setStatus(next.id, AppointmentStatus.completed);
                              _sessionId = null;
                            }),
                          ),
                  ),
                  if (rest.isNotEmpty) ...[
                    Text('Günün kalanı', style: type.titleMedium),
                    const SizedBox(height: BookpalSpace.s2),
                    for (final a in rest)
                      Padding(
                        padding: const EdgeInsets.only(bottom: BookpalSpace.s2),
                        child: AppointmentRow(clientName: a.clientName, timeRange: a.timeRange, status: displayStatus(a, _now)),
                      ),
                  ],
                ],
              ),
              Positioned(
                left: BookpalSpace.s4,
                right: BookpalSpace.s4,
                bottom: BookpalSpace.s3,
                child: FloatingToolbar(
                  selected: _target,
                  // Hafta ve Danışanlar ekranları sonraki derslere kaldı: seçim değişmez.
                  onSelect: (_) {},
                  onAdd: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
