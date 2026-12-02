import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

/// Bookpal'ın tek (açık) teması. Ekranlar zemini `bookpalBackground` ile boyar.
ThemeData buildBookpalTheme() {
  const scheme = ColorScheme.light(
    primary: BookpalColors.terracotta,
    onPrimary: Colors.white,
    secondary: BookpalColors.teal,
    onSecondary: Colors.white,
    surface: BookpalColors.surface,
    onSurface: BookpalColors.fg,
    onSurfaceVariant: BookpalColors.muted,
    outline: BookpalColors.fieldBorder,
    outlineVariant: BookpalColors.border,
    error: BookpalColors.danger,
  );
  const serif = 'serif';
  final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: Brightness.light);
  return base.copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: base.textTheme
        .apply(bodyColor: BookpalColors.fg, displayColor: BookpalColors.fg)
        .copyWith(
          headlineMedium: const TextStyle(fontFamily: serif, fontSize: 28, fontWeight: FontWeight.w600, color: BookpalColors.fg),
          titleLarge: const TextStyle(fontFamily: serif, fontSize: 22, fontWeight: FontWeight.w600, color: BookpalColors.fg),
          titleMedium: const TextStyle(fontFamily: serif, fontSize: 17, fontWeight: FontWeight.w600, color: BookpalColors.fg),
          bodySmall: const TextStyle(fontSize: 13, color: BookpalColors.muted),
        ),
  );
}
