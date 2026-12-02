import 'package:material_ui/material_ui.dart';

import 'status.dart';
import 'status_chip.dart';
import 'tokens.dart';

/// "Günün kalanı" satırı: baş harf, ad (tek satır, kısaltılır), saat aralığı, durum.
class AppointmentRow extends StatelessWidget {
  const AppointmentRow({super.key, required this.clientName, required this.timeRange, required this.status});

  final String clientName;
  final String timeRange;
  final ChipStatus status;

  @override
  Widget build(BuildContext context) {
    final initial = clientName.isEmpty ? '?' : clientName.characters.first.toUpperCase();
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: BookpalColors.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(BookpalRadius.row),
      ),
      child: Row(
        spacing: 10,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: BookpalColors.teal.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(initial, style: const TextStyle(fontFamily: 'serif', fontWeight: FontWeight.w700, color: BookpalColors.teal)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(clientName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(timeRange, style: const TextStyle(fontSize: 13, color: BookpalColors.muted)),
              ],
            ),
          ),
          // Büyük yazı boyutunda etiket küçülür; adın alanını yemez.
          Flexible(
            child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerRight, child: StatusChip(status: status)),
          ),
        ],
      ),
    );
  }
}
