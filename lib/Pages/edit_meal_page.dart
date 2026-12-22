import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:alhir_kitchen_v1/Services/meals.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EditMealPage extends StatelessWidget {
  final Meal meal;

  const EditMealPage({super.key, required this.meal});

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

                  Padding(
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
                        child: value.image == null
                            ? Center(
                                child: Icon(
                                  Icons.add_photo_alternate,
                                  size: 50,
                                  color: Color(0xFF3D3B40),
                                ),
                              )
                            : ClipRRect(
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
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey[700],
                          ),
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
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // - - - - - - - - - - Meal Name Text Field - - - - - - - - - - \\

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
                          value.updateMeal(meal.id, context);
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
                          "Save Changes",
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
