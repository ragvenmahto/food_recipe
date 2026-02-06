// lib/controllers/recipe_controller.dart
import 'package:get/get.dart';
import '../models/recipe_model.dart';
import '../services/recipe_service.dart';

class RecipeController extends GetxController {
  var isLoading = true.obs;
  var recipes = <RecipeModel>[].obs;
  final RecipeService service = RecipeService();

  @override
  void onInit() {
    fetchRecipes();
    super.onInit();
  }

  void fetchRecipes() async {
    try {
      isLoading(true);
      recipes.assignAll(await service.fetchRecipes());
    } finally {
      isLoading(false);
    }
  }
}
