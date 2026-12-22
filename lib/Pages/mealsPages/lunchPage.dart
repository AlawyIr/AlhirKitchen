import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:alhir_kitchen_v1/utilities/MealTile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class LunchPage extends StatelessWidget {
  const LunchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: Color(0xffFDF6ED),
        appBar: AppBar(
          backgroundColor: Color(0xFFFFB84C),
          toolbarHeight: 80,
          title: Text(
            "Lunch",
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: EdgeInsets.only(top: 16, bottom: 80),
          children: value.meals
              .where((meal) => meal.mealType.contains("Lunch"))
              .map((meal) => MealTile(meal: meal, currentMealType: "Lunch", key: ValueKey(meal.id)))
              .toList(),
        ),
      ),
    );
  }
}