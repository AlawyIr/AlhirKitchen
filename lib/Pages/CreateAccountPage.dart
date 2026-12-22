import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ModuleService>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: Color(0xffFDF6ED),
        body: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // - - - - - Lottie Animation - - - - - \\
                  Padding(
                    padding: const EdgeInsets.only(top: 0),
                    child: Center(
                      child: SizedBox(
                        height: 190,
                        width: 190,
                        child: Lottie.asset(
                          "lib/assets/LottieAnimations/edit3FoodAnimation.json",
                        ),
                      ),
                    ),
                  ),
                  // - - - - - Lottie Animation - - - - - \\

                  // - - - - - Welcome to ALHIR KITCHEN Text - - - - - \\
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 50),
                        child: Text(
                          "Welcome to",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3D3B40),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(top: 50),
                        child: Text(
                          "  ALHIR KITCHEN",
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFFFB84C),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // - - - - - Welcome to ALHIR KITCHEN Text - - - - - \\

                  // - - - - - Username TextField - - - - - \\
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 12,
                      right: 12,
                      top: 50,
                    ),
                    child: TextField(
                      controller: value.usernameController,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        enabled: true,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF3D3B40),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFFFB84C),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        prefixIcon: Icon(
                          Icons.person,
                          color: Color(0xFF3D3B40),
                          size: 28,
                        ),

                        hintText: "Username",
                        hintStyle: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ),

                  // - - - - - Username TextField - - - - - \\

                  // - - - - - Create Account Button - - - - - \\
                  Padding(
                    padding: const EdgeInsets.only(top: 50, bottom: 115, right: 11, left: 11),
                    child: SizedBox(
                      height: 70,
                      width: 420,
                      child: ElevatedButton(
                        onPressed: () => value.createAccount(context),
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Color(0xFFFFB84C),
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(7.5),
                            ),
                          ),
                        ),
                        child: Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 21.5,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // - - - - - Create Account Button - - - - - \\
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
