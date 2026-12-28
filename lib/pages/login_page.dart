
import 'package:flutter/material.dart';
import 'package:plant_pal/pages/dashboard_page.dart';
import 'package:plant_pal/pages/sign_in_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final ValueNotifier<bool> _rememberMe = ValueNotifier<bool>(false);

  final Color backgroundColor = const Color(0xFFF8F7F1);
  final Color primaryGreen = const Color(0xFF557B60);
  final Color darkGreen = const Color(0xFF263D2D);
  final Color textGrey = const Color(0xFF758078);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 45),

                    // HEADER
                    Row(
                      children: [
                        Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE1EAD9),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            Icons.spa_outlined,
                            color: primaryGreen,
                            size: 27,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'PlantPal',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: darkGreen,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'WELCOME BACK',
                          style: TextStyle(
                            fontSize: 12,
                            color: textGrey,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // PLANT IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: Image.asset(
                        'assets/images/plantpal.jpg',
                        height: 183,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 183,
                            width: double.infinity,
                            color: const Color(0xFFE1EAD9),
                            child: Icon(
                              Icons.local_florist,
                              size: 65,
                              color: primaryGreen,
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 33),

                    // WELCOME TEXT
                    Text(
                      'Welcome back, plant\nlover.',
                      style: TextStyle(
                        fontSize: 32,
                        height: 1.2,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Your little jungle is waiting for you.',
                      style: TextStyle(
                        fontSize: 16,
                        color: textGrey,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // EMAIL LABEL
                    Text(
                      'Email address',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // EMAIL FIELD
                    TextField(
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        hintText: 'Enter your email',
                        hintStyle: TextStyle(color: textGrey),
                        prefixIcon: Icon(
                          Icons.mail_outline,
                          color: textGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 19,
                          horizontal: 15,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFE0E5DC),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFE0E5DC),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: primaryGreen,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 23),

                    // PASSWORD LABEL
                    Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // PASSWORD FIELD
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
                        hintStyle: TextStyle(color: textGrey),
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: textGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 19,
                          horizontal: 15,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFE0E5DC),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFE0E5DC),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: primaryGreen,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 17),

                    // REMEMBER ME + FORGOT PASSWORD
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ValueListenableBuilder<bool>(
                              valueListenable: _rememberMe,
                              builder: (context, value, child) {
                                return Checkbox(
                                  value: value,
                                  activeColor: primaryGreen,
                                  side: BorderSide(
                                    color: primaryGreen,
                                  ),
                                  onChanged: (newValue) {
                                    _rememberMe.value =
                                        newValue ?? false;
                                  },
                                );
                              },
                            ),
                            const Text(
                              'Remember me',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF34483A),
                              ),
                            ),
                          ],
                        ),

                        TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Forgot password feature coming soon!',
                                ),
                              ),
                            );
                          },
                          child: Text(
                            'Forgot password?',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: primaryGreen,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 17),

                    // LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 53,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Dashboard(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.arrow_forward, size: 19),
                            SizedBox(width: 10),
                            Text(
                              'Log in',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // CREATE ACCOUNT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'New to PlantPal? ',
                          style: TextStyle(
                            fontSize: 15,
                            color: textGrey,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignInPage(),
                              ),
                            );
                          },
                          child: Text(
                            'Create an account',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: primaryGreen,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    // FOOTER
                    Center(
                      child: Text(
                        'PlantPal · Small routines. Thriving plants.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: textGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
