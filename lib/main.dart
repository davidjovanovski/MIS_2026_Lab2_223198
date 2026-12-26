import 'package:material_ui/material_ui.dart';

import 'config.dart';
import 'screens/categories.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: mainColor),
      home: const CategoriesScreen(),
    );
  }
}
