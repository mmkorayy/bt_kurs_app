import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

enum ToolbarTarget { today, week, clients }

/// Alttaki yüzen hap çubuk; ortada "+ Randevu".
class FloatingToolbar extends StatelessWidget {
  const FloatingToolbar({super.key, required this.selected, required this.onSelect, required this.onAdd});

  final ToolbarTarget selected;
  final ValueChanged<ToolbarTarget> onSelect;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    Widget tab(ToolbarTarget t, String label) => Expanded(
          flex: 3,
          child: _ToolbarButton(
            label: label,
            selected: t == selected,
            onTap: () => onSelect(t),
          ),
        );
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: BookpalColors.surface,
        borderRadius: BorderRadius.circular(BookpalRadius.pill),
        boxShadow: const [BoxShadow(color: Color(0x242B2A2A), blurRadius: 18, offset: Offset(0, 6))],
      ),
      child: Row(
        spacing: 2,
        children: [
          tab(ToolbarTarget.today, 'Bugün'),
          tab(ToolbarTarget.week, 'Hafta'),
          Expanded(flex: 4, child: _ToolbarButton(label: '+ Randevu', add: true, onTap: onAdd)),
          tab(ToolbarTarget.clients, 'Danışanlar'),
        ],
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({required this.label, required this.onTap, this.selected = false, this.add = false});

  final String label;
  final VoidCallback onTap;
  final bool selected;
  final bool add;

  @override
  Widget build(BuildContext context) {
    final bg = add
        ? BookpalColors.terracotta
        : selected
            ? BookpalColors.teal.withValues(alpha: 0.12)
            : Colors.transparent;
    final fg = add ? Colors.white : selected ? BookpalColors.teal : BookpalColors.muted;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: BookpalSize.touchTarget),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(label, maxLines: 1, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
