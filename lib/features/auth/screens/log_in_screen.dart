import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:take_exam/core/colors/app_colors.dart';
import 'package:mask_input_formatter/mask_input_formatter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:take_exam/core/gen/assets.gen.dart';
import 'package:take_exam/core/widgets/app_button.dart';
import 'package:take_exam/core/widgets/app_text_field.dart';
import 'package:take_exam/features/auth/screens/forget_password_screen.dart';
import 'package:take_exam/features/auth/screens/sign_up_screen.dart';

import 'package:take_exam/features/auth/widgets/social_widgets.dart';
import 'package:take_exam/features/home/screens/home_screen.dart';
import 'package:take_exam/features/search/screens/search_screen.dart';
import 'package:take_exam/utils/services/storage_service.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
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
                "Log In",
                textAlign: TextAlign.center,
                style: GoogleFonts.sen(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                ),
              ),
              SizedBox(height: 3),
              Text(
                "Please sign in to your existing account",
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
                    AuthInputWidget(
                      title: 'EMAIL',
                      hinText: 'example@gmail.com',
                    ),
                    AuthInputWidget(
                      title: 'PASSWORD',
                      hinText: '**********',
                      suffixIcon: Icon(Icons.remove_red_eye),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Row(
                            children: [
                              ElevatedButton(
                                onPressed: () {},
                                child: Text(""),
                                style: ElevatedButton.styleFrom(
                                  fixedSize: Size(20, 20),
                                ),
                              ),
                              SizedBox(width: 2),
                              Text(
                                "Remember me ",
                                style: GoogleFonts.sen(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return ForgetPasswordScreen();
                                  },
                                ),
                              );
                            },
                            child: Text("Forgot Password"),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: AppButtonWidget(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return HomeScreen();
                              },
                            ),
                          );
                        },
                        text: 'LOG IN',
                      ),
                    ),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 62),
                      child: Row(
                        children: [
                          Text(
                            "Don’t have an account?",
                            style: GoogleFonts.sen(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(width: 10),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return SignUpScreen();
                                  },
                                ),
                              );
                            },
                            child: Text(
                              "SIGN UP",
                              style: GoogleFonts.sen(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.orange,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Or",
                      style: GoogleFonts.sen(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 7),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 64),
                      child: Row(
                        children: [
                          SocialWidget(iconPath: Assets.icons.facebook,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: SocialWidget(iconPath: Assets.icons.twitter,),
                          ),
                          SocialWidget(iconPath: Assets.icons.apple,),
                        ],
                      ),
                    ),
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
