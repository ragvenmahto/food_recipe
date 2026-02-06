// lib/services/recipe_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class RecipeService {
  Future<List<RecipeModel>> fetchRecipes() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/recipes"));

    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body)['recipes'];
      return list.map((e) => RecipeModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load recipes");
    }
  }
}
