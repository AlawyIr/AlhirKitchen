import 'dart:io';

import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CommandsPage extends StatelessWidget {
  final String currentMealType;
  const CommandsPage({super.key, required this.currentMealType});

  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFFFFB84C),
          toolbarHeight: 80,
          title: Text(
            "Commands",
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),

        backgroundColor: Color(0xffFDF6ED),
        body: ListView(
          children: value.commands
              .map<Widget?>((command) {
                final matchingMeals = value.meals.where(
                  (meal) => meal.id == command['mealId'],
                );
                if (matchingMeals.isEmpty) {
                  return null;
                }
                final meal = matchingMeals.first;
                final user = command['user'] ?? '';
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Slidable(
                    closeOnScroll: true,
                    endActionPane: ActionPane(
                      motion: StretchMotion(),
                      children: [
                        SlidableAction(
                          borderRadius: BorderRadius.circular(10),
                          onPressed: (context) =>
                              value.deleteMealCompletely(meal.id),
                          backgroundColor: Color(0xffF55050),
                          icon: Icons.delete,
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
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
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        meal.mealName,
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  "$user Added This Meal",
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              })
              .whereType<Widget>()
              .toList(),
        ),
      ),
    );
  }
}
