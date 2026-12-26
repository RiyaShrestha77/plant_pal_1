
import 'package:material_ui/material_ui.dart';
import 'package:plant_pal/pages/dashboard_page.dart';

class SignInPage extends StatelessWidget {
  SignInPage({super.key});

  final TextEditingController _nameController =
      TextEditingController();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final ValueNotifier<bool> _passwordVisible =
      ValueNotifier(false);

  final ValueNotifier<bool> _confirmPasswordVisible =
      ValueNotifier(false);

  final ValueNotifier<bool> _isAgreed =
      ValueNotifier(false);

  final Color darkGreen = const Color(0xFF293D30);
  final Color lightGreen = const Color(0xFF52785C);
  final Color backgroundColor = const Color(0xFFF8F6EF);
  final Color greyColor = const Color(0xFF718078);

  // Input field decoration
  InputDecoration inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: darkGreen,
        fontSize: 16,
      ),
      prefixIcon: null,
      suffixIcon: suffixIcon ??
          Icon(icon, color: greyColor),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 20,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Color(0xFFE0E5DC),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: lightGreen,
          width: 1.5,
        ),
      ),
    );
  }

  // Field title
  Widget fieldTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: darkGreen,
          ),
        ),
      ),
    );
  }

  // Text field
  Widget customTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: inputDecoration(
        hint: hint,
        icon: icon,
        suffixIcon: suffixIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 480,
              ),

              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 34,
                  vertical: 28,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 55),

                    // Plant Pal Logo
                    Center(
                      child: Image.asset(
                        'assets/images/plantpal.jpg',
                        height: 250,
                        width: 250,
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Heading
                    Text(
                      'Create your account',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    Text(
                      'Start a healthier routine for your plants.',
                      style: TextStyle(
                        fontSize: 18,
                        color: greyColor,
                      ),
                    ),

                    const SizedBox(height: 36),

                    // Full Name
                    fieldTitle('Full name'),

                    customTextField(
                      controller: _nameController,
                      hint: 'Full name',
                      icon: Icons.person_outline,
                    ),

                    const SizedBox(height: 24),

                    // Email
                    fieldTitle('Email address'),

                    customTextField(
                      controller: _emailController,
                      hint: 'Email address',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 24),

                    // Password
                    fieldTitle('Password'),

                    ValueListenableBuilder<bool>(
                      valueListenable: _passwordVisible,
                      builder: (context, visible, child) {
                        return customTextField(
                          controller: _passwordController,
                          hint: 'Password',
                          icon: Icons.lock_outline,
                          obscureText: !visible,
                          suffixIcon: IconButton(
                            icon: Icon(
                              visible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: greyColor,
                            ),
                            onPressed: () {
                              _passwordVisible.value = !visible;
                            },
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    // Password helper
                    Text(
                      'Use at least 8 characters, including a number.',
                      style: TextStyle(
                        fontSize: 14,
                        color: greyColor,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Confirm Password
                    fieldTitle('Confirm password'),

                    ValueListenableBuilder<bool>(
                      valueListenable: _confirmPasswordVisible,
                      builder: (context, visible, child) {
                        return customTextField(
                          controller: _confirmPasswordController,
                          hint: 'Confirm password',
                          icon: Icons.lock_outline,
                          obscureText: !visible,
                          suffixIcon: IconButton(
                            icon: Icon(
                              visible
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: greyColor,
                            ),
                            onPressed: () {
                              _confirmPasswordVisible.value = !visible;
                            },
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 22),

                    // Terms and Conditions
                    ValueListenableBuilder<bool>(
                      valueListenable: _isAgreed,
                      builder: (context, agreed, child) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 32,
                              height: 32,
                              child: Checkbox(
                                value: agreed,
                                activeColor: lightGreen,
                                side: BorderSide(
                                  color: lightGreen,
                                  width: 2,
                                ),
                                onChanged: (value) {
                                  _isAgreed.value = value ?? false;
                                },
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                'I agree to the Terms of Service and Privacy Policy.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: greyColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 28),

                    // Create Account Button
                    SizedBox(
                      width: double.infinity,
                      height: 68,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: lightGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {

                          if (_nameController.text.trim().isEmpty ||
                              _emailController.text.trim().isEmpty ||
                              _passwordController.text.isEmpty ||
                              _confirmPasswordController.text.isEmpty) {

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill all fields!'),
                              ),
                            );
                            return;
                          }

                          if (_passwordController.text.length < 8 ||
                              !RegExp(r'\d').hasMatch(
                                _passwordController.text,
                              )) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Password must have 8 characters and a number.',
                                ),
                              ),
                            );
                            return;
                          }

                          if (_passwordController.text !=
                              _confirmPasswordController.text) {

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Passwords do not match!'),
                              ),
                            );
                            return;
                          }

                          if (!_isAgreed.value) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please agree to the Terms and Privacy Policy.',
                                ),
                              ),
                            );
                            return;
                          }

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Dashboard(),
                            ),
                            (route) => false,
                          );
                        },

                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.arrow_forward, size: 24),
                            SizedBox(width: 14),
                            Text(
                              'Create account',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Already have an account
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: TextStyle(
                              fontSize: 16,
                              color: greyColor,
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Log in',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: lightGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 34),

                    // Footer
                    Center(
                      child: Text(
                        'PlantPal · Healthier plants. Happier you.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: greyColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),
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
