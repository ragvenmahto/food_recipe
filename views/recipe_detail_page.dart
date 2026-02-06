import 'package:flutter/material.dart';
import '../models/recipe_model.dart';

class RecipeDetailPage extends StatelessWidget {
  final RecipeModel recipe;
  const RecipeDetailPage({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'recipe_${recipe.id}',  // ✔ Add comma here
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  recipe.image,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(height: 15),

            // 🍕 Title
            Text(
              recipe.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 5),

            // ⭐ Rating & Reviews
            Row(
              children: [
                Icon(Icons.star, size: 20, color: Colors.orange),
                Text(" ${recipe.rating}  (${recipe.reviewCount} reviews)"),
              ],
            ),

            SizedBox(height: 10),

            // 🔥 Extra Info
            Text("🎯 Difficulty: ${recipe.difficulty}"),
            Text("👥 Servings: ${recipe.servings}"),
            Text("⏱ Prep: ${recipe.prepTimeMinutes} mins | Cook: ${recipe.cookTimeMinutes} mins"),
            Text("🔥 Calories per serving: ${recipe.caloriesPerServing}"),
            Text("🍽 Meal Type: ${recipe.mealType.join(', ')}"),
            Text("🌎 Cuisine: ${recipe.cuisine}"),

            SizedBox(height: 15),
            Divider(),
            SizedBox(height: 15),

            // 🧂 Ingredients List
            Text("🧾 Ingredients:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...recipe.ingredients.map((ingredient) => Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text("• $ingredient"),
            )),

            SizedBox(height: 15),
            Divider(),
            SizedBox(height: 15),

            // 👨‍🍳 Instructions
            Text("👨‍🍳 Instructions:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...recipe.instructions.map((instruction) => Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text("👉 $instruction"),
            )),

            SizedBox(height: 20),
            Divider(),
            SizedBox(height: 20),

            // 🏷 Tags
            Text("🏷 Tags:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Wrap(
              spacing: 8,
              children: recipe.tags
                  .map((tag) => Chip(label: Text("#$tag")))
                  .toList(),
            ),

            SizedBox(height: 20),

            // 📍 Footer
            // Center(
            //   child: ElevatedButton.icon(
            //     onPressed: () {},
            //     icon: Icon(Icons.favorite_border),
            //     label: Text("Add to Favorites"),
            //     style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
