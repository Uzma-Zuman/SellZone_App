import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sellzone_app/screens/signIn_screen.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/phonenumber_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final dobController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String selectedGender = 'Male';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [

          Container(
            height: 290,
            width: double.infinity,
            color: const Color(0xFF0096D1),
          ),


          Column(
            children: [
              const SizedBox(height: 98),
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Sign Up',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF23262F),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Let’s Create Account Together',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF777E90),
                          ),
                        ),
                        const SizedBox(height: 24),

                        const TextFieldLabel('Full Name'),
                        const SizedBox(height: 6),
                        CustomTextField(
                          controller: fullNameController,
                          hintText: 'Aria Joun',
                        ),
                        const SizedBox(height: 18),

                        const TextFieldLabel('Email'),
                        const SizedBox(height: 6),
                        CustomTextField(
                          controller: emailController,
                          hintText: 'ariajoun@gmail.com',
                        ),
                        const SizedBox(height: 18),

                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const TextFieldLabel('Birth Date'),
                                  const SizedBox(height: 6),
                                  CustomTextField(
                                    controller: dobController,
                                    hintText: '09/11/2025',
                                    readOnly: true,
                                    onTap: () async {
                                      final pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(1900),
                                        lastDate: DateTime.now(),
                                      );
                                      if (pickedDate != null) {
                                        dobController.text =
                                        "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const TextFieldLabel('Gender'),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(color: Color(0xFFDADADA)),
                                      ),
                                    ),
                                    child: DropdownButtonFormField<String>(
                                      value: selectedGender,
                                      decoration: const InputDecoration(border: InputBorder.none),
                                      icon: const Icon(Icons.arrow_drop_down),
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xFF23262F),
                                      ),
                                      items: ['Male', 'Female', 'Other']
                                          .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                                          .toList(),
                                      onChanged: (val) {
                                        setState(() => selectedGender = val!);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        PhoneNumberField(controller: phoneController),
                        const SizedBox(height: 18),

                        const TextFieldLabel('Password'),
                        const SizedBox(height: 6),
                        CustomTextField(
                          controller: passwordController,
                          hintImage: 'assets/password.png',
                          obscureText: true,
                          isPassword: true,
                        ),
                        const SizedBox(height: 18),

                        const TextFieldLabel('Confirm Password'),
                        const SizedBox(height: 6),
                        CustomTextField(
                          controller: confirmPasswordController,
                          hintImage: 'assets/password.png',
                          obscureText: true,
                          isPassword: true,
                        ),
                        const SizedBox(height: 30),

                        Center(
                          child: SizedBox(
                            width: 277,
                            height: 54,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0096D1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(27),
                                ),
                              ),
                              child: const Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // 🔹 Google Sign-in Button
                        Center(
                          child: SizedBox(
                            width: 277,
                            height: 54,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // TODO: Add Google Sign-in logic
                              },
                              icon: Image.asset(
                                'assets/Google.png',
                                height: 24,
                                width: 24,
                              ),
                              label: const Text(
                                "Sign in with Google",
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF23262F),
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Color(0xFFDADADA)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(27),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),

                        Center(
                          child: RichText(
                            text: TextSpan(
                              text: "Already have an account? ",
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF23262F),
                              ),
                              children: [
                                TextSpan(
                                  text: "Login",
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFFD4241),
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => LoginScreen()),
                                      );
                                    },

                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
