import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:introduction_screen/introduction_screen.dart';

import 'main_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final List<PageViewModel> pages = [
    PageViewModel(
      title: 'Welcome to My App',
      body: 'Hello, my friend!',
      image: Image.network(
        'https://images.unsplash.com/photo-1556063606-8d16e8ea26db?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      ),
    ),
    PageViewModel(
      title: 'Welcome to My App2',
      body: 'Hello, my friend!!',
      image: Image.network(
        'https://images.unsplash.com/photo-1560265036-021b3652b490?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MjB8fHdlbGNvbWV8ZW58MHx8MHx8fDA%3D',
      ),
    ),
    PageViewModel(
      title: 'Welcome to My App3',
      body: 'Hello, my friend!!!',
      image: Image.network(
        'https://plus.unsplash.com/premium_photo-1661371394983-42485fed3a58?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      ),
    ),
  ];

  void onDone(context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('ON_BOARDING', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        pages: pages,
        dotsDecorator: DotsDecorator(
          size: const Size(15, 15),
          color: Colors.blue,
          activeSize: const Size.square(20),
          activeColor: Colors.red,
        ),
        showDoneButton: true,
        done: const Text(
          'Done',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        showSkipButton: true,
        skip: const Text(
          'Skip',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        showNextButton: true,
        next: const Icon(Icons.arrow_forward, size: 25),
        onDone: () => onDone(context),
        curve: Curves.bounceOut,
      ),
    );
  }
}
