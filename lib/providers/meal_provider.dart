import 'package:flutter_riverpod/flutter_riverpod.dart';
// Adjust the path if your dummy data is located elsewhere
import 'package:meal_recipe_app/models/meals_model.dart';

// Creates a basic Provider that returns your static list of meals
final mealsProvider = Provider((ref) {
  return MealsModel;
});
