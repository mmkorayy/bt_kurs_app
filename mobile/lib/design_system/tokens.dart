import 'package:material_ui/material_ui.dart';

/// Renkler web'deki `frontend/src/styles/tokens.css` ile birebir aynıdır
/// (tokens_test.dart denetler). Terracotta ve muted açılmaz: kontrast için.
abstract final class BookpalColors {
  static const Color bgFrom = Color(0xFFFDF1EA);
  static const Color bgTo = Color(0xFFEEF6F5);
  static const Color teal = Color(0xFF2A7F7A);
  static const Color terracotta = Color(0xFFC2552D);
  static const Color terracottaDark = Color(0xFFA8461F);
  static const Color fg = Color(0xFF2B2A2A);
  static const Color muted = Color(0xFF6B625C);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE8D2C4);
  static const Color fieldBorder = Color(0xFF8A8079);
  static const Color danger = Color(0xFFB3261E);
}

abstract final class BookpalSpace {
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s6 = 24;
}

abstract final class BookpalRadius {
  static const double row = 12;
  static const double card = 14;
  static const double pill = 999;
}

abstract final class BookpalSize {
  /// Android'in en küçük dokunma alanı.
  static const double touchTarget = 48;
}

/// Ekran zemini: şeftaliden naneye.
const LinearGradient bookpalBackground = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [BookpalColors.bgFrom, BookpalColors.bgTo],
);
