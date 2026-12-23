import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/recipe.dart';
import '../services/meal_service.dart';

class RecipeScreen extends StatelessWidget {
  final Future<Recipe> recipe;

  const RecipeScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final heading = Theme.of(context).textTheme.titleLarge;
    return Scaffold(
      appBar: AppBar(title: const Text('Рецепт')),
      body: FutureBuilder<Recipe>(
        future: recipe,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final r = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Image.network(r.image),
              const SizedBox(height: 16),
              Text(r.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              Text('Состојки', style: heading),
              for (final item in r.ingredients) Text('• $item'),
              const SizedBox(height: 16),
              Text('Инструкции', style: heading),
              Text(r.instructions),
              if (r.youtube.isNotEmpty) ...[
                const SizedBox(height: 16),
                FilledButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Гледај на YouTube'),
                  onPressed: () => launchUrl(Uri.parse(r.youtube),
                      mode: LaunchMode.externalApplication),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
