import 'package:material_ui/material_ui.dart';

import '../today/today_logic.dart';
import 'tokens.dart';

/// Seçili günün haftası (Pazartesi başlar). Randevusu olan günün altında nokta var.
class DayStrip extends StatelessWidget {
  const DayStrip({super.key, required this.selectedDate, required this.onSelect, required this.appointmentCount});

  final DateTime selectedDate;
  final ValueChanged<DateTime> onSelect;
  final int Function(DateTime day) appointmentCount;

  @override
  Widget build(BuildContext context) {
    final days = weekOf(selectedDate);
    return Row(
      spacing: BookpalSpace.s1,
      children: [
        for (var i = 0; i < days.length; i++)
          Expanded(
            child: _DayCell(
              weekday: turkishWeekdayShort[i],
              day: days[i],
              selected: isSameDay(days[i], selectedDate),
              hasAppointments: appointmentCount(days[i]) > 0,
              onTap: () => onSelect(days[i]),
            ),
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.weekday, required this.day, required this.selected, required this.hasAppointments, required this.onTap});

  final String weekday;
  final DateTime day;
  final bool selected;
  final bool hasAppointments;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : BookpalColors.fg;
    final sub = selected ? Colors.white.withValues(alpha: 0.85) : BookpalColors.muted;
    return Semantics(
      button: true,
      selected: selected,
      label: longTurkishDate(day),
      child: Material(
        color: selected ? BookpalColors.teal : BookpalColors.surface.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
                child: ExcludeSemantics(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(weekday, style: TextStyle(fontSize: 11, color: sub)),
                      Text('${day.day}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: fg)),
                      const SizedBox(height: 2),
                      Container(
                        width: 5,
                        height: 5,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: hasAppointments ? (selected ? Colors.white : BookpalColors.teal) : Colors.transparent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
