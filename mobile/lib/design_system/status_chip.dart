import 'package:material_ui/material_ui.dart';

import 'status.dart';
import 'tokens.dart';

/// Durum her zaman renk, ikon ve yazıyla birlikte gösterilir.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final ChipStatus status;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon) = switch (status) {
      ChipStatus.scheduled => (BookpalColors.teal.withValues(alpha: 0.12), BookpalColors.teal, Icons.event),
      ChipStatus.soon => (BookpalColors.terracotta.withValues(alpha: 0.14), BookpalColors.terracottaDark, Icons.notifications),
      ChipStatus.completed => (BookpalColors.teal, Colors.white, Icons.check),
      ChipStatus.cancelled => (BookpalColors.danger.withValues(alpha: 0.10), BookpalColors.danger, Icons.close),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(BookpalRadius.pill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
          Text(status.label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }
}
