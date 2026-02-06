class RecipeModel {
  final int id;
  final String name;
  final String image;
  final double rating;
  final int reviewCount;
  final String difficulty;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final int servings;
  final String cuisine;
  final int caloriesPerServing;
  final List<String> tags;
  final List<String> mealType;
  final int userId;

  RecipeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.reviewCount,
    required this.difficulty,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.cuisine,
    required this.caloriesPerServing,
    required this.tags,
    required this.mealType,
    required this.userId,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'],
      name: json['name'],
      image: json['image'],
      rating: json['rating']?.toDouble(),
      reviewCount: json['reviewCount'],
      difficulty: json['difficulty'],
      ingredients: List<String>.from(json['ingredients']),
      instructions: List<String>.from(json['instructions']),
      prepTimeMinutes: json['prepTimeMinutes'],
      cookTimeMinutes: json['cookTimeMinutes'],
      servings: json['servings'],
      cuisine: json['cuisine'],
      caloriesPerServing: json['caloriesPerServing'],
      tags: List<String>.from(json['tags']),
      mealType: List<String>.from(json['mealType']),
      userId: json['userId'],
    );
  }
}