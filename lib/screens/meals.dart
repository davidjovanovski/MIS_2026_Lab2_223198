import 'package:material_ui/material_ui.dart';

import '../config.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/search.dart';
import 'recipe_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  List<Meal> meals = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    final currentQuery = query;
    final result = currentQuery.isEmpty
        ? await ApiService().getMeals(widget.category)
        : await ApiService().searchMeals(currentQuery, widget.category);
    if (!mounted || currentQuery != query) return;
    setState(() => meals = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          SearchField(
            hint: 'Пребарај јадење',
            onChanged: (value) {
              query = value;
              loadMeals();
            },
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridColumns,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return MealCard(
                  meal: meal,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeScreen(mealId: meal.id),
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
