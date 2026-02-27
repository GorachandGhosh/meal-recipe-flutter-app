import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/providers/favorites_provider.dart';
// import 'package:animated_text_kit/animated_text_kit.dart';

class MealsDetailsScreen extends ConsumerWidget {
  final MealsModel meal;
  const MealsDetailsScreen({required this.meal, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<MealsModel> favoritesMeals = ref.watch(favoritesMealsProvider);
    final isFav = favoritesMeals.contains(meal);
    return Scaffold(
      appBar: AppBar(
        title: Hero(
          tag: meal.id,
          child: Text(
            meal.title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // some logic to add/remove from favorites list
              bool wasAdded = ref
                  .read(favoritesMealsProvider.notifier)
                  .toggleMealFavStatus(meal);
              // Show a snackbar to indicate the action taken
              ScaffoldMessenger.of(
                context,
              ).clearSnackBars(); // Clear any existing snackbars before showing a new one
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    wasAdded ? "Added to favorites" : "Removed from favorites",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  duration: Duration(seconds: 2),
                  backgroundColor: wasAdded ? Colors.green : Colors.red,
                ),
              );
            },
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              transitionBuilder: (child, animation) {
                return RotationTransition(
                  turns: Tween(begin: 0.5, end: 1.0).animate(animation),
                  child: child,
                );
              },
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? Colors.red : Colors.white,
                key: ValueKey(isFav),
              ),
            ),
          ),
        ],
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: meal.id,
                child: Image.network(
                  meal.imageUrl,
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Ingredients",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              //Widgets
              const SizedBox(height: 8),
              ...meal.ingredients.map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 12,
                  ),
                  child: Text(
                    item,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                );
              }),
              const SizedBox(height: 16),
              const Text(
                "Steps",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              /* AnimatedTextKit(
                animatedTexts: meal.steps.map((step) {
                  return TypewriterAnimatedText(
                    step,
                    textStyle: TextStyle(color: Colors.white, fontSize: 18),
                    textAlign: TextAlign.center,
                    speed: const Duration(milliseconds: 50),
                  );
                }).toList(),
              ),*/
              ...meal.steps.map((step) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 12,
                  ),
                  child: Text(
                    step,
                    style: TextStyle(color: Colors.white, fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
