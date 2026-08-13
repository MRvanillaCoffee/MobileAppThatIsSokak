import 'package:shared_preferences/shared_preferences.dart';
import 'screens/home_screen.dart';
import 'screens/on_boarding_screen.dart';
import 'screens/login_screen.dart';
import 'package:flutter/material.dart';
// import 'screens/home_screen.dart';
import 'screens/main_screen.dart';
import 'screens/profile_screen.dart';

bool show = true;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  show = prefs.getBool('ON_BOARDING') ?? true;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Name V2 DEMO',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      // routes: {
      //   '/':(context) => HomeScreen(),
      //   '/profile':(context) => ProfileScreen(),
      // },

      // initialRoute: '/profile',
      home: show ? const OnBoardingScreen() : MainScreen(),
    );
  }
}
