import 'package:flutter/material.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:take_exam/core/widgets/app_button.dart';
import 'package:take_exam/core/widgets/app_text_field.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:take_exam/features/home/screens/home_screen.dart';
import 'package:take_exam/features/search/screens/search_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 100),
              Text(
                "Sign Up",
                textAlign: TextAlign.center,
                style: GoogleFonts.sen(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 3),
              Text(
                "Please sign up to get started",
                textAlign: TextAlign.center,
                style: GoogleFonts.sen(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
              Spacer(),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.69,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    AuthInputWidget(title: 'NAME', hinText: 'John doe'),
                    AuthInputWidget(
                      title: 'EMAIL',
                      hinText: 'example@gmail.com',
                    ),
                    AuthInputWidget(
                      title: 'PASSWORD',
                      hinText: '**********',
                      suffixIcon: Icon(Icons.remove_red_eye),
                    ),
                    AuthInputWidget(
                      title: 'Re-Type Password',
                      hinText: '**********',
                      suffixIcon: Icon(Icons.remove_red_eye),
                    ),
                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AppButtonWidget(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return HomeScreen();
                              },
                            )
                          );
                        },
                        text: 'SIGN UP',
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
