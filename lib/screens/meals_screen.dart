import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/meals_data.dart';
import 'package:meal_recipe_app/models/meals_model.dart';
import 'package:meal_recipe_app/screens/meals_details_screen.dart';
import 'package:meal_recipe_app/widgets/item_trait.dart';

class MealsScreen extends StatelessWidget {
  final String title;
  final String catId;
  const MealsScreen({required this.title, required this.catId, super.key});

  @override
  Widget build(BuildContext context) {
    List<MealsModel> filteredMeals = meals.where((meal) {
      return meal.categories.contains(catId);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: filteredMeals.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    MealsDetailsScreen(meal: filteredMeals[index]),
              ),
            ),
            child: Card(
              margin: const EdgeInsets.all(8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.hardEdge,
              elevation: 2,
              child: Stack(
                children: [
                  Hero(
                    tag: filteredMeals[index].id,
                    child: Image.network(
                      filteredMeals[index].imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.black54,
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 40,
                      ),
                      child: Column(
                        children: [
                          Hero(
                            tag: filteredMeals[index].id,
                            child: Text(
                              filteredMeals[index].title,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ItemTrait(
                                icon: Icons.schedule,
                                text: filteredMeals[index].duration.toString(),
                              ),
                              const SizedBox(width: 5),
                              ItemTrait(
                                icon: Icons.work,
                                text: filteredMeals[index].complexity.name,
                              ),
                              const SizedBox(width: 5),
                              ItemTrait(
                                icon: Icons.attach_money,
                                text: filteredMeals[index].affordability.name,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
