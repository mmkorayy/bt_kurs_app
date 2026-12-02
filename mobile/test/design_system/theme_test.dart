import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bookpal_mobile/design_system/theme.dart';
import 'package:bookpal_mobile/design_system/tokens.dart';

void main() {
  test('theme uses Bookpal colors and serif headings', () {
    final theme = buildBookpalTheme();
    expect(theme.brightness, Brightness.light);
    expect(theme.colorScheme.primary, BookpalColors.terracotta);
    expect(theme.colorScheme.secondary, BookpalColors.teal);
    expect(theme.colorScheme.surface, BookpalColors.surface);
    expect(theme.colorScheme.onSurface, BookpalColors.fg);
    expect(theme.colorScheme.error, BookpalColors.danger);
    expect(theme.textTheme.headlineMedium!.fontFamily, 'serif');
  });
}
