import 'dart:io';

import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:alhir_kitchen_v1/Services/meals.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MealTile extends StatelessWidget {
  final Meal meal;
  final String currentMealType;
  const MealTile({
    super.key,
    required this.meal,
    required this.currentMealType,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Slidable(
              endActionPane: ActionPane(
                motion: StretchMotion(),
                children: [
                  SlidableAction(
                    borderRadius: BorderRadius.circular(10),
                    onPressed: (context) {
                      value.deleteMeal(meal.id, currentMealType);
                    },
                    icon: Icons.delete,
                    backgroundColor: Colors.red,
                    label: "Delete",
                  ),
                ],
              ),
              child: Container(
                height: 170,
                width: MediaQuery.of(context).size.width - 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xFFFFB84C),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Container(
                        height: 130,
                        width: 130,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(
                            File(meal.imageURL),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    // Add meal name and type here if you want
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              meal.mealName,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),

                    // Add Icon
                    Padding(
                      padding: const EdgeInsets.only(right: 10, bottom: 10),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            onPressed: () {
                              value.commandMeal(meal, context);
                            },
                            icon: Icon(Icons.add),
                            iconSize: 30,
                          ),

                          IconButton(
                            onPressed: () {
                              value.editMeal(meal, context);
                            },
                            icon: Icon(Icons.edit),
                            iconSize: 30,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
