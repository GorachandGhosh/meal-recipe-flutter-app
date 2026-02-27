import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';

class FavoritesMealsNotifier extends StateNotifier<List<MealsModel>> {
  FavoritesMealsNotifier() : super([]);

  // meal - favorite meal to add/remove from favorites list

  bool toggleMealFavStatus(MealsModel meal) {
    bool mealIsFav = state.contains(meal);
    if (mealIsFav) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoritesMealsProvider =
    StateNotifierProvider<FavoritesMealsNotifier, List<MealsModel>>((ref) {
      return FavoritesMealsNotifier();
    });
