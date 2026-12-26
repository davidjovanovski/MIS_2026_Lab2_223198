import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import '../services/api_service.dart';

class RecipeScreen extends StatefulWidget {
  final String? mealId;

  const RecipeScreen({super.key, this.mealId});

  @override
  State<RecipeScreen> createState() => _RecipeScreenState();
}

class _RecipeScreenState extends State<RecipeScreen> {
  late Future<Recipe> recipeFuture;

  @override
  void initState() {
    super.initState();
    final id = widget.mealId;
    recipeFuture = id == null
        ? ApiService().getRandomRecipe()
        : ApiService().getRecipe(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Рецепт')),
      body: FutureBuilder<Recipe>(
        future: recipeFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final recipe = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Image.network(recipe.image),
              Text(recipe.name, style: const TextStyle(fontSize: 24)),
              const Text('Состојки', style: TextStyle(fontSize: 20)),
              for (final ingredient in recipe.ingredients) Text(ingredient),
              const Text('Инструкции', style: TextStyle(fontSize: 20)),
              Text(recipe.instructions),
              if (recipe.youtube.isNotEmpty)
                TextButton(
                  onPressed: () => launchUrl(Uri.parse(recipe.youtube)),
                  child: Text(recipe.youtube),
                ),
            ],
          );
        },
      ),
    );
  }
}
