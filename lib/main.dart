import 'package:flutter/material.dart';
import 'package:meal_recipe_app/widgets/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    // Wrap MealsApp with ProviderScope
    const ProviderScope(child: MealsApp()),
  );
}
