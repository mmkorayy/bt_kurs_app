import 'package:material_ui/material_ui.dart';

import 'design_system/theme.dart';
import 'today/today_screen.dart';

void main() {
  runApp(const BookpalApp());
}

class BookpalApp extends StatelessWidget {
  const BookpalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bookpal',
      debugShowCheckedModeBanner: false,
      theme: buildBookpalTheme(),
      home: const TodayScreen(),
    );
  }
}
