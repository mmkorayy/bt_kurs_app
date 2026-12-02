import 'package:material_ui/material_ui.dart';

import 'bookpal_button.dart';
import 'tokens.dart';

const _cardShadow = [BoxShadow(color: Color(0x1F2A7F7A), blurRadius: 8, offset: Offset(0, 2))];

/// Ekranın ana hedefi: sıradaki randevu ve tek ana eylem.
class NextAppointmentCard extends StatelessWidget {
  const NextAppointmentCard({
    super.key,
    required this.clientName,
    required this.timeRange,
    required this.remainingText,
    required this.remainingSoon,
    required this.inSession,
    required this.onStart,
    required this.onComplete,
  });

  final String clientName;
  final String timeRange;
  final String remainingText;

  /// Başlangıca 15 dakika ya da daha az kaldıysa kalan süre terracotta tonunda.
  final bool remainingSoon;
  final bool inSession;
  final VoidCallback onStart;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    final pillBg = remainingSoon
        ? BookpalColors.terracotta.withValues(alpha: 0.14)
        : BookpalColors.teal.withValues(alpha: 0.12);
    final pillFg = remainingSoon ? BookpalColors.terracottaDark : BookpalColors.teal;
    return _CardShell(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: BookpalSpace.s2,
          runSpacing: BookpalSpace.s1,
          children: [
            Text(
              inSession ? 'Seans sürüyor' : 'Sıradaki',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: BookpalColors.teal),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: pillBg, borderRadius: BorderRadius.circular(BookpalRadius.pill)),
              child: Text(remainingText, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: pillFg)),
            ),
          ],
        ),
        Text(clientName, style: type.titleLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
        Text(timeRange, style: const TextStyle(color: BookpalColors.muted, fontFeatures: [FontFeature.tabularFigures()])),
        const SizedBox(height: BookpalSpace.s1),
        inSession
            ? BookpalButton(label: 'Tamamla', onPressed: onComplete, kind: BookpalButtonKind.secondary, icon: Icons.check, expand: true)
            : BookpalButton(label: 'Seansı başlat', onPressed: onStart, expand: true),
      ],
    );
  }
}

/// Seçili günde planlı randevu kalmadığında.
class NextAppointmentEmpty extends StatelessWidget {
  const NextAppointmentEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      children: [
        const Text('Sıradaki', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: BookpalColors.teal)),
        Text('Bu gün için randevu yok', style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: BookpalColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: const Border(top: BorderSide(color: BookpalColors.teal, width: 6)),
        boxShadow: _cardShadow,
      ),
      padding: const EdgeInsets.all(BookpalSpace.s4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: BookpalSpace.s2,
        children: children,
      ),
    );
  }
}
