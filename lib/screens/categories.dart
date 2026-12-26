import 'package:material_ui/material_ui.dart';

import '../config.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/search.dart';
import 'meals.dart';
import 'recipe_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Category> categories = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    final result = await ApiService().getCategories();
    setState(() => categories = result);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = categories
        .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RecipeScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Пребарај категорија',
            onChanged: (value) => setState(() => query = value),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final category = filtered[index];
                return CategoryCard(
                  category: category,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealsScreen(category: category.name),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
