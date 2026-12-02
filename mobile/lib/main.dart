import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const BookpalApp());
}

class BookpalApp extends StatelessWidget {
  const BookpalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Bookpal',
      home: Scaffold(body: Center(child: Text('Bookpal'))),
    );
  }
}
