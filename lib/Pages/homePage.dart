import 'package:alhir_kitchen_v1/Pages/commandsPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/breakfastPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/dessertPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/dinnerPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/lunchPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/mealCreatePage.dart';
import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: Color(0xffFDF6ED),
        body: Column(
          children: [
            SizedBox(height: 55),
            SizedBox(
              width: 220,
              height: 220,
              child: Lottie.network("https://lottie.host/99da9196-93b8-45a5-be49-863a8546d672/3qFTbDf3T8.lottie")
            ),

            SizedBox(height: 40),

            Divider(color: Colors.black, height: 2),

            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(
                        Icons.free_breakfast_outlined,
                        size: 30,
                        color: Colors.black,
                      ),
                      title: Text('Breakfast', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BreakfastPage(),
                          ),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(
                        Icons.lunch_dining,
                        size: 30,
                        color: Colors.black,
                      ),
                      title: Text('Lunch', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LunchPage()),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(
                        Icons.restaurant,
                        size: 30,
                        color: Colors.black,
                      ),
                      title: Text('Dinner', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DinnerPage()),
                        );
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(
                        Icons.icecream_outlined,
                        size: 30,
                        color: Colors.black,
                      ),
                      title: Text('Dessert', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DessertPage(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            Divider(color: Colors.black, height: 2),

            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(Icons.add, size: 30, color: Colors.black),
                      title: Text('Add Meal', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CreateMealPage(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: ListTile(
                      leading: Icon(Icons.shopping_cart, size: 30, color: Colors.black),
                      title: Text('Commands', style: TextStyle(fontSize: 26)),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CommandsPage(currentMealType: "",),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



/*

ListView.builder(
          padding: EdgeInsets.only(top: 16, bottom: 80),
          itemCount: value.meals.length,
          itemBuilder: (context, index) {
            final meal = value.meals[index];
            return MealTile(meal: meal, key: ValueKey(meal.id));
          },
        ),

 */