import 'package:material_ui/material_ui.dart';
import 'package:plant_pal/pages/onboarding_screen_pages.dart';

class SplashScreenPage extends StatelessWidget {
  const SplashScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (context.mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      }
    });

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
  }
}