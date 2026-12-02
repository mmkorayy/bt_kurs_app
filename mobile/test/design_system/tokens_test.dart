import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bookpal_mobile/design_system/tokens.dart';

void main() {
  test('colors match frontend tokens.css', () {
    final css = File('../frontend/src/styles/tokens.css').readAsStringSync();
    final found = <String, Color>{
      for (final m in RegExp(r'--([a-z-]+):\s*#([0-9a-fA-F]{6});').allMatches(css))
        m.group(1)!: Color(0xFF000000 | int.parse(m.group(2)!, radix: 16)),
    };
    const dart = <String, Color>{
      'bg-from': BookpalColors.bgFrom,
      'bg-to': BookpalColors.bgTo,
      'teal': BookpalColors.teal,
      'terracotta': BookpalColors.terracotta,
      'terracotta-dark': BookpalColors.terracottaDark,
      'fg': BookpalColors.fg,
      'muted': BookpalColors.muted,
      'surface': BookpalColors.surface,
      'border': BookpalColors.border,
      'field-border': BookpalColors.fieldBorder,
      'danger': BookpalColors.danger,
    };
    expect(found.keys.toSet(), dart.keys.toSet());
    for (final e in dart.entries) {
      expect(e.value, found[e.key], reason: e.key);
    }
  });
}
