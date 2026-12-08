import 'package:material_ui/material_ui.dart';

import 'screens/profile_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Widgets and composition',
      home: Scaffold(
        body: Center(
          child: ProfileScreen(name: 'Ahmed', posts: 42),
        ),
      ),
    );
  }
}
