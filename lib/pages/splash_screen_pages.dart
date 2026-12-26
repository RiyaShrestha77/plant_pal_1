
import 'package:flutter/material.dart';
import 'package:plant_pal/pages/onboarding_screen_pages.dart';

class SplashScreenPage extends StatelessWidget {
  const SplashScreenPage({super.key});

  Future<void> get splashDelay =>
      Future.delayed(const Duration(seconds: 3));

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: splashDelay,
      builder: (context, snapshot) {

        // After 3 seconds, show Onboarding Screen
        if (snapshot.connectionState == ConnectionState.done) {
          return OnboardingScreen();
        }

        // Splash Screen UI
        return Scaffold(
          backgroundColor: const Color.fromARGB(225, 118, 148, 91),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Image.asset(
                  'assets/images/plantpal.jpg',
                  height: 200,
                  width: 200,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Plant Pal',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Times New Roman',
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Healthier Plants, Happier You!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Times New Roman',
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
