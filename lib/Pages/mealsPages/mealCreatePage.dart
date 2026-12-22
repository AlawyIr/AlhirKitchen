import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CreateMealPage extends StatelessWidget {
  const CreateMealPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: true,
          backgroundColor: Color(0xffFDF6ED),
          toolbarHeight: 30,
        ),
        backgroundColor: Color(0xffFDF6ED),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 125),
            child: Container(
              height: 850,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
              ),
              child: Column(
                children: [
                  // - - - - - - - - - - Image Picker Container - - - - - - - - - - \\
                  value.image != null
                      ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: GestureDetector(
                            onTap: () {
                              value.selectImage();
                            },
                            child: Container(
                              height: 380,
                              width: 380,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: Color(0xFF3D3B40),
                                  width: 2,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  value.image!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                            ),
                          ),
                      )
                      : GestureDetector(
                          onTap: () {
                            value.selectImage();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: DottedBorder(
                              options: RoundedRectDottedBorderOptions(
                                radius: Radius.circular(10),
                                dashPattern: const [10, 6],
                                color: Color(0xFF3D3B40),
                              ),
                              child: SizedBox(
                                height: 200,
                                width: 400,
                                // color: Color(0xFFedf2f4),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Folder Icon
                                    Icon(
                                      Icons.folder,
                                      size: 50,
                                      color: Color(0xFF3D3B40),
                                    ),
                                      
                                    // space betewen icon and text
                                    SizedBox(height: 10),
                                      
                                    // Put Meal Image Text
                                    Text(
                                      "Select Meal Image",
                                      style: TextStyle(
                                        color: Color(0xFF3D3B40),
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
          
                  // - - - - - - - - - - Image Picker Container - - - - - - - - - - \\
          
                  // space betewen image selecter and text field
                  SizedBox(height: 50),
          
                  // - - - - - - - - - - Meal Name Text Field - - - - - - - - - - \\
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      controller: value.mealNameController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(
                          Icons.restaurant,
                          color: Color(0xff3D3B40),
                        ),
                        hint: Text(
                          "Meal Name",
                          style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                        ),
                        enabled: true,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        contentPadding: EdgeInsets.symmetric(vertical: 30),
                      ),
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
          
                  // - - - - - - - - - - Meal Name Text Field - - - - - - - - - - \\
          
                  // space betewen
                  SizedBox(height: 25),
          
                  // - - - - - - - - - - Meal Type Chips - - - - - - - - - - \\
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        // Breakfast Chip
                        Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: GestureDetector(
                            onTap: () => value.chipClicked("Breakfast"),
                            child: Chip(
                              backgroundColor:
                                  value.selectedMealTypes.contains("Breakfast")
                                  ? Color(0xFFFFB84C)
                                  : Color(0xffFDF6ED),
                              label: Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                child: Text(
                                  "Breakfast",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              side: value.selectedMealTypes.contains("Breakfast")
                                  ? BorderSide.none
                                  : BorderSide(width: 1.5, color: Colors.black),
                            ),
                          ),
                        ),
                        // Lunch Chip
                        Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: GestureDetector(
                            onTap: () => value.chipClicked("Lunch"),
                            child: Chip(
                              backgroundColor:
                                  value.selectedMealTypes.contains("Lunch")
                                  ? Color(0xFFFFB84C)
                                  : Color(0xffFDF6ED),
                              label: Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                child: Text(
                                  "Lunch",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              side: value.selectedMealTypes.contains("Lunch")
                                  ? BorderSide.none
                                  : BorderSide(width: 1.5, color: Colors.black),
                            ),
                          ),
                        ),
                        // Dinner Chip
                        Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: GestureDetector(
                            onTap: () => value.chipClicked("Dinner"),
                            child: Chip(
                              backgroundColor:
                                  value.selectedMealTypes.contains("Dinner")
                                  ? Color(0xFFFFB84C)
                                  : Color(0xffFDF6ED),
                              label: Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                child: Text(
                                  "Dinner",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              side: value.selectedMealTypes.contains("Dinner")
                                  ? BorderSide.none
                                  : BorderSide(width: 1.5, color: Colors.black),
                            ),
                          ),
                        ),
                        // Dessert Chip
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: GestureDetector(
                            onTap: () => value.chipClicked("Dessert"),
                            child: Chip(
                              backgroundColor:
                                  value.selectedMealTypes.contains("Dessert")
                                  ? Color(0xFFFFB84C)
                                  : Color(0xffFDF6ED),
                              label: Padding(
                                padding: const EdgeInsets.only(
                                  left: 15,
                                  right: 15,
                                ),
                                child: Text(
                                  "Dessert",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              side: value.selectedMealTypes.contains("Dessert")
                                  ? BorderSide.none
                                  : BorderSide(width: 1.5, color: Colors.black),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // - - - - - - - - - - Meal Type Chips - - - - - - - - - - \\
          
                  // Space betewen
                  SizedBox(height: 40),
          
                  // - - - - - - - - - - Create Meal Button - - - - - - - - - - \\
                  SizedBox(
                    width: 420,
                    height: 70,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: ElevatedButton(
                        onPressed: () {
                          value.createMeal(context);
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Color(0xFFFFB84C),
                          ),
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(7.5),
                            ),
                          ),
                        ),
                        child: Text(
                          "Create Meal",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff3D3B40),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // - - - - - - - - - - Create Meal Button - - - - - - - - - - \\
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
