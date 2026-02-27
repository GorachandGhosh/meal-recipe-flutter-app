import 'package:flutter/material.dart';
import 'package:meal_recipe_app/data/category_data.dart';
import 'package:meal_recipe_app/screens/meals_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
      // lowerBound: 0.8, // animation ki starting scale
      // upperBound: 1.0, // animation ki ending scale
    );
    _animationController.forward(); // animation ko start karna
  }

  @override
  void dispose() {
    _animationController.dispose(); // animation controller ko dispose karna
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Category",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 26,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: AnimatedBuilder(
        animation: _animationController,
        child: GridView(
          padding: const EdgeInsets.all(
            20,
          ), // grid ke charo taraf 20 pixels ka padding
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // har row mein 2 items
            crossAxisSpacing:
                20, // items ke beech horizontal space(columns ke beech)
            mainAxisSpacing: 20, // items ke beech vertical space(rows ke beech)
          ),
          children: List.generate(categories.length, (index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MealsScreen(
                      title: categories[index].title,
                      catId: categories[index].id,
                    ),
                  ),
                );
                print(categories[index].title);
              },
              child: Container(
                padding: const EdgeInsets.all(
                  16,
                ), // har item ke andar 16 pixels ka padding
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    16,
                  ), // item ke corners ko 16 pixels se round karna
                  gradient: LinearGradient(
                    colors: [
                      categories[index].color.withOpacity(0.55),
                      categories[index].color.withOpacity(0.9),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text(
                    categories[index].title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        builder: (context, child) {
          // Position animation ke liye, yeh SlideTransition widget use karenge
          // AlignTransition bhi use kar sakte hain, lekin SlideTransition zyada suitable hai kyunki hume screen ke neeche se animation chahiye
          return SlideTransition(
            position:
                Tween(
                      begin: const Offset(
                        0,
                        1,
                      ), // animation ki starting position (screen ke neeche se)
                      end: Offset.zero,
                    ) // animation ki starting position aur ending position
                    .animate(
                      // Reverse animation ke liye, yeh animation ko ulta kar dega
                      CurvedAnimation(
                        parent: _animationController,
                        curve: Curves.easeInOut,
                      ),
                    ),
            child: child,
          );
        },
      ),
    );
  }
}
