import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// primary: ana eylem (terracotta), secondary: ikincil (teal), ghost: sade (beyaz, kenarlı).
enum BookpalButtonKind { primary, secondary, ghost }

class BookpalButton extends StatelessWidget {
  const BookpalButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = BookpalButtonKind.primary,
    this.icon,
    this.expand = false,
  });

  final String label;

  /// null ise düğme devre dışıdır (yarı saydam).
  final VoidCallback? onPressed;
  final BookpalButtonKind kind;
  final IconData? icon;

  /// true ise bulunduğu satırın tamamını kaplar.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, side) = switch (kind) {
      BookpalButtonKind.primary => (BookpalColors.terracotta, Colors.white, BorderSide.none),
      BookpalButtonKind.secondary => (BookpalColors.teal, Colors.white, BorderSide.none),
      BookpalButtonKind.ghost => (BookpalColors.surface, BookpalColors.fg, const BorderSide(color: BookpalColors.border)),
    };
    final text = Text(label, maxLines: 1, overflow: TextOverflow.ellipsis);
    final style = ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(bg),
      foregroundColor: WidgetStatePropertyAll(fg),
      minimumSize: WidgetStatePropertyAll(Size(expand ? double.infinity : 0, BookpalSize.touchTarget)),
      padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 22)),
      shape: const WidgetStatePropertyAll(StadiumBorder()),
      side: WidgetStatePropertyAll(side),
      elevation: const WidgetStatePropertyAll(0),
      textStyle: const WidgetStatePropertyAll(TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
    );
    final button = icon == null
        ? FilledButton(onPressed: onPressed, style: style, child: text)
        : FilledButton.icon(onPressed: onPressed, style: style, icon: Icon(icon, size: 18), label: text);
    return Opacity(opacity: onPressed == null ? 0.5 : 1, child: button);
  }
}
