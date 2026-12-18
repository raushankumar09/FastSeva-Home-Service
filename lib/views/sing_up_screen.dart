import 'package:flutter/material.dart';


import '../utils/app_colors.dart';
import '../widgets/custom_buttom.dart';
import '../widgets/custom_social_button.dart';
import '../widgets/custom_text_button.dart';
import '../widgets/custom_text_field.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.myColorWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 60),

              const Text(
                "Create Your Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 5),

              Text(
                "Sign up to get started Find the service \n Your Need Anytime",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.myGrey, fontSize: 12),
              ),

              const SizedBox(height: 60),

              CustomTextField(
                hintText: 'Enter your name',
                prefixIcon: Icons.person_outline,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                hintText: 'Enter your email',
                prefixIcon: Icons.mail_outline,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                hintText: 'Enter your password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                hintText: 'Confirm password',
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 60),

              CustomButton(
                text: 'Create Account',
                onPressed: () {
                  // Create Account functionality
                },
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  const Expanded(child: Divider()),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text("Continue With"),
                  ),

                  const Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 30),

              // Social Login Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomSocialButton(
                    image: 'assets/images/google_img.png',
                    onPressed: () {},
                  ),

                  const SizedBox(width: 12),

                  CustomSocialButton(
                    image: 'assets/images/facebook_img.png',
                    onPressed: () {},
                  ),

                  const SizedBox(width: 12),

                  CustomSocialButton(
                    image: 'assets/images/teligram_img.png',
                    onPressed: () {},
                  ),
                ],
              ),

              const Spacer(),

              // Already have an account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account?",
                    style: TextStyle(fontSize: 11),
                  ),

                  const SizedBox(width: 3),

                  CustomTextButton(
                    text: "Log In",
                    textColor: const Color(0xFF078CF5),
                    fontSize: 11,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
