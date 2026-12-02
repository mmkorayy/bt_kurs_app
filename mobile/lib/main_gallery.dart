import 'package:material_ui/material_ui.dart';

import 'design_system/theme.dart';
import 'gallery/gallery_screen.dart';

/// Tasarım sistemi galerisi: flutter run -t lib/main_gallery.dart
void main() {
  runApp(MaterialApp(
    title: 'Bookpal · Bileşenler',
    debugShowCheckedModeBanner: false,
    theme: buildBookpalTheme(),
    home: const GalleryScreen(),
  ));
}
