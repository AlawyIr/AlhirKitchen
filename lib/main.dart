import 'package:alhir_kitchen_v1/Pages/homePage.dart';
import 'package:alhir_kitchen_v1/Services/ModuleService.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ModuleService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget  { 
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

/* 
git add .
git commit -m "Updated home page"
git push


Supabase Proj Password: 5417801Lolo
 */