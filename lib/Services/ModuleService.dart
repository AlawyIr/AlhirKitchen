import 'dart:io';

import 'package:alhir_kitchen_v1/Pages/edit_meal_page.dart';
import 'package:alhir_kitchen_v1/Pages/homePage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/breakfastPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/dessertPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/dinnerPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/lunchPage.dart';
import 'package:alhir_kitchen_v1/Pages/mealsPages/mealCreatePage.dart';
import 'package:alhir_kitchen_v1/Services/meals.dart';
import 'package:alhir_kitchen_v1/utilities/bottomSheetContainer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wolt_modal_sheet/wolt_modal_sheet.dart';

class ModuleService extends ChangeNotifier {
  TextEditingController usernameController = TextEditingController();
  TextEditingController mealNameController = TextEditingController();
  List<Meal> meals = [];
  Color mealTypeColor = Color(0xffFDF6ED);
  String selectedMealType = "";
  String username = '';
  List<Map<String, String>> commands = [];
  int selectedIndex = 0;
  Set<String> selectedMealTypes = {};
  File? image;
  List<Widget> bottomNavBarIcons = [
    Icon(Icons.add),
    Icon(Icons.free_breakfast_outlined),
    Icon(Icons.lunch_dining),
    Icon(Icons.restaurant),
    Icon(Icons.icecream_outlined),
  ];

  List pages = [
    CreateMealPage(),
    BreakfastPage(),
    LunchPage(),
    DinnerPage(),
    DessertPage(),
  ];

  // Create Account Function
  void createAccount(BuildContext context) async {
    final name = usernameController.text.trim();
    if (name.isEmpty) return;
    await saveUsername(name);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  // Add Meal Function
  void addMeal(String mealName, List<String> mealType, String imageURL) {
    final meal = Meal(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      mealName: mealName,
      mealType: mealType,
      imageURL: imageURL,
    );
    meals.add(meal);
    notifyListeners();
  }

  // Open Modern Bottom Sheet Function
  void openBottomSheet(BuildContext context) {
    WoltModalSheet.show(
      context: context,
      pageListBuilder: (context) => [
        WoltModalSheetPage(
          backgroundColor: Color(0xffFDF6ED),
          child: BottomSheetContainer(),
        ),
      ],
    );
  }

  // When a Chip is Clicked
  void chipClicked(String mealType) {
    if (selectedMealTypes.contains(mealType)) {
      selectedMealTypes.remove(mealType);
    } else {
      selectedMealTypes.add(mealType);
    }
    notifyListeners();
  }

  Future<File?> pickImage() async {
    try {
      final xFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (xFile != null) {
        return File(xFile.path);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  void selectImage() async {
    final pickedImage = await pickImage();
    if (pickedImage != null) {
      image = pickedImage;
      notifyListeners();
    }
  }

  void createMeal(BuildContext context) {
    // Check for image
    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "You have to select a meal image!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xFFF55050),
        ),
      );
      return;
    }
    // Check for meal name
    if (mealNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "You have to put a meal name!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xFFF55050),
        ),
      );
      return;
    }
    // Check for meal type
    if (selectedMealTypes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "You have to select at least one meal type!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xFFF55050),
        ),
      );
      return;
    }

    // If all checks pass, add the meal
    addMeal(
      mealNameController.text.trim(),
      selectedMealTypes.toList(),
      image!.path,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Meal created successfully!",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF65B741),
      ),
    );

    Navigator.pop(context);
    mealNameController.clear();
    image = null;
    selectedMealTypes.clear();
  }

  void deleteMeal(String id, String mealType) {
    try {
      final meal = meals.firstWhere((meal) => meal.id == id);
      meal.mealType.remove(mealType);
      if (meal.mealType.isEmpty) {
        meals.removeWhere((m) => m.id == id);
        commands.removeWhere((command) => command['mealId'] == id);
      }
      notifyListeners();
    } catch (e) {
      // Meal not found, do nothing
    }
  }

  void deleteMealCompletely(String id) {
    meals.removeWhere((meal) => meal.id == id);
    commands.removeWhere((command) => command['mealId'] == id);
    notifyListeners();
  }

  Future<void> saveUsername(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', name);
    username = name;
    notifyListeners();
  }

  /// 🔥 Load Username at App Start
  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    username = prefs.getString('username') ?? '';
    notifyListeners();
  }

  /// 🔥 Delete Username (Logout)
  Future<void> deleteUsername() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    username = '';
    commands.clear(); // Optional: Clear commands when logging out
    notifyListeners();
  }

  /// 🔥 Add an Item to Commands
  void addCommand(String item) {
    commands.add({'item': item, 'user': username});
    notifyListeners();
  }

  /// 🔥 Clear All Commands (Optional)
  void clearCommands() {
    commands.clear();
    notifyListeners();
  }

  void commandMeal(Meal meal, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Meal succesfuly added to the commands list !",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF65B741),
      ),
    );
    commands.add({'mealId': meal.id, 'user': username});
    notifyListeners();
  }

  void editMeal(Meal meal, BuildContext context) {
    mealNameController.text = meal.mealName;
    image = File(meal.imageURL);
    notifyListeners();

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditMealPage(meal: meal)),
    );
  }

  void updateMeal(String id, BuildContext context) {
    final mealName = mealNameController.text.trim();
    if (mealName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "You have to put a meal name!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xFFF55050),
        ),
      );
      return;
    }

    if (image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "You have to select a meal image!",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Color(0xFFF55050),
        ),
      );
      return;
    }

    final mealIndex = meals.indexWhere((meal) => meal.id == id);
    if (mealIndex == -1) return;

    final currentMeal = meals[mealIndex];
    meals[mealIndex] = Meal(
      id: currentMeal.id,
      mealName: mealName,
      mealType: currentMeal.mealType,
      imageURL: image!.path,
    );

    notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Meal updated successfully!",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF65B741),
      ),
    );
    Navigator.pop(context);

    mealNameController.clear();
    image = null;
    notifyListeners();
  }
}
